pipeline {
    agent any

    environment {
        AWS_REGION   = 'us-east-1'
        ECR_REGISTRY = '146879031994.dkr.ecr.us-east-1.amazonaws.com'
        ECR_REPO     = '146879031994.dkr.ecr.us-east-1.amazonaws.com/devops-app'
        IMAGE_TAG    = "${env.BUILD_NUMBER}"
    }

    stages {
        stage('Docker build') {
            steps {
                sh 'docker build -t $ECR_REPO:$IMAGE_TAG -t $ECR_REPO:latest .'
            }
        }

        stage('Login to ECR') {
            steps {
                sh 'aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY'
            }
        }

        stage('Push to ECR') {
            steps {
                sh 'docker push $ECR_REPO:$IMAGE_TAG'
                sh 'docker push $ECR_REPO:latest'
            }
        }

        stage('Deploy to EKS') {
            steps {
                sh 'aws eks update-kubeconfig --name devops-eks --region $AWS_REGION'
                sh 'kubectl apply -f k8s/'
                sh 'kubectl set image deployment/myapp myapp=$ECR_REPO:$IMAGE_TAG'
                sh 'kubectl rollout status deployment/myapp --timeout=180s'
            }
        }
    }
}
