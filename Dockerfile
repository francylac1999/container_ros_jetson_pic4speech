FROM dustynv/ros:humble-desktop-l4t-r36.4.0 

#RUN apt-get update && apt-get upgrade -y
#RUN apt-get install -y nano git git-lfs wget python3-venv

WORKDIR /home/workspace/

ENV TORCH_CUDA_ARCH_LIST="8.7"