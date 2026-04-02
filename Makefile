build:
	uv build

test:
	uv run pytest -s -vv --cov bmr_hc64_client

publish: build
	uv publish

clean:
	rm -rf ./dist/

# TODO: Remove when not needed
# push:
# 	rsync -aHSvP --exclude '__pycache__/' ${RSYNC_ARGS} src/ root@intel-02.lan:/mnt/k8s-develcraft-home-assistant/config/bmr_hc64_client/

.PHONY: build test publish clean push
