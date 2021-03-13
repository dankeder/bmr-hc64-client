push:
	rsync -aHSvP --exclude '__pycache__/' ${RSYNC_ARGS} pybmr/ root@intel-02.internal:/mnt/k8s-develcraft-home-assistant/config/pybmr/

test:
	tox

requirements.txt: requirements.in
	pip-compile -U --output-file requirements.txt requirements.in;

test-requirements.txt: test-requirements.in
	pip-compile -U --output-file test-requirements.txt test-requirements.in;

.PHONY: test install uninstall
