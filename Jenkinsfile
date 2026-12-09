pipeline {
  agent any

  options {
    disableConcurrentBuilds()
    timeout(time: 45, unit: 'MINUTES')
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Terraform Init') {
      steps {
        withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws-terraform-creds']]) {
          sh 'terraform init -input=false'
        }
      }
    }

    stage('Format and Validate') {
      steps {
        sh 'terraform fmt -check -recursive'
        sh 'terraform validate'
      }
    }

    stage('Terraform Plan') {
      steps {
        withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws-terraform-creds']]) {
          sh 'terraform plan -input=false -out=tfplan'
        }
      }
    }

    stage('Approve and Apply') {
      steps {
        input message: 'Apply this Terraform plan to AWS?', ok: 'Apply'
        withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws-terraform-creds']]) {
          sh 'terraform apply -input=false tfplan'
        }
      }
    }
  }
}
