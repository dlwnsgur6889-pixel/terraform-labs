terraform {
    required_version = "~> 1.8.0"       // 테라폼 버전

    required_providers {
        random = {
            version = "> 3.0.0, < 3.6.0"
        }
        aws = {
            version = "~> 5.0"
        }
    }

    cloud {                                         # HCP/Enterprise 같은 원격 실행을 위한
        organization = "<MY_ORG_NAME>"

        workspaces {
            name = "my-first-workspace"
        }
    }
    backend "local" {                           // state를 보관하는 위치를 지정
        path= "relative/path/to/terraform.tfstate"
    }
}