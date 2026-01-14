mkdir -p ignore_vagrant_home
export VAGRANT_HOME="$PWD/ignore_vagrant_home"
export PATH="$PATH:$PWD/ignore_bin"

sudo systemctl stop libvirtd virtlogd 2>/dev/null
sudo pkill -f qemu
sudo modprobe -r kvm_amd kvm