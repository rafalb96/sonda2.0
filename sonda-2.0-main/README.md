# SONDA 2.0 – Ansible skeleton (bare bones)

Ten szkielet stawia minimalny stack:
- Elasticsearch + Kibana (single-node, **bez TLS** – PoC),
- Arkime (capture + viewer),
- Zeek,
- Suricata (EVE JSON),
- RITA (MongoDB + timer importu),
- (opcjonalnie) Fleet Server,
- Elastic Agent **standalone** (zbiera Zeek/Suricata do ES).

## Quick start
```bash
sudo apt update
sudo apt install -y ansible git docker.io docker-compose-plugin curl jq python3-pip
sudo usermod -aG docker $USER
newgrp docker

# Rozpakuj projekt i wejdź
cd sonda-ansible

# Edytuj konfigurację (interfejs SPAN, wersje)
nano inventories/default/group_vars/all.yml

# Uruchom
ansible-playbook playbooks/site.yml -K
```
