FROM ros:noetic-ros-base

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC

RUN apt-get update && apt-get install -y \
    ros-noetic-pcl-ros ros-noetic-cv-bridge ros-noetic-image-transport \
    ros-noetic-tf ros-noetic-image-geometry libpcl-dev libopencv-dev cmake build-essential git \
    && rm -rf /var/lib/apt/lists/*

# --- Livox-SDK2, vendored dari robot (sudah ter-install system-wide di sana) ---
WORKDIR /root/catkin_ws/src
RUN git clone https://github.com/hku-mars/FAST-Calib.git

COPY livox-bundle/sdk2/include /usr/local/include
COPY livox-bundle/sdk2/lib /usr/local/lib
RUN ldconfig

COPY livox-bundle/livox_ros_driver2 /root/catkin_ws/src/livox_ros_driver2
WORKDIR /root/catkin_ws/src/livox_ros_driver2
RUN cp -f package_ROS1.xml package.xml

WORKDIR /root/catkin_ws
RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && catkin_make -DROS_EDITION=ROS1"
CMD ["bash"]