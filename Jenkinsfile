pipeline {
    agent any

    stages {
        stage('Environment Check') {
            steps {
                sh 'whoami'
                sh 'pwd'
                sh 'go version'
                sh 'shellcheck --version'
                sh 'ansible --version'
            }
        }

        stage('Bash Lint') {
            steps {
                sh 'shellcheck scripts/*.sh'
            }
        }

        stage('Ansible Syntax Check') {
            steps {
                dir('ansible') {
                    sh 'ansible-playbook -i inventory.ini site.yml --syntax-check'
                }
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully.'
        }

        failure {
            echo 'Pipeline failed. Check console output.'
        }
    }
}
