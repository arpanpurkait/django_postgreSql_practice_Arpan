#PULL BASE IMAGE
FROM python:3.10.4-slim-bullseye

ENV PIP_DISABLE_PIPVERSION_CHECK=1
ENV PYTHONDONTWRITEBYTECODE = 1
ENV PYTHONUNBUFFERED = 1

#SET WORKING DIRECTORY
WORKDIR /code

#install dependencies
COPY ./requirements.txt .
RUN pip install -r requirements.txt
#copy project

COPY . .