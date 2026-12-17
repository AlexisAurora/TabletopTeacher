Runbook

Errors
![alt text](image.png)
    1: deploy-site from repo to AWS bucket
    
    Run aws-actions/configure-aws-credentials@v4
    with:
        aws-region: us-east-1
        audience: sts.amazonaws.com
        output-env-credentials: true
    Error: Credentials could not be loaded, please check your action inputs: Could not load credentials from any providers
