# Demo

To run the demo, run the following commands:

```bash
chmod +x demo_step1.sh
chmod +x demo_step2.sh
chmod +x demo_step3.sh
```

### Start GitLab server first
```bash
./demo_step1.sh
```
Note the printed NGINX GATEWAY IP, and replace the IP in the jupyter_notebook/docker-compose.yml file at line 15 and 19

### Create a admin token:
1. Log in as admin
2. Click the user icon on the top left, and then click "Edit Profile"
3. Create a new token with "api" access in the "Access Tokens" section.
4. Paste the token into the `GITLAB_ADMIN_TOKEN` environment variable in the `demo_step2.sh` file and `demo_step3.sh` file.

### Restart the provision api to pick up the new token
```bash
./demo_step2.sh
```

### Start the Jupyter Notebook server
```bash
./demo_step3.sh
```


This will:

1. Setup a GitLab server on https://localhost:8443
2. Setup a Jupyter Notebook server on 127.0.0.1:8888 with token "test"