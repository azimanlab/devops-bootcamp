# DevOps Bootcamp 2026 — Learning Journey & Hands-On Labs
**Panduan Pembelajaran Langkah demi Langkah & Amali DevOps Bootcamp 2026**

[English](#english-guide) | [Bahasa Melayu](#panduan-bahasa-melayu)

---

## English Guide

A structured, step-by-step documentation of everything I am learning in **DevOps Bootcamp 2026** — progressing from Git fundamentals and AWS CLI to container optimization with Docker, Infrastructure as Code (IaC) with Terraform, configuration management with Ansible, and monitoring & observability with Prometheus and Grafana.

### Learning Roadmap (Step-by-Step)

| Step | Topic | Folders / Files | Key Skills Practiced |
| :--- | :--- | :--- | :--- |
| **1** | **Git & GitHub Workflow** | [`notes.md`](notes.md), [`CONTRIBUTING.md`](CONTRIBUTING.md), [`README.md`](README.md) | Commits, diffs, logs, branching, cloning, Pull Requests |
| **2** | **AWS Fundamentals** | [`aws1/`](aws1/), [`aws2/`](aws2/) | IAM, AWS CLI, STS identity, EC2, SSM, S3 |
| **3** | **Docker & Optimization** | [`docker2/`](docker2/) | Multi-stage `Dockerfile`, Alpine images, reducing image size |
| **4** | **Infrastructure as Code (Terraform)** | [`terraform1/`](terraform1/) – [`terraform5/`](terraform5/) | VPC networking, S3 remote state, modules, NAT Gateway, SSM, Cloudflare Tunnel, Docker Compose deployment |
| **5** | **Configuration Management (Ansible)** | [`ansible1/`](ansible1/), [`ansible2/`](ansible2/) | Terraform-generated inventory, playbooks, Jinja2 templates, variables, handlers, EBS disk expansion |
| **6** | **Monitoring & Observability (Prometheus & Grafana)** | [`prometheus1/`](prometheus1/), [`grafana1/`](grafana1/) | Ansible Galaxy roles, `node_exporter`, Prometheus scraping, gauge & counter metrics, containerized Prometheus + Grafana stack |

### Repository Structure

```text
devops-bootcamp/
├── README.md                 # Main bilingual learning roadmap & guide
├── notes.md                  # Git study notes
├── CONTRIBUTING.md           # Contribution guide (PR & branch workflow lab)
├── aws1/                     # AWS Lab 1: IAM & AWS CLI verification
├── aws2/                     # AWS Lab 2: EC2, IAM Role, SSM & S3 notes
├── docker2/                  # Docker Lab 2: Multi-stage build & image size comparison
├── terraform1/               # Terraform 1: Core VPC, public subnet & security group
├── terraform2/               # Terraform 2: S3 remote backend, variables, private subnet & EC2 + SSM
├── terraform3/               # Terraform 3: Registry modules, NAT Gateway, user_data & Cloudflare Tunnel
├── terraform4/               # Terraform 4: Static web page (Student Pass card)
├── terraform5/               # Terraform 5: Rackula app on AWS (IAM + Docker Compose + SSM port forward)
├── ansible1/                 # Ansible 1: 3-node Terraform fleet + dynamic inventory + Nginx playbook
├── ansible2/                 # Ansible 2: Jinja2 templates, vars, handlers & EBS disk resize playbook
├── prometheus1/              # Prometheus 1: Ansible Galaxy Prometheus & node_exporter metrics scraping
└── grafana1/                 # Grafana 1: Prometheus + Grafana Docker Compose stack deployed via Ansible
```

---

### Step-by-Step Guide by Topic

#### Topic 1: Git & GitHub Workflow

**What I learned:** Local version control workflow, inspecting history (`git log`, `git diff`), syncing edits across multiple clones/devices, creating feature branches, and merging via Pull Requests.

**Files:**
- [`README.md`](README.md) — Originally created in Git Session 1 to practice commits and syncing changes across clones; now serves as this bilingual bootcamp guide.
- [`notes.md`](notes.md) — Quick personal notes on reading history (`git log`, `git diff`) and branching concepts.
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — Added via a feature branch (`tambah-contributing`) and merged through a Pull Request.

**Practice Flow:**
1. Initialize/clone repository and make commits (`git init`, `git add`, `git commit`).
2. Review changes and commit history (`git status`, `git diff`, `git log --oneline`).
3. Create a branch, push changes, and merge with a Pull Request (`git checkout -b`, `git push`, PR merge).

---

#### Topic 2: AWS Fundamentals (IAM, CLI, EC2, SSM & S3)

**What I learned:** Configuring AWS CLI credentials, verifying IAM identity, inspecting EC2 instances, attaching IAM roles for keyless AWS Systems Manager (SSM) access, and working with S3 buckets.

- **Step 2.1 — IAM & AWS CLI ([`aws1/`](aws1/))**
  - [`aws1/identity.txt`](aws1/identity.txt) — Saved output from `aws sts get-caller-identity` confirming IAM user authentication via AWS CLI.
- **Step 2.2 — EC2, IAM Role, SSM & S3 ([`aws2/`](aws2/))**
  - [`aws2/notes.txt`](aws2/notes.txt) — Recorded EC2 instance ID and S3 bucket info collected via AWS CLI while practicing EC2 + IAM Role + SSM + S3 setup.

```bash
aws sts get-caller-identity
aws ec2 describe-instances --query 'Reservations[].Instances[].InstanceId'
aws s3 ls
```

---

#### Topic 3: Docker & Container Image Optimization

**What I learned:** Writing multi-stage Dockerfiles to separate build-time dependencies from runtime artifacts, dramatically shrinking final container image size.

- **Step 3.1 — Multi-Stage Build ([`docker2/`](docker2/))**
  - [`docker2/Dockerfile`](docker2/Dockerfile) — Two-stage build:
    - **Stage 1 (`build`):** Uses `node:20` to install dependencies (`npm clean-install`) and compile static assets (`npm run build`).
    - **Stage 2 (`final`):** Uses lightweight `nginx:alpine` and copies only `/app/dist` into `/usr/share/nginx/html`.
  - [`docker2/notes.txt`](docker2/notes.txt) — Image size benchmark comparing single-stage vs. multi-stage builds:
    - `app:v1`: **1.83 GB** disk usage (474 MB content)
    - `app:v2`: **105 MB** disk usage (31.6 MB content) — **~94% reduction**

```bash
docker build -t app:v2 ./docker2
docker images
```

---

#### Topic 4: Infrastructure as Code (IaC) with Terraform

**What I learned:** Building AWS infrastructure declaratively from scratch, migrating to remote S3 state locking, refactoring with official Terraform Registry modules, bootstrapping EC2 with `user_data`, securing private workloads without public IPs, and deploying containerized apps.

- **Step 4.1 — Raw AWS Networking & Security ([`terraform1/`](terraform1/))**
  - [`terraform1/provider.tf`](terraform1/provider.tf) — Terraform `>= 1.15`, AWS provider `~> 6.0` (`ap-southeast-1`), and `aws_caller_identity` data source.
  - [`terraform1/network.tf`](terraform1/network.tf) — Custom VPC (`10.20.0.0/16`), public subnet (`10.20.1.0/24`), Internet Gateway, public route table, default route (`0.0.0.0/0`), and route table association.
  - [`terraform1/security.tf`](terraform1/security.tf) — Security group (`tf-web-sg`) allowing inbound HTTP (TCP port `80`) and all outbound traffic.

- **Step 4.2 — Remote S3 State, Variables, Private Subnet & EC2 with SSM ([`terraform2/`](terraform2/))**
  - [`terraform2/provider.tf`](terraform2/provider.tf) — Configures an **S3 remote backend** with native lockfile support (`use_lockfile = true`).
  - [`terraform2/variables.tf`](terraform2/variables.tf) — Parameterizes the Availability Zone (`var.az`).
  - [`terraform2/network.tf`](terraform2/network.tf) — Adds a private subnet (`10.20.2.0/24`) and private route table alongside the public subnet.
  - [`terraform2/security.tf`](terraform2/security.tf) — Web security group (HTTP `80` ingress, all egress).
  - [`terraform2/ec2.tf`](terraform2/ec2.tf) — Looks up the latest Ubuntu 24.04 AMI (`data.aws_ami`) and existing `EC2-SSM-Role` instance profile (`data.aws_iam_instance_profile`), then launches 2 public EC2 instances (`tf-server-1`, `tf-server-2`) and 1 private instance (`tf-server-private`).
  - [`terraform2/outputs.tf`](terraform2/outputs.tf) — Outputs public IPs and ready-to-run `aws ssm start-session` commands.

- **Step 4.3 — Registry Modules, NAT Gateway, User Data & Cloudflare Tunnel ([`terraform3/`](terraform3/))**
  - [`terraform3/provider.tf`](terraform3/provider.tf) — S3 remote backend for `terraform3`.
  - [`terraform3/network.tf`](terraform3/network.tf) — Uses `terraform-aws-modules/vpc/aws` with public + private subnets and a **single NAT Gateway** for outbound internet access from the private subnet.
  - [`terraform3/security.tf`](terraform3/security.tf) — Uses `terraform-aws-modules/security-group/aws` for HTTP port `80` ingress.
  - [`terraform3/ec2.tf`](terraform3/ec2.tf) — Uses `terraform-aws-modules/ec2-instance/aws`, fetches a secret token from **AWS SSM Parameter Store** (`data.aws_ssm_parameter`), and injects bootstrap scripts via `templatefile()`.
  - [`terraform3/userdata.sh`](terraform3/userdata.sh) — Installs Docker on the public instance, configures `ssm-user` for Docker, and runs an Nginx container on port `80`.
  - [`terraform3/userdata-tunnel.sh`](terraform3/userdata-tunnel.sh) — Installs Docker and Nginx on the private instance, then starts a `cloudflare/cloudflared` tunnel container using the injected token (zero inbound ports required).
  - [`terraform3/outputs.tf`](terraform3/outputs.tf) — Public IP, private instance ID, and SSM commands for both servers.

- **Step 4.4 — Static Web Asset ([`terraform4/`](terraform4/))**
  - [`terraform4/index.html`](terraform4/index.html) — Interactive student pass web page (*Aziman — DevOps Bootcamp 2026*) with responsive dark UI, CSS animations, and 3D hover effects for web deployment practice.

- **Step 4.5 — Full Application Stack: Rackula on AWS ([`terraform5/`](terraform5/))**
  - [`terraform5/README.md`](terraform5/README.md) — Lab-specific documentation covering ports (`8080` public UI, `3001` internal API), architecture, and SSM commands.
  - [`terraform5/provider.tf`](terraform5/provider.tf) — AWS provider (`~> 6.74`) and S3 remote backend.
  - [`terraform5/network.tf`](terraform5/network.tf) — VPC (`10.30.0.0/16`) with public/private subnets and NAT Gateway.
  - [`terraform5/security.tf`](terraform5/security.tf) — Security group (`rackula-sg`) exposing port `8080` for Rackula Web UI.
  - [`terraform5/iam.tf`](terraform5/iam.tf) — Creates `rackula-ssm-role`, attaches `AmazonSSMManagedInstanceCore`, and defines the EC2 instance profile directly in Terraform.
  - [`terraform5/ec2.tf`](terraform5/ec2.tf) — Launches 3 Ubuntu 24.04 instances (2 public + 1 private) with `user_data_replace_on_change = true`.
  - [`terraform5/userdata.sh`](terraform5/userdata.sh) — Installs Docker & Docker Compose, prepares persistent storage at `/opt/rackula/data`, fetches Rackula's `docker-compose.persist.yml`, and runs `docker compose up -d`.
  - [`terraform5/outputs.tf`](terraform5/outputs.tf) — Outputs Rackula URLs, instance IDs, SSM shell commands, and an **SSM port-forwarding command** (`AWS-StartPortForwardingSession`) to access the private instance locally via `http://localhost:8080`.

```bash
cd terraform5   # or terraform1 / terraform2 / terraform3
terraform init
terraform plan
terraform apply
terraform output
terraform destroy
```

---

#### Topic 5: Configuration Management with Ansible + Terraform

**What I learned:** Combining Terraform (provisioning infrastructure) with Ansible (configuring OS, packages, templates, services, and storage across multiple nodes simultaneously).

- **Step 5.1 — 3-Node Fleet, Dynamic Inventory & First Playbook ([`ansible1/`](ansible1/))**
  - [`ansible1/provider.tf`](ansible1/provider.tf) — Configures AWS + `hashicorp/local` providers and S3 remote backend.
  - [`ansible1/network.tf`](ansible1/network.tf) — Public VPC (`10.20.0.0/16`) using the VPC module.
  - [`ansible1/security.tf`](ansible1/security.tf) — Opens HTTP (`80`) publicly and dynamically restricts SSH (`22`) to your current public IP (`/32`) using `data.http` (`https://ipv4.icanhazip.com`).
  - [`ansible1/ec2.tf`](ansible1/ec2.tf) & [`ansible1/outputs.tf`](ansible1/outputs.tf) — Provisions `node1`, `node2`, and `node3` (`t3.micro`, Ubuntu 24.04) with SSH key `ubuntu-key` and outputs their public IPs.
  - [`ansible1/inventory.tf`](ansible1/inventory.tf) & [`ansible1/inventory.ini.tftpl`](ansible1/inventory.ini.tftpl) — Uses `local_file` + `templatefile()` to generate `inventory.ini` for Ansible.
  - [`ansible1/ansible.cfg`](ansible1/ansible.cfg) — Configures default inventory (`inventory.ini`), disables host key checking, and enables silent Python interpreter discovery.
  - [`ansible1/playbook-web.yaml`](ansible1/playbook-web.yaml) — Installs `nginx`, starts & enables the service, and writes a per-host `/var/www/html/index.html` using `{{ inventory_hostname }}`.

- **Step 5.2 — Jinja2 Templates, Variables, Handlers & Disk Expansion ([`ansible2/`](ansible2/))**
  - [`ansible2/provider.tf`](ansible2/provider.tf), [`ansible2/network.tf`](ansible2/network.tf), [`ansible2/security.tf`](ansible2/security.tf), [`ansible2/outputs.tf`](ansible2/outputs.tf), [`ansible2/ansible.cfg`](ansible2/ansible.cfg) — Infrastructure & Ansible config with dynamic SSH IP allowlisting.
  - [`ansible2/inventory.tf`](ansible2/inventory.tf) & [`ansible2/inventory.ini.tftpl`](ansible2/inventory.ini.tftpl) — Dynamically populates `node1`, `node2`, and `node3` IPs into `inventory.ini` via `${node1_ip}`–`${node3_ip}`.
  - [`ansible2/ec2.tf`](ansible2/ec2.tf) — Increases root EBS volume size to `16 GB` (`root_block_device = { size = 16 }`) across all 3 nodes.
  - [`ansible2/playbook-disk.yaml`](ansible2/playbook-disk.yaml) — Expands the OS partition (`growpart /dev/nvme0n1 1`) and filesystem (`resize2fs /dev/nvme0n1p1`) across all nodes with idempotent `register`, `changed_when`, and `failed_when` checks.
  - [`ansible2/playbook-web.yaml`](ansible2/playbook-web.yaml) — Uses play variables (`site_title`, `site_owner`, `web_port`), deploys Jinja2 templates, and triggers a `Restart nginx` **handler** via `notify` whenever the Nginx config changes.
  - [`ansible2/index.html.j2`](ansible2/index.html.j2) — Interactive cloud server dashboard rendered per node using live `ansible_facts` (hostname, FQDN, IPv4, memory, vCPUs, OS/kernel, architecture, timestamp) and play variables.
  - [`ansible2/nginx-site.conf.j2`](ansible2/nginx-site.conf.j2) — Parameterized Nginx site configuration listening on `{{ web_port }}`.

```bash
cd ansible2   # or ansible1
terraform init
terraform apply

ansible nodes -m ping
ansible-playbook playbook-disk.yaml   # ansible2 only: resize root disk
ansible-playbook playbook-web.yaml    # configure Nginx & deploy web page

terraform destroy
```

---

#### Topic 6: Monitoring & Observability (Prometheus & Grafana)

**What I learned:** Deploying host-level metrics collection with `node_exporter`, configuring Prometheus scrape targets using Ansible Galaxy roles, exploring gauge and counter metric graphs, and running a persistent containerized Prometheus + Grafana monitoring stack via Docker Compose and Ansible.

- **Step 6.1 — Prometheus & `node_exporter` via Ansible Galaxy ([`prometheus1/`](prometheus1/))**
  - [`prometheus1/security.tf`](prometheus1/security.tf) — Extends the security group with Prometheus (`9090`, restricted to your public IP `/32`) and `node_exporter` (`9100`) ingress alongside HTTP (`80`) and SSH (`22`).
  - [`prometheus1/outputs.tf`](prometheus1/outputs.tf) — Outputs both public and **private IPs** (`node1_private_ip`–`node3_private_ip`) so Prometheus can scrape exporter targets over internal VPC networking.
  - [`prometheus1/playbook-exporter.yaml`](prometheus1/playbook-exporter.yaml) — Installs `node_exporter` on all 3 nodes using the Ansible Galaxy role `prometheus.prometheus.node_exporter`.
  - [`prometheus1/playbook-prometheus.yaml`](prometheus1/playbook-prometheus.yaml) — Installs Prometheus on `node1` via `prometheus.prometheus.prometheus` and configures `prometheus_scrape_configs` for self-monitoring (`localhost:9090`) and `node_exporter` targets (`:9100`) to inspect gauge and counter graphs.

- **Step 6.2 — Containerized Prometheus + Grafana Stack ([`grafana1/`](grafana1/))**
  - [`grafana1/provider.tf`](grafana1/provider.tf) — Uses a dedicated S3 remote state key (`grafana/terraform.tfstate`).
  - [`grafana1/ec2.tf`](grafana1/ec2.tf) — Upgrades `node1` (monitoring server) to `t3.small` (`16 GB` root volume) while keeping `node2` and `node3` as `t3.micro`.
  - [`grafana1/security.tf`](grafana1/security.tf) — Adds Grafana UI ingress on TCP port `3000` restricted to your public IP (`/32`).
  - [`grafana1/prometheus.yaml`](grafana1/prometheus.yaml) — Prometheus configuration (`scrape_interval: 15s`) targeting `localhost:9090` and private `node_exporter` endpoints (`:9100`).
  - [`grafana1/compose.yaml`](grafana1/compose.yaml) — Defines the Docker Compose stack with `prom/prometheus` (port `9090`, bind-mounting `./prometheus.yaml`) and `grafana/grafana` (port `3000`, persistent named volume `grafana-data:/var/lib/grafana`), both set to `restart: unless-stopped`.
  - [`grafana1/playbook-stack.yaml`](grafana1/playbook-stack.yaml) — Installs Docker on `node1` via the Ansible Galaxy role `geerlingguy.docker` (adding `ubuntu` to `docker_users`), prepares `/opt/monitoring`, copies `prometheus.yaml` and `compose.yaml`, and starts the stack with `docker compose up -d`.
  - [`grafana1/playbook-exporter.yaml`](grafana1/playbook-exporter.yaml) — Installs `node_exporter` across all nodes via `prometheus.prometheus.node_exporter`.

```bash
# Install required Ansible Galaxy collection & role
ansible-galaxy collection install prometheus.prometheus
ansible-galaxy role install geerlingguy.docker

# Step 6.1 — Prometheus + node_exporter (prometheus1/)
cd prometheus1
terraform init && terraform apply
ansible-playbook playbook-exporter.yaml
ansible-playbook playbook-prometheus.yaml

# Step 6.2 — Prometheus + Grafana Docker Compose stack (grafana1/)
cd ../grafana1
terraform init && terraform apply
ansible-playbook playbook-exporter.yaml
ansible-playbook playbook-stack.yaml
```

### Prerequisites & Tools Used
- **Git** — Version control & GitHub collaboration
- **AWS CLI** + **Session Manager Plugin** — AWS management & keyless SSM access
- **Docker** & **Docker Compose** — Container builds & multi-container stacks
- **Terraform (`>= 1.15`)** — Declarative AWS provisioning (`ap-southeast-1`)
- **Ansible** + **Ansible Galaxy** + **SSH key (`~/.ssh/id_ed25519`)** — Multi-node configuration management & community roles (`prometheus.prometheus`, `geerlingguy.docker`)
- **Prometheus & Grafana** — Metrics collection (`node_exporter`), PromQL graphing, and observability dashboards

---

## Panduan Bahasa Melayu

Dokumentasi pembelajaran langkah demi langkah bagi semua topik dan amali dalam **DevOps Bootcamp 2026** — bermula daripada asas Git dan AWS CLI, pengoptimuman kontena dengan Docker, *Infrastructure as Code* (IaC) menggunakan Terraform, pengurusan konfigurasi pelayan secara automatik dengan Ansible, sehingga pemantauan dan kebolehcerapan (*observability*) menggunakan Prometheus dan Grafana.

### Pelan Pembelajaran (Langkah demi Langkah)

| Langkah | Topik | Folder / Fail | Kemahiran Utama Dipelajari |
| :--- | :--- | :--- | :--- |
| **1** | **Aliran Kerja Git & GitHub** | [`notes.md`](notes.md), [`CONTRIBUTING.md`](CONTRIBUTING.md), [`README.md`](README.md) | Commit, diff, log, branch, klon repositori, Pull Request |
| **2** | **Asas AWS Cloud** | [`aws1/`](aws1/), [`aws2/`](aws2/) | IAM, AWS CLI, pengesahan STS, EC2, SSM, S3 |
| **3** | **Docker & Pengoptimuman Imej** | [`docker2/`](docker2/) | `Dockerfile` berbilang peringkat (*multi-stage*), imej Alpine, mengecilkan saiz imej |
| **4** | **Infrastructure as Code (Terraform)** | [`terraform1/`](terraform1/) – [`terraform5/`](terraform5/) | Rangkaian VPC, *remote state* S3, modul Terraform, NAT Gateway, SSM, Cloudflare Tunnel, Docker Compose |
| **5** | **Pengurusan Konfigurasi (Ansible)** | [`ansible1/`](ansible1/), [`ansible2/`](ansible2/) | Penjanaan `inventory.ini` daripada Terraform, playbook, templat Jinja2, pemboleh ubah, handler, pembesaran cakera EBS |
| **6** | **Pemantauan & Kebolehcerapan (Prometheus & Grafana)** | [`prometheus1/`](prometheus1/), [`grafana1/`](grafana1/) | Peranan Ansible Galaxy, `node_exporter`, *scraping* Prometheus, graf *gauge* & *counter*, tindanan kontena Prometheus + Grafana |

### Struktur Repositori

```text
devops-bootcamp/
├── README.md                 # Panduan utama pembelajaran dwibahasa (EN / BM)
├── notes.md                  # Nota pembelajaran Git
├── CONTRIBUTING.md           # Panduan sumbangan (amali branch & Pull Request)
├── aws1/                     # Amali AWS 1: Pengesahan IAM & AWS CLI
├── aws2/                     # Amali AWS 2: Nota EC2, IAM Role, SSM & S3
├── docker2/                  # Amali Docker 2: Binaan multi-stage & perbandingan saiz imej
├── terraform1/               # Terraform 1: Asas VPC, subnet awam & security group
├── terraform2/               # Terraform 2: S3 remote backend, variabel, subnet peribadi & EC2 + SSM
├── terraform3/               # Terraform 3: Modul Registry, NAT Gateway, user_data & Cloudflare Tunnel
├── terraform4/               # Terraform 4: Halaman web statik (Kad Pelajar Bootcamp)
├── terraform5/               # Terraform 5: Aplikasi Rackula di AWS (IAM + Docker Compose + SSM port forward)
├── ansible1/                 # Ansible 1: 3 nod EC2 melalui Terraform + inventori dinamik + playbook Nginx
├── ansible2/                 # Ansible 2: Templat Jinja2, variabel, handler & playbook besarkan cakera EBS
├── prometheus1/              # Prometheus 1: Pemasangan Prometheus & node_exporter melalui Ansible Galaxy
└── grafana1/                 # Grafana 1: Tindanan Docker Compose Prometheus + Grafana menerusi Ansible
```

---

### Panduan Langkah demi Langkah Mengikut Topik

#### Topik 1: Aliran Kerja Git & GitHub

**Apa yang dipelajari:** Aliran kerja kawalan versi lokal, menyemak sejarah perubahan (`git log`, `git diff`), menyelaraskan suntingan antara beberapa salinan klon, mencipta cabang (*branch*), dan menggabungkan kod melalui *Pull Request*.

**Fail:**
- [`README.md`](README.md) — Bermula sebagai latihan Sesi Git 1 untuk komit dan penyelarasan antara klon; kini menjadi panduan lengkap bootcamp dwibahasa.
- [`notes.md`](notes.md) — Nota ringkas mengenai `git log`, `git diff`, dan konsep *branch*.
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — Ditambah melalui cabang `tambah-contributing` dan digabungkan menerusi Pull Request.

**Langkah Latihan:**
1. Mulakan/klon repositori dan buat komit (`git init`, `git add`, `git commit`).
2. Semak status, perbezaan kod, dan sejarah komit (`git status`, `git diff`, `git log --oneline`).
3. Cipta cabang baharu, tolak ke GitHub, dan gabung melalui Pull Request (`git checkout -b`, `git push`, gabung PR).

---

#### Topik 2: Asas AWS (IAM, CLI, EC2, SSM & S3)

**Apa yang dipelajari:** Mengkonfigurasi kelayakan AWS CLI, mengesahkan identiti IAM, menyemak instans EC2, memautkan IAM Role untuk akses AWS Systems Manager (SSM) tanpa kunci SSH, serta mengurus baldi S3.

- **Langkah 2.1 — IAM & AWS CLI ([`aws1/`](aws1/))**
  - [`aws1/identity.txt`](aws1/identity.txt) — Output arahan `aws sts get-caller-identity` bagi mengesahkan identiti pengguna IAM pada AWS CLI.
- **Langkah 2.2 — EC2, IAM Role, SSM & S3 ([`aws2/`](aws2/))**
  - [`aws2/notes.txt`](aws2/notes.txt) — Rekod ID instans EC2 dan maklumat baldi S3 daripada arahan AWS CLI semasa amali EC2 + IAM Role + SSM + S3.

```bash
aws sts get-caller-identity
aws ec2 describe-instances --query 'Reservations[].Instances[].InstanceId'
aws s3 ls
```

---

#### Topik 3: Docker & Pengoptimuman Saiz Imej

**Apa yang dipelajari:** Menulis `Dockerfile` berbilang peringkat (*multi-stage build*) untuk memisahkan persekitaran binaan daripada persekitaran operasi supaya saiz imej kontena jauh lebih kecil dan selamat.

- **Langkah 3.1 — Binaan Multi-Stage ([`docker2/`](docker2/))**
  - [`docker2/Dockerfile`](docker2/Dockerfile) — Binaan dua peringkat:
    - **Peringkat 1 (`build`):** Menggunakan `node:20` untuk memasang kebergantungan (`npm clean-install`) dan membina aset aplikasi (`npm run build`).
    - **Peringkat 2 (`final`):** Menggunakan `nginx:alpine` yang ringan dan menyalin hanya folder `/app/dist` ke `/usr/share/nginx/html`.
  - [`docker2/notes.txt`](docker2/notes.txt) — Perbandingan saiz imej sebelum dan selepas pengoptimuman:
    - `app:v1`: **1.83 GB** penggunaan cakera (474 MB kandungan)
    - `app:v2`: **105 MB** penggunaan cakera (31.6 MB kandungan) — **pengurangan ~94%**

```bash
docker build -t app:v2 ./docker2
docker images
```

---

#### Topik 4: Infrastructure as Code (IaC) dengan Terraform

**Apa yang dipelajari:** Membina infrastruktur AWS secara deklaratif dari kosong, beralih kepada *remote state* di S3 dengan penguncian fail (*lockfile*), menggunakan modul rasmi Terraform Registry, mengautomasikan pemasangan dengan `user_data`, melindungi pelayan peribadi tanpa IP awam, dan menjalankan aplikasi kontena.

- **Langkah 4.1 — Rangkaian & Keselamatan Asas AWS ([`terraform1/`](terraform1/))**
  - [`terraform1/provider.tf`](terraform1/provider.tf) — Terraform `>= 1.15`, penyedia AWS `~> 6.0` (`ap-southeast-1`), dan sumber data `aws_caller_identity`.
  - [`terraform1/network.tf`](terraform1/network.tf) — VPC tersuai (`10.20.0.0/16`), subnet awam (`10.20.1.0/24`), Internet Gateway, jadual penghalaan awam, laluan lalai (`0.0.0.0/0`), dan pautan subnet.
  - [`terraform1/security.tf`](terraform1/security.tf) — *Security group* (`tf-web-sg`) yang membenarkan trafik masuk HTTP (port TCP `80`) dan semua trafik keluar.

- **Langkah 4.2 — Remote State S3, Pemboleh Ubah, Subnet Peribadi & EC2 + SSM ([`terraform2/`](terraform2/))**
  - [`terraform2/provider.tf`](terraform2/provider.tf) — Mengkonfigurasi **S3 remote backend** dengan sokongan lockfile natif (`use_lockfile = true`).
  - [`terraform2/variables.tf`](terraform2/variables.tf) — Menjadikan *Availability Zone* (`var.az`) boleh diubah suai melalui pemboleh ubah.
  - [`terraform2/network.tf`](terraform2/network.tf) — Menambah subnet peribadi (`10.20.2.0/24`) dan jadual penghalaan peribadi selain subnet awam.
  - [`terraform2/security.tf`](terraform2/security.tf) — *Security group* web (HTTP port `80` masuk, semua trafik keluar).
  - [`terraform2/ec2.tf`](terraform2/ec2.tf) — Carian automatik AMI Ubuntu 24.04 terkini (`data.aws_ami`) dan profil IAM `EC2-SSM-Role`, kemudian melancarkan 2 pelayan awam (`tf-server-1`, `tf-server-2`) dan 1 pelayan peribadi (`tf-server-private`).
  - [`terraform2/outputs.tf`](terraform2/outputs.tf) — Memaparkan alamat IP awam dan arahan `aws ssm start-session` yang sedia dijalankan.

- **Langkah 4.3 — Modul Registry, NAT Gateway, User Data & Cloudflare Tunnel ([`terraform3/`](terraform3/))**
  - [`terraform3/provider.tf`](terraform3/provider.tf) — *Remote backend* S3 untuk `terraform3`.
  - [`terraform3/network.tf`](terraform3/network.tf) — Menggunakan modul `terraform-aws-modules/vpc/aws` dengan subnet awam + peribadi serta **NAT Gateway tunggal** supaya pelayan peribadi boleh mencapai internet keluar.
  - [`terraform3/security.tf`](terraform3/security.tf) — Menggunakan modul `terraform-aws-modules/security-group/aws` untuk port HTTP `80`.
  - [`terraform3/ec2.tf`](terraform3/ec2.tf) — Menggunakan modul `terraform-aws-modules/ec2-instance/aws`, mengambil token rahsia daripada **AWS SSM Parameter Store** (`data.aws_ssm_parameter`), dan menjana skrip `user_data` menerusi `templatefile()`.
  - [`terraform3/userdata.sh`](terraform3/userdata.sh) — Memasang Docker secara automatik pada pelayan awam, memberi akses Docker kepada `ssm-user`, dan menjalankan kontena Nginx pada port `80`.
  - [`terraform3/userdata-tunnel.sh`](terraform3/userdata-tunnel.sh) — Memasang Docker dan Nginx pada pelayan peribadi, lalu menghidupkan kontena `cloudflare/cloudflared` menggunakan token SSM (tanpa perlu membuka sebarang port masuk).
  - [`terraform3/outputs.tf`](terraform3/outputs.tf) — IP awam, ID instans peribadi, dan arahan sesi SSM bagi kedua-dua pelayan.

- **Langkah 4.4 — Aset Halaman Web Statik ([`terraform4/`](terraform4/))**
  - [`terraform4/index.html`](terraform4/index.html) — Halaman web interaktif kad pelajar (*Aziman — DevOps Bootcamp 2026*) dengan reka bentuk gelap moden, animasi CSS, dan kesan 3D untuk latihan hos web.

- **Langkah 4.5 — Penerapan Aplikasi Penuh: Rackula di AWS ([`terraform5/`](terraform5/))**
  - [`terraform5/README.md`](terraform5/README.md) — Dokumentasi khusus amali merangkumi port (`8080` UI awam, `3001` API dalaman), seni bina, dan arahan SSM.
  - [`terraform5/provider.tf`](terraform5/provider.tf) — Penyedia AWS (`~> 6.74`) bersama *remote backend* S3.
  - [`terraform5/network.tf`](terraform5/network.tf) — VPC (`10.30.0.0/16`) dengan subnet awam, subnet peribadi, dan NAT Gateway.
  - [`terraform5/security.tf`](terraform5/security.tf) — *Security group* (`rackula-sg`) membuka port `8080` untuk antara muka web Rackula.
  - [`terraform5/iam.tf`](terraform5/iam.tf) — Mencipta IAM Role `rackula-ssm-role`, memautkan polisi `AmazonSSMManagedInstanceCore`, dan mencipta profil instans EC2 terus di dalam Terraform.
  - [`terraform5/ec2.tf`](terraform5/ec2.tf) — Melancarkan 3 pelayan Ubuntu 24.04 (2 awam + 1 peribadi) dengan `user_data_replace_on_change = true`.
  - [`terraform5/userdata.sh`](terraform5/userdata.sh) — Memasang Docker & Docker Compose, menyediakan storan kekal di `/opt/rackula/data`, memuat turun `docker-compose.persist.yml`, dan menjalankan `docker compose up -d`.
  - [`terraform5/outputs.tf`](terraform5/outputs.tf) — Memaparkan URL Rackula, ID pelayan, arahan shell SSM, serta arahan **SSM port forwarding** (`AWS-StartPortForwardingSession`) untuk mencapai pelayan peribadi secara lokal di `http://localhost:8080`.

```bash
cd terraform5   # atau terraform1 / terraform2 / terraform3
terraform init
terraform plan
terraform apply
terraform output
terraform destroy
```

---

#### Topik 5: Pengurusan Konfigurasi dengan Ansible + Terraform

**Apa yang dipelajari:** Menggabungkan Terraform (menyediakan infrastruktur) dengan Ansible (mengkonfigurasi sistem operasi, pakej, templat, servis, dan storan secara serentak ke atas berbilang pelayan).

- **Langkah 5.1 — 3 Nod Pelayan, Inventori Dinamik & Playbook Pertama ([`ansible1/`](ansible1/))**
  - [`ansible1/provider.tf`](ansible1/provider.tf) — Mengkonfigurasi penyedia AWS + `hashicorp/local` dan *remote backend* S3.
  - [`ansible1/network.tf`](ansible1/network.tf) — VPC awam (`10.20.0.0/16`) menggunakan modul VPC.
  - [`ansible1/security.tf`](ansible1/security.tf) — Membuka HTTP (`80`) secara awam dan mengehadkan SSH (`22`) secara dinamik hanya kepada IP awam semasa anda (`/32`) melalui `data.http` (`https://ipv4.icanhazip.com`).
  - [`ansible1/ec2.tf`](ansible1/ec2.tf) & [`ansible1/outputs.tf`](ansible1/outputs.tf) — Menyediakan `node1`, `node2`, dan `node3` (`t3.micro`, Ubuntu 24.04) bersama kunci SSH `ubuntu-key` dan output IP awam.
  - [`ansible1/inventory.tf`](ansible1/inventory.tf) & [`ansible1/inventory.ini.tftpl`](ansible1/inventory.ini.tftpl) — Menggunakan `local_file` + `templatefile()` untuk menjana fail `inventory.ini` bagi Ansible.
  - [`ansible1/ansible.cfg`](ansible1/ansible.cfg) — Menetapkan inventori lalai (`inventory.ini`), mematikan semakan kekunci hos SSH, dan mengaktifkan pengesanan Python secara automatik.
  - [`ansible1/playbook-web.yaml`](ansible1/playbook-web.yaml) — Memasang `nginx`, memulakan dan mendayakan servisnya, serta menulis fail `/var/www/html/index.html` berbeza bagi setiap pelayan menggunakan `{{ inventory_hostname }}`.

- **Langkah 5.2 — Templat Jinja2, Pemboleh Ubah, Handler & Pembesaran Cakera ([`ansible2/`](ansible2/))**
  - [`ansible2/provider.tf`](ansible2/provider.tf), [`ansible2/network.tf`](ansible2/network.tf), [`ansible2/security.tf`](ansible2/security.tf), [`ansible2/outputs.tf`](ansible2/outputs.tf), [`ansible2/ansible.cfg`](ansible2/ansible.cfg) — Konfigurasi infrastruktur & Ansible dengan sekatan IP SSH secara dinamik.
  - [`ansible2/inventory.tf`](ansible2/inventory.tf) & [`ansible2/inventory.ini.tftpl`](ansible2/inventory.ini.tftpl) — Mengisi alamat IP `node1`, `node2`, dan `node3` secara dinamik ke dalam `inventory.ini` melalui `${node1_ip}`–`${node3_ip}`.
  - [`ansible2/ec2.tf`](ansible2/ec2.tf) — Membesarkan volum akar EBS kepada `16 GB` (`root_block_device = { size = 16 }`) pada ketiga-tiga nod.
  - [`ansible2/playbook-disk.yaml`](ansible2/playbook-disk.yaml) — Membesarkan partisyen (`growpart /dev/nvme0n1 1`) dan sistem fail (`resize2fs /dev/nvme0n1p1`) pada semua nod secara idempoten dengan `register`, `changed_when`, dan `failed_when`.
  - [`ansible2/playbook-web.yaml`](ansible2/playbook-web.yaml) — Menggunakan pemboleh ubah (`site_title`, `site_owner`, `web_port`), menyebar templat Jinja2, dan mencetuskan **handler** `Restart nginx` melalui `notify` apabila fail konfigurasi Nginx berubah.
  - [`ansible2/index.html.j2`](ansible2/index.html.j2) — Papan pemuka status pelayan awan interaktif yang memaparkan data langsung `ansible_facts` (nama hos, FQDN, IPv4, memori, vCPU, OS/kernel, seni bina, masa kemas kini) serta pemboleh ubah playbook.
  - [`ansible2/nginx-site.conf.j2`](ansible2/nginx-site.conf.j2) — Templat konfigurasi tapak Nginx yang menggunakan pemboleh ubah `{{ web_port }}`.

```bash
cd ansible2   # atau ansible1
terraform init
terraform apply

ansible nodes -m ping
ansible-playbook playbook-disk.yaml   # ansible2 sahaja: besarkan cakera akar
ansible-playbook playbook-web.yaml    # konfigurasi Nginx & pasang laman web

terraform destroy
```

---

#### Topik 6: Pemantauan & Kebolehcerapan (Prometheus & Grafana)

**Apa yang dipelajari:** Memasang pengumpul metrik pelayan dengan `node_exporter`, mengkonfigurasi sasaran *scrape* Prometheus menggunakan peranan (*role*) Ansible Galaxy, menganalisis graf metrik jenis *gauge* dan *counter*, serta menjalankan tindanan pemantauan Prometheus + Grafana berkontena secara kekal menggunakan Docker Compose dan Ansible.

- **Langkah 6.1 — Prometheus & `node_exporter` melalui Ansible Galaxy ([`prometheus1/`](prometheus1/))**
  - [`prometheus1/security.tf`](prometheus1/security.tf) — Menambah peraturan trafik masuk untuk Prometheus (`9090`, dihadkan kepada IP awam anda `/32`) dan `node_exporter` (`9100`) selain HTTP (`80`) dan SSH (`22`).
  - [`prometheus1/outputs.tf`](prometheus1/outputs.tf) — Memaparkan IP awam dan **IP peribadi** (`node1_private_ip`–`node3_private_ip`) supaya Prometheus dapat mengumpul metrik melalui rangkaian dalaman VPC.
  - [`prometheus1/playbook-exporter.yaml`](prometheus1/playbook-exporter.yaml) — Memasang `node_exporter` pada ketiga-tiga nod menggunakan peranan Ansible Galaxy `prometheus.prometheus.node_exporter`.
  - [`prometheus1/playbook-prometheus.yaml`](prometheus1/playbook-prometheus.yaml) — Memasang Prometheus pada `node1` melalui `prometheus.prometheus.prometheus` serta menetapkan `prometheus_scrape_configs` bagi memantau Prometheus sendiri (`localhost:9090`) dan sasaran `node_exporter` (`:9100`) untuk melihat graf *gauge* dan *counter*.

- **Langkah 6.2 — Tindanan Kontena Prometheus + Grafana ([`grafana1/`](grafana1/))**
  - [`grafana1/provider.tf`](grafana1/provider.tf) — Menggunakan kunci *remote state* S3 khusus (`grafana/terraform.tfstate`).
  - [`grafana1/ec2.tf`](grafana1/ec2.tf) — Menaik taraf `node1` (pelayan pemantauan) kepada `t3.small` (volum akar `16 GB`) sambil mengekalkan `node2` dan `node3` pada `t3.micro`.
  - [`grafana1/security.tf`](grafana1/security.tf) — Membuka port TCP `3000` untuk antara muka web Grafana yang dihadkan kepada IP awam anda (`/32`).
  - [`grafana1/prometheus.yaml`](grafana1/prometheus.yaml) — Fail konfigurasi Prometheus (`scrape_interval: 15s`) yang mensasarkan `localhost:9090` dan nod `node_exporter` peribadi (`:9100`).
  - [`grafana1/compose.yaml`](grafana1/compose.yaml) — Menakrifkan tindanan Docker Compose dengan `prom/prometheus` (port `9090`, *bind mount* `./prometheus.yaml`) dan `grafana/grafana` (port `3000`, volum bernama kekal `grafana-data:/var/lib/grafana`) dengan dasar `restart: unless-stopped`.
  - [`grafana1/playbook-stack.yaml`](grafana1/playbook-stack.yaml) — Memasang Docker pada `node1` menggunakan peranan Ansible Galaxy `geerlingguy.docker` (menambah `ubuntu` ke dalam `docker_users`), mencipta direktori `/opt/monitoring`, menyalin `prometheus.yaml` dan `compose.yaml`, lalu melancarkan kontena melalui `docker compose up -d`.
  - [`grafana1/playbook-exporter.yaml`](grafana1/playbook-exporter.yaml) — Memasang `node_exporter` pada semua nod melalui `prometheus.prometheus.node_exporter`.

```bash
# Pasang koleksi & peranan Ansible Galaxy yang diperlukan
ansible-galaxy collection install prometheus.prometheus
ansible-galaxy role install geerlingguy.docker

# Langkah 6.1 — Prometheus + node_exporter (prometheus1/)
cd prometheus1
terraform init && terraform apply
ansible-playbook playbook-exporter.yaml
ansible-playbook playbook-prometheus.yaml

# Langkah 6.2 — Tindanan Docker Compose Prometheus + Grafana (grafana1/)
cd ../grafana1
terraform init && terraform apply
ansible-playbook playbook-exporter.yaml
ansible-playbook playbook-stack.yaml
```

### Prasyarat & Peralatan Digunakan
- **Git** — Kawalan versi & kolaborasi GitHub
- **AWS CLI** + **Session Manager Plugin** — Pengurusan AWS & akses SSM tanpa kunci SSH
- **Docker** & **Docker Compose** — Binaan kontena & tindanan berbilang kontena
- **Terraform (`>= 1.15`)** — Penyediaan infrastruktur AWS secara deklaratif (`ap-southeast-1`)
- **Ansible** + **Ansible Galaxy** + **Kunci SSH (`~/.ssh/id_ed25519`)** — Pengurusan konfigurasi berbilang nod & peranan komuniti (`prometheus.prometheus`, `geerlingguy.docker`)
- **Prometheus & Grafana** — Pengumpulan metrik (`node_exporter`), graf PromQL, dan papan pemuka pemantauan
