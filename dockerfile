FROM python:3.9

RUN apt-get update && apt-get install -y \
    build-essential \
    swig \
    gfortran

# create symbolic link for python instead of python3
RUN ln -s /usr/bin/python3 /usr/bin/python

RUN pip install --no-cache-dir \
    numpy==1.19.5 \
    scipy==1.10.0 \
    matplotlib==3.6.0 \
    pydstool \
    pandas==1.4.0 \
    jupyter==1.1.1 \
    "setuptools<65" \
    matplotlib-inline==0.1.6

EXPOSE 8888
