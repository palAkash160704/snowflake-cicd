pipeline {
    agent any

    stages {
        stage('Checkout Code') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/palAkash160704/snowflake-cicd.git'
            }
        }

        stage('Deploy to Snowflake') {
            steps {
                sh '''
                /opt/sfenv/bin/snow sql -f snowflake/deploy.sql
                '''
            }
        }
    }
}
