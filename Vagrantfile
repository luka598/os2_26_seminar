Vagrant.configure("2") do |config|
  (1..3).each do |i|
    config.vm.define "node#{i}" do |node|
      node.vm.box = "bento/debian-13"
      node.vm.hostname = "node#{i}"
      node.vm.network "private_network", ip: "192.168.56.#{100+i}"

      node.vm.provider "virtualbox" do |vb|
        vb.memory = "512"

        vb.customize ['createhd', '--filename', "disk_node#{i}.vdi", '--size', 128]
        vb.customize ['storageattach', :id, '--storagectl', 'SATA Controller', '--port', 1, '--device', 0, '--type', 'hdd', '--medium', "disk_node#{i}.vdi"]
        vb.customize ["setextradata", :id, "VBoxInternal/Devices/ahci/0/Config/Port1/SerialNumber", "VAGRANT"]
      end

      node.vm.synced_folder "./shared", "/home/vagrant/shared"
    end
  end

  config.vm.provision "shell", privileged: true, path: "./shared/init_box.sh"
end
