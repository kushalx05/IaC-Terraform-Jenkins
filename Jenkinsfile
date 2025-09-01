pipeline {
  agent any
  options { timestamps(); ansiColor('xterm') }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Fmt & Validate') {
      steps {
        sh 'terraform fmt -check'
        sh 'terraform validate'
      }
    }
    stage('Init (backend.hcl)') {
      steps {
        sh 'test -f backend.hcl || (echo "Missing backend.hcl. Copy backend.hcl.example and edit it." && exit 1)'
        sh 'terraform init -backend-config=backend.hcl -input=false'
      }
    }
    stage('Plan') { steps { sh 'terraform plan -out=tfplan -input=false' } }
    stage('Security (optional)') {
      steps {
        sh 'which tflint >/dev/null 2>&1 && tflint || true'
        sh 'which tfsec  >/dev/null 2>&1 && tfsec  || true'
      }
    }
    stage('Approve & Apply') {
      steps { input message: 'Apply to AWS?'; sh 'terraform apply -input=false tfplan' }
    }
  }
  post { always { archiveArtifacts artifacts: 'tfplan', fingerprint: true, onlyIfSuccessful: false } }
}
