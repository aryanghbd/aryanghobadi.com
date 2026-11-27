SERVER := persepolis
DEST := /var/www/aryanghobadi.com/

.PHONY: serve deploy

serve:
	python3 -m http.server 8080 --directory public

deploy:
	rsync -avz public/ $(SERVER):$(DEST)
