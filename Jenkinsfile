pipeline {
  agent any
  environment {
    NEXUS_URL = credentials('nexus-url')
    NEXUS_REPO = 'raw-releases'
  }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Test') { steps { sh 'go test ./...' } }
    stage('Build Docker image') {
      steps { sh 'docker build -t hello-world:${BUILD_NUMBER} .' }
    }
    stage('Build Go binary') {
      steps { sh 'mkdir -p dist && CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o dist/hello-world .' }
    }
    stage('Upload to Nexus') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'nexus-raw', usernameVariable: 'NEXUS_USER', passwordVariable: 'NEXUS_PASSWORD')]) {
          sh 'curl --fail --silent --show-error -u "$NEXUS_USER:$NEXUS_PASSWORD" --upload-file dist/hello-world "$NEXUS_URL/repository/$NEXUS_REPO/hello-world-${BUILD_NUMBER}"'
        }
      }
    }
  }
}
