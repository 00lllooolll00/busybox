config:
    make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- alientek_imx6ull_emmc_defconfig

build:
    make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- -j{{num_cpus()}}

install:
    make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- CONFIG_PREFIX=/home/n1netynine99/WorkSpace/Linux/Learn/NFS/rootfs install

clean:
    make clean

menuconfig:
    make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- menuconfig
    
rebuild:clean config build
