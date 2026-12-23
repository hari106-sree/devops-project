pipeline {
    agent any

    stages {
        stage('Check tools') {
            steps {
                sh 'docker --version'
                sh 'docker ps'
                sh 'aws --version'
                sh 'aws sts get-caller-identity'
                sh 'kubectl version --client'
            }
        }
    }
}
