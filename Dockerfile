FROM python:3.11-slim

WORKDIR /lab

COPY requirements.txt requirements.txt
RUN apt-get update && python -m pip install --no-cache-dir -r requirements.txt --break-system-packages

EXPOSE 8888 6006

CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--allow-root", "--no-browser"]