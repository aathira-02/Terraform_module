resource "google_compute_instance" "new_vm"{
    name = var.name
    zone = var.zone
    machine_type = var.machine_type


    boot_disk{
        initialize_params {
            image = var.image 
            size = var.size
            type = var.type
       }
    }

    attached_disk{
        source = google_compute_disk.additional_disk.self_link
        
    }


    network_interface{
        network = var.network
        subnetwork = var.subnetwork
    
    }
    service_account {
        email = var.service_account
        scopes = [
            "https://www.googleapis.com/auth/cloud-platform"
        ]
    }
}

resource "google_compute_disk" "additional_disk" {
    name = var.additional_disk_name
    size = var.additional_disk_size
    type = var.additional_disk_type
    zone = var.zone
}