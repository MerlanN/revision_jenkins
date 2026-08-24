pipeline {
    agent any

    environment {
        IMAGE_NAME = "mon-site"
        IMAGE_TAG  = "${BUILD_NUMBER}"
        REGISTRY   = "docker.io"
        DOCKER_IMAGE = "$docker.io/merlan75/mon-site:${v1}"
    }

    stages {

        stage('Clone') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                sh """
                    docker build \
                        -t ${DOCKER_IMAGE} \
                        .
                """
            }
        }

        stage('Scan') {
            steps {
                sh """
                    trivy image \
                        --severity HIGH,CRITICAL \
                        --exit-code 1 \
                        ${DOCKER_IMAGE}
                """
            }
        }

        stage('Push') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USERNAME',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {
                    sh """
                        echo "\$DOCKER_PASSWORD" | docker login ${REGISTRY} \
                            -u "\$DOCKER_USERNAME" \
                            --password-stdin

                        docker push ${DOCKER_IMAGE}

                        docker logout ${REGISTRY}
                    """
                }
            }
        }

        stage('Deploy') {
            steps {
                sh """
                    docker pull ${DOCKER_IMAGE}

                    docker stop mon-site || true
                    docker rm mon-site || true

                    docker run -d \
                        --name mon-site \
                        -p 80:80 \
                        ${DOCKER_IMAGE}
                """
            }
        }
    }

    post {
        success {
            echo "Déploiement réussi : ${DOCKER_IMAGE}"
        }

        failure {
            echo "La pipeline a échoué."
        }

        always {
            sh 'docker image prune -f || true'
        }
    }
}