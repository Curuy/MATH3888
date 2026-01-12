# PyDSTool
This will be the primary choice of tool to perform Bifurcation Analysis. It uses a SWIG wrapper around AUTO, giving AUTO a python interface. More information can be found at pydstool.sourceforge.net and source code is available at https://github.com/robclewley/pydstool
Clewley R (2012) Hybrid Models and Biological Model Reduction with PyDSTool. PLoS Comput Biol 8(8): e1002628. https://doi.org/10.1371/journal.pcbi.1002628

# Requirements
* swig > 2.0
* C Compiler
* GNU Fortran compiler (this is just to use Radau integrator)

# Python Requirements
* Python 3.9
* numpy==1.19.5
* matplotlib==3.6.0
* pydstool
* matplotlib-inline==0.1.6

NOTE: The Python requirements are just a reccomendation as these versions have been tested.

# Setup
To simplify the setup process, we will be running a jupyter notebook instance with the exact requirements under a docker container.

## Windows
Please follow the installation steps on https://docs.docker.com/desktop/setup/install/windows-install/
## Mac
Please follow the installation steps on https://docs.docker.com/desktop/setup/install/mac-install/

After docker is setup, create a docker-compose.yml file with the contents,

```
services:
  jupyter-service:
    image: curuy/math3888:latest
    ports:
      - "8888:8888"
    volumes:
      # Please change the directory to where you want the notebooks to be saved to
      - /home/curuy/Desktop/project/math3888/test:/notebooks
    container_name: jupyter-notebook

    command: >
      jupyter notebook
      --ip=0.0.0.0
      --port=8888
      --no-browser
      --allow-root
      --NotebookApp.token='password'
      --notebook-dir=/notebooks
```

To run the container, execute `docker compose up` and add the `-d` flag if you want it to run in the background.
