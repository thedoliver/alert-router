from python:3.12.13-alpine3.22

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt

COPY alert-router.py .

CMD ["fastapi", "dev", "alert-router.py", "--host", "0.0.0.0"]