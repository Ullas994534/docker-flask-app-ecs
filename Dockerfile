# get the base image

FROM python:3.12-slim

# MAINTAINER ullasbanamagi

# create a working directory to store all the files

WORKDIR /app

# copy all the source code from the host to the conatiner

COPY . .

# Run the necessary commands required to install the application

#indicate the port used

EXPOSE 80

RUN pip install --no-cache-dir -r requirements.txt

# Run the application

CMD ["python","run.py"]
