pipeline {
    agent any

    stages {
        stage('Deploy to Snowflake') {
            steps {
                sh '''
                /opt/sfenv/bin/snow sql -f snowflake/deploy.sql
                '''
            }
        }
    }
}
