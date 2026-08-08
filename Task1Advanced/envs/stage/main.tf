module "network" {
  source = "../../modules/network"

  environment = "stage"
  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
  zone        = var.zone
}

module "vm" {
  source = "../../modules/vm"

  vm_name              = var.vm_name
  instance_type        = var.instance_type
  image_id             = var.image_id
  subnet_id            = module.network.subnet_id
  public_ssh_key_path  = var.public_ssh_key_path
  zone                 = var.zone
  additional_disk_size = var.additional_disk_size
  environment          = var.environment
  user_data            = var.user_data
}
