FROM ros:noetic-ros-base

RUN apt-get update && apt-get install -y \
    ros-noetic-pcl-ros ros-noetic-cv-bridge ros-noetic-image-transport \
    ros-noetic-tf libpcl-dev libopencv-dev cmake build-essential git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root/catkin_ws/src
RUN git clone https://github.com/hku-mars/FAST-Calib.git

# Mid-360 -> Livox-SDK2 + livox_ros_driver2
RUN git clone https://github.com/Livox-SDK/Livox-SDK2.git /root/Livox-SDK2 && \
    cd /root/Livox-SDK2 && mkdir build && cd build && cmake .. && make -j$(nproc) && make install
RUN git clone https://github.com/Livox-SDK/livox_ros_driver2.git livox_ros_driver2

WORKDIR /root/catkin_ws
RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && catkin_make"
CMD ["bash"]