FROM python:3.9

COPY requirements.txt ./

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-dev \
    build-essential \
    swig \
    gfortran

# create symbolic link for python instead of python3
RUN ln -s /usr/bin/python3 /usr/bin/python

RUN apt-get install swig
RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 8888

