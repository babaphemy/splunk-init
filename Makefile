include .env
export
pull:
	docker pull --platform linux/amd64 splunk/splunk:latest

run:
	docker run -d -p 8001:8000 --platform linux/amd64 --name splunk-container -e SPLUNK_GENERAL_TERMS='--accept-sgt-current-at-splunk-com' -e SPLUNK_START_ARGS='--accept-license' -e SPLUNK_PASSWORD='$(splunk_pwd)' splunk/splunk:latest

restart:
	docker stop splunk-container 2>/dev/null || true
	docker rm splunk-container 2>/dev/null || true
	docker run -d -p 8001:8000 --platform linux/amd64 --name splunk-container -e SPLUNK_GENERAL_TERMS='--accept-sgt-current-at-splunk-com' -e SPLUNK_START_ARGS='--accept-license' -e SPLUNK_PASSWORD='$(splunk_pwd)' splunk/splunk:latest

pull-run:
	docker stop splunk-container 2>/dev/null || true
	docker rm splunk-container 2>/dev/null || true
	docker pull --platform linux/amd64 splunk/splunk:latest
	docker run -d -p 8001:8000 --platform linux/amd64 --name splunk-container -e SPLUNK_GENERAL_TERMS='--accept-sgt-current-at-splunk-com' -e SPLUNK_START_ARGS='--accept-license' -e SPLUNK_PASSWORD='$(splunk_pwd)' splunk/splunk:latest
stop:
	docker rm -f splunk-container
status:
	docker ps -a --filter name=splunk-container