install:
	python -m pip install --upgrade pip &&\
		python -m pip install -r requirements.txt
install_azure:
	python -m pip install --upgrade pip &&\
		python -m pip install -r requirements.txt
format:
	python -m black *.py

lint:
	pylint --disable=R,C hello.py

test:
	python -m pytest -vv test_hello.py

all: install lint test