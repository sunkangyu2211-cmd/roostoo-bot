.PHONY: run dry-run metrics lint test install

run:
	python bot.py

dry-run:
	DRY_RUN=true python bot.py

metrics:
	python -m metrics.calculator --log logs/trades.jsonl

lint:
	black . && flake8 .

test:
	pytest tests/ -v

install:
	pip install -r requirements.txt
