// This script runs automatically inside your Jenkins server
pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "your-dockerhub-username/devops-web-app:latest"
        DOCKER_CREDENTIALS_ID = "dockerhub-credentials-id" 
    }

    stages {
        // STAGE 1: Download the latest code from your GitHub account
        stage('Clone Source Code') {
            steps {
                git branch: 'main', url: 'https://github.com/your-github-username/your-repo.git'
            }
        }

        // STAGE 2: Read the Dockerfile and pack the app into a container box
        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${DOCKER_IMAGE} ."
            }
        }

        // STAGE 3: Log in and save that container box online in DockerHub
        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(credentialsId: DOCKER_CREDENTIALS_ID, usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh "echo \$PASS | docker login -u \$USER --password-stdin"
                    sh "docker push ${DOCKER_IMAGE}"
                }
            }
        }

        // STAGE 4: Tell Kubernetes to deploy the updated app from k8s-deployment.yaml
        stage('Deploy to Kubernetes') {
            steps {
                sh "kubectl apply -f k8s-deployment.yaml"
            }
        }
    }
}