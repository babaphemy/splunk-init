# Splunk Init

### Requirements

- docker
- rename .env.example to .env
- ensure to set your splunk password for the variable: `splunk_pwd`

### To Run

- First time run:

```bash
make pull-run
```

- go to `localhost:8001` and interact with the splunk admin

**Note** This works fine on mostly mac. To use on windows, remove `--platform linux/amd64` from the Makefile. If port 8081 is not available, you can change the port mapping in Makefile
