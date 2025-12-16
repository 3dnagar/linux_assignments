#!/bin/bash

REPO_URL="https://github.com/opstree/spring3hibernate.git"
REPO_DIR="${HOME%/}/spring3hibernate"

# Default Tomcat location
: "${TOMCAT_HOME:=/opt/tomacat}"

usage() {
  echo "Usage: $0 -a | -i | -d | -s <tool> | -t <tool>"
  echo "  -a             build/package (skip tests)"
  echo "  -i             install to local repo (skip tests)"
  echo "  -s             static analysis (checkstyle | pmd | findbugs)"
  echo "  -t             unit tests / coverage (surefire | coverage)"
  echo "  -d             deploy WAR to Tomcat"
  exit 1
}

[[ $# -lt 1 ]] && usage

# Clone repo if missing
if [[ ! -d "$REPO_DIR/.git" ]]; then
  echo "Cloning $REPO_URL into $REPO_DIR..."
  git clone "$REPO_URL" "$REPO_DIR"
else
  echo "Using existing repo at $REPO_DIR"
fi

ensure_artifact() {
  local art
  art=$(ls "$REPO_DIR"/target/*.war 2>/dev/null | head -n1 || true)
  if [[ -z "$art" ]]; then
    echo "No WAR found — building project (skip tests)..."
    (cd "$REPO_DIR" && mvn -B clean package -DskipTests)
    art=$(ls "$REPO_DIR"/target/*.war 2>/dev/null | head -n1 || true)
  fi
  echo "$art"
}

deploy_simple() {
  local war="$1"

  [[ ! -d "$TOMCAT_HOME" ]] && {
    echo "TOMCAT_HOME not found at $TOMCAT_HOME"
    exit 1
  }

  echo "Copying $war to $TOMCAT_HOME/webapps/"
  sudo cp -f "$war" "$TOMCAT_HOME/webapps/"

  if [[ -x "$TOMCAT_HOME/bin/shutdown.sh" ]]; then
    sudo "$TOMCAT_HOME/bin/shutdown.sh" || true
    sleep 2
    sudo "$TOMCAT_HOME/bin/startup.sh"
  fi

  echo "Deployment completed."
}

# ---------------- MAIN SWITCH ----------------
case "$1" in

  -a)
    echo "Building artifact..."
    (cd "$REPO_DIR" && mvn -B clean package -DskipTests)
    ;;

  -i)
    echo "Installing artifact to local repo..."
    (cd "$REPO_DIR" && mvn -B install -DskipTests)
    ;;

  -s)
    tool="$2"
    case "$tool" in
      checkstyle)
        (cd "$REPO_DIR" && mvn checkstyle:checkstyle)
        echo "Report: target/site/checkstyle.html"
        ;;
      pmd)
        (cd "$REPO_DIR" && mvn pmd:pmd)
        echo "Report: target/site/pmd.html"
        ;;
      findbugs)
        (cd "$REPO_DIR" && mvn com.github.spotbugs:spotbugs-maven-plugin:spotbugs)
        echo "Report: target/spotbugs.html"
        ;;
      *)
        echo "Supported tools: checkstyle | pmd | findbugs"
        exit 1
        ;;
    esac
    ;;

  -t)
    tool="$2"
    case "$tool" in
      surefire|test)
        (cd "$REPO_DIR" && mvn test)
        ;;
      coverage|jacoco)
        (cd "$REPO_DIR" && mvn test jacoco:report)
        echo "Report: target/site/jacoco/index.html"
        ;;
      *)
        echo "Supported test tools: surefire | coverage"
        exit 1
        ;;
    esac
    ;;

  -d)
    ART=$(ensure_artifact)
    deploy_simple "$ART"
    ;;

  *)
    usage
    ;;
esac
