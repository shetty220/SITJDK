pipeline {
agent (label 'slave1')
environment{
	IMAGE_NAME = "abc"
	IMAGE_TAG = "123"
} 
tools{
	maven 'maven'
}
  stages {
		stage (checkout) {
		steps {
		git 'https://github.com/shetty220/mindcircuit17d.git'
		}
		}
	stage (BUILD) {
		steps {
		sh 'mvn clean package'
		}
		}
		stage (test) {
		steps {
		sh 'mvn test'
		}
		}
		stage (scanning) {
		steps {
		sh ''' mvn sonar:sonar \\
                      -Dsonar.host.url=http://3.87.48.11:9000 \\
                      -Dsonar.login=squ_c5ceb604cb7c6f63094855783eacaaf79c5d4a5a'''
                
		}
		}
		stage('Build Docker Image') {
            steps {
                sh '''
                docker build -t ${IMAGE_NAME}:${IMAGE_TAG} -f Dockerfile .
                '''
            }
        }

        stage('Trivy Image Scan') {
            steps {
                sh '''
                trivy image \
                --severity HIGH,CRITICAL \
                --exit-code 1 \
                ${IMAGE_NAME}:${IMAGE_TAG}
                '''
            }
        }

        stage('Push Docker Image') {
            steps {
                sh '''
                docker login -u karthikshetty220 -p Barathi!@1828

                docker tag ${IMAGE_NAME}:${IMAGE_TAG} karthikshetty220/abc:${IMAGE_TAG}

                docker push karthikshetty220/abc:${IMAGE_TAG}

                docker logout
                '''
            }
        }

        stage('deply to tomcat'){
            steps {
                 sh '''
        docker stop app || true
        docker rm app || true

        docker run -d \
        --name app \
        -p 8080:8080 \
        karthikshetty220/abc:${IMAGE_TAG}
        '''
            }
        }	
	}
	
}