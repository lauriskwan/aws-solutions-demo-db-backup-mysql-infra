#!/bin/bash

export AWS_ACCESS_KEY_ID=$(cat ../credentials/aws.txt | grep "AWS_ACCESS_KEY_ID" | cut -d "=" -f 2)
export AWS_SECRET_ACCESS_KEY=$(cat ../credentials/aws.txt | grep "AWS_SECRET_ACCESS_KEY" | cut -d "=" -f 2)
export TF_VAR_db_password=$(cat ../credentials/db.txt | grep "db_password" | cut -d "=" -f 2)

cd ../env/dev
terraform init
terraform plan 