.PHONY: demo status clean

demo:
	ansible-playbook -i localhost, deploy.yml

status:
	kubectl get all -n toy-platform

clean:
	-kind delete cluster --name toy-platform
