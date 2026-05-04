# Infraestructura AWS con Terraform

Proyecto de Terraform que despliega una infraestructura básica en AWS, incluyendo una VPC personalizada, una subred, un grupo de seguridad y una instancia EC2.

## Arquitectura

El proyecto crea los siguientes recursos en la región `us-east-1`:

| Recurso | Nombre | Detalle |
|---|---|---|
| **VPC** | `tf-mi_vpc` | CIDR `10.9.0.0/16` |
| **Subnet** | `tf-mi_subnet` | CIDR `10.9.3.0/24` |
| **Security Group** | `mi_gs` | Permite tráfico HTTP (puerto 80) desde cualquier origen |
| **EC2** | `EC2Instance` | Tipo `t3.micro`, AMI `ami-0ed094fb1304fd857` |

## Requisitos previos

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.0
- Credenciales de AWS configuradas (`aws configure` o variables de entorno)
- Key pair `vockey` creado en la región `us-east-1`

## Uso

```bash
# Inicializar el proyecto
terraform init

# Previsualizar los cambios
terraform plan

# Aplicar la infraestructura
terraform apply

# Destruir la infraestructura cuando ya no se necesite
terraform destroy
```

## Estructura del proyecto

```
.
└── main.tf    # Definición de todos los recursos AWS
```

## Notas

- El grupo de seguridad solo permite tráfico entrante en el **puerto 80 (HTTP)**. Si necesitas acceso SSH, añade una regla de ingress para el puerto 22.
- La AMI configurada corresponde a una imagen de la región `us-east-1`. Si cambias de región, actualiza el valor de `ami`.
- El key pair `vockey` debe existir previamente en tu cuenta de AWS.

## Licencia

Este proyecto se distribuye bajo la licencia MIT.
