# Infrastructure Architecture

## Docker Deployment

~~~mermaid
flowchart TD
    U[Browser localhost:8088]

    subgraph Edge Network
        LB[Nginx Load Balancer]
    end

    subgraph Private Application Network
        D1[Drupal Instance 1]
        D2[Drupal Instance 2]
    end

    subgraph Private Database Network
        DB[(MySQL 8.4)]
    end

    FS[(Shared Drupal Sites Volume)]
    DV[(Persistent Database Volume)]

    U --> LB
    LB --> D1
    LB --> D2
    D1 --> DB
    D2 --> DB
    D1 --> FS
    D2 --> FS
    DB --> DV
~~~

## Network Segmentation

- Edge network: localhost-facing reverse proxy.
- Application network: private Drupal communication.
- Database network: restricted MySQL communication.

## AWS Architecture Mapping

| Local Resource | AWS Equivalent |
|---|---|
| Docker networking | VPC and subnets |
| Nginx | Application Load Balancer |
| Drupal containers | EC2 instances or ECS tasks |
| MySQL container | Amazon RDS |
| Shared sites volume | Amazon EFS |
| Database volume | Managed database storage |
| Local backup files | Amazon S3 |
| Simulated application zones | Availability Zones |

No actual AWS infrastructure has been provisioned.
