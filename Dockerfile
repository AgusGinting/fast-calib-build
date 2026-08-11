FROM ros:noetic-ros-base

RUN apt-get update && apt-get install -y \
    ros-noetic-pcl-ros ros-noetic-cv-bridge ros-noetic-image-transport \
    ros-noetic-tf libpcl-dev libopencv-dev cmake build-essential git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root/catkin_ws/src
RUN git clone https://github.com/hku-mars/FAST-Calib.git

# --- Livox-SDK2, vendored dari robot (sudah ter-install system-wide di sana) ---
COPY livox-bundle/sdk2/include /usr/local/include
COPY livox-bundle/sdk2/lib /usr/local/lib
RUN ldconfig

# --- livox_ros_driver2, vendored dari mall_inspection_ws, di-set ke mode ROS1 ---
COPY livox-bundle/livox_ros_driver2 /root/catkin_ws/src/livox_ros_driver2
WORKDIR /root/catkin_ws/src/livox_ros_driver2
RUN cp -f package_ROS1.xml package.xml

WORKDIR /root/catkin_ws
RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && catkin_make -DROS_EDITION=ROS1"
CMD ["bash"]