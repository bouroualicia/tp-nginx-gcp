resource "google_compute_address" "static_ip" {
  name = "ipv4-address"
}

resource "google_compute_instance" "vm_nginx" {
  name         = "vm-tp-nginx"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network    = google_compute_network.vpc_custom.id
    subnetwork = google_compute_subnetwork.subnet_tp.id
    access_config {
      nat_ip = google_compute_address.static_ip.address
    }
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file("~/.ssh/id_ed25519.pub")}"
  }
}
