pipeline {
    agent any

    options {
        skipDefaultCheckout(true)
        disableConcurrentBuilds()
    }

    environment {
        IMAGE_NAME     = 'todo-jenkins:v1'
        CONTAINER_NAME = 'todo-jenkins-container'
        PATH           = "C:\\Users\\Nitro\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin;${env.PATH}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                echo 'Source code downloaded successfully'
            }
        }

        stage('Build') {
            steps {
                bat 'docker build -t %IMAGE_NAME% .'
            }
        }

        stage('Test') {
            steps {
                bat '''
                    docker run --rm %IMAGE_NAME% nginx -t
                '''
                powershell '''
                    $id = docker run -d -p 127.0.0.1:8087:80 $env:IMAGE_NAME
                    if ($LASTEXITCODE -ne 0) { throw "Test container failed to start" }

                    try {
                        Start-Sleep -Seconds 5
                        $response = Invoke-WebRequest `
                            -Uri "http://localhost:8087" `
                            -UseBasicParsing

                        if ($response.StatusCode -ne 200) {
                            throw "HTTP test failed"
                        }
                        if ($response.Content -notmatch "todo-form") {
                            throw "Application content test failed"
                        }
                        Write-Host "Application test passed"
                    }
                    finally {
                        docker rm -f $id
                    }
                '''
            }
        }

        stage('Deploy') {
            steps {
                bat '''
                    docker rm -f %CONTAINER_NAME% 2>nul
                    docker run -d -p 8085:80 --name %CONTAINER_NAME% %IMAGE_NAME%
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                powershell '''
                    Start-Sleep -Seconds 5
                    $response = Invoke-WebRequest `
                        -Uri "http://localhost:8085" `
                        -UseBasicParsing

                    if ($response.StatusCode -ne 200) {
                        throw "Deployment verification failed"
                    }
                    Write-Host "Deployment successful"
                    Write-Host "HTTP Status: $($response.StatusCode)"
                '''
                bat 'docker ps'
            }
        }
    }

    post {
        success {
            echo 'CI/CD pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check console output.'
        }
    }
}
