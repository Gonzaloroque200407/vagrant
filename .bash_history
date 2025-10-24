hostname
nproc
free -h
ls /vagrant
sudo apt-get update -y
sudo apt-get install -y apache2
echo "ok gonza" | sudo tee /var/www/html/ok.txt
exit
sudo systemctl restart gunicorn apache2
sudo a2ensite app.conf
sudo a2dissite 000-default.conf || true
sudo systemctl reload apache2
curl -v http://127.0.0.1/
curl -v http://127.0.0.1/health
exit
hostnmae
hostname
exit
sudo mysql <<'SQL'

CREATE DATABASE IF NOT EXISTS labcloud;
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED WITH mysql_native_password BY 'labpass';
GRANT ALL PRIVILEGES ON labcloud.* TO 'labuser'@'localhost';
FLUSH PRIVILEGES;
SQL

sudo mkdir -p /var/sandboxes
sudo chown vagrant:vagrant /var/sandboxes
sudo nano /opt/app/appy.py
curl -s -X POST http://localhost:8080/environments   -H 'Content-Type: application/json'   -d '{"name":"env1","cpu_quota_pct":50,"mem_limit_mb":256,
       "cmd":"python3 -c \"import time; [print(i) or time.sleep(1) for i in range(10)]\""}' | jq .
sudo nano /opt/app/app.py
sudo rm -f /opt/app/appy.py
sudo systemctl restart guicorn
sudo systemctl restart gunicorn
sudo systemctl status gunicorn --no-pager | tail -n 20
sudo apt-get update -y
sudo apt-get install -y jq
curl -s -X POST http://127.0.0.1/environments   -H 'Content-Type: application/json'   -d '{"name":"env1","cpu_quota_pct":50,"mem_limit_mb":256,
       "cmd":"python3 -c \"import time; [print(i) or time.sleep(1) for i in range(10)]\""}' | jq .
sudo test -f /opt/app/appy.py && sudo mv /opt/app/appy.py /opt/app/app.py
sudo systemctl restart gunicorn
sudo systemctl status gunicorn --no-pager | tail -n 20
curl -s -X POST http://127.0.0.1/environments   -H 'Content-Type: application/json'   -d '{"name":"env1","cpu_quota_pct":50,"mem_limit_mb":128,"cmd":"echo hello"}'
journalctl -u gunicorn -n 80 --no-pager
journalctl -u gunicorn --since -5m --no-pager | tail -n 200
sudo mysql <<'SQL'
CREATE DATABASE IF NOT EXISTS labcloud;
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED WITH mysql_native_password BY 'labpass';
GRANT ALL PRIVILEGES ON labcloud.* TO 'labuser'@'localhost';
FLUSH PRIVILEGES;
USE labcloud;

CREATE TABLE IF NOT EXISTS environments(
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(64) NOT NULL,
  cpu_quota_pct INT NOT NULL,
  mem_limit_mb INT NOT NULL,
  io_limit VARCHAR(32),
  cmd TEXT,
  status ENUM('running','stopped','error') DEFAULT 'stopped',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS runs(
  id INT AUTO_INCREMENT PRIMARY KEY,
  environment_id INT NOT NULL,
  unit_name VARCHAR(128),
  command TEXT NOT NULL,
  output_path VARCHAR(255),
  state ENUM('running','finished','error') DEFAULT 'running',
  started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  finished_at TIMESTAMP NULL,
  FOREIGN KEY (environment_id) REFERENCES environments(id) ON DELETE CASCADE
);
[Bsudo mysql <<'SQL'
CREATE DATABASE IF NOT EXISTS labcloud;
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED WITH mysql_native_password BY 'labpass';
GRANT ALL PRIVILEGES ON labcloud.* TO 'labuser'@'localhost';
FLUSH PRIVILEGES;
USE labcloud;

CREATE TABLE IF NOT EXISTS environments(
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(64) NOT NULL,
  cpu_quota_pct INT NOT NULL,
  mem_limit_mb INT NOT NULL,
  io_limit VARCHAR(32),
  cmd TEXT,
  status ENUM('running','stopped','error') DEFAULT 'stopped',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS runs(
  id INT AUTO_INCREMENT PRIMARY KEY,
  environment_id INT NOT NULL,
  unit_name VARCHAR(128),
  command TEXT NOT NULL,
  output_path VARCHAR(255),
  state ENUM('running','finished','error') DEFAULT 'running',
  started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  finished_at TIMESTAMP NULL,
  FOREIGN KEY (environment_id) REFERENCES environme
exit
cls
journalctl -u gunicorn --since -5m --no-pager | tail -n 200
sdadasd
SQL

sudo mysql <<'SQL'
sudo mysql <<'SQL'DSADADASD
sql
SQL

CREATE DATABASE IF NOT EXISTS labcloud;
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED WITH mysql_native_password BY 'labpass';
GRANT ALL PRIVILEGES ON labcloud.* TO 'labuser'@'localhost';
FLUSH PRIVILEGES;
USE labcloud;
CREATE TABLE IF NOT EXISTS environments(
);
CREATE TABLE IF NOT EXISTS runs(
);
sudo mysql <<'SQL'
CREATE DATABASE IF NOT EXISTS labcloud;
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED WITH mysql_native_password BY 'labpass';
GRANT ALL PRIVILEGES ON labcloud.* TO 'labuser'@'localhost';
FLUSH PRIVILEGES;
USE labcloud;

CREATE TABLE IF NOT EXISTS environments(
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(64) NOT NULL,
  cpu_quota_pct INT NOT NULL,
  mem_limit_mb INT NOT NULL,
  io_limit VARCHAR(32),
  cmd TEXT,
  status ENUM('running','stopped','error') DEFAULT 'stopped',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS runs(
  id INT AUTO_INCREMENT PRIMARY KEY,
  environment_id INT NOT NULL,
  unit_name VARCHAR(128),
  command TEXT NOT NULL,
  output_path VARCHAR(255),
  state ENUM('running','finished','error') DEFAULT 'running',
  started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  finished_at TIMESTAMP NULL,
  FOREIGN KEY (environment_id) REFERENCES environments(id) ON DELETE CASCADE
);
SQL

sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
cat > /tmp/env.json <<'JSON'
{
  "name": "env1",
  "cpu_quota_pct": 50,
  "mem_limit_mb": 128,
  "cmd": "echo hello"
}

JSON

curl -i -s -o /tmp/resp.json -w "HTTP %{http_code}\n"   -X POST http://127.0.0.1/environments   -H 'Content-Type: application/json'   --data-binary @/tmp/env.json
cat /tmp/resp.json
curl -s http://127.0.0.1/environments | jq .
curl -s -X POST http://127.0.0.1/runs -H 'Content-Type: application/json' -d '{"environment_id":1}' | jq .
curl -s -X POST http://127.0.0.1/runs   -H 'Content-Type: application/json'   -d '{"environment_id":1}' | jq .
journal ctl -u gunicorn -n 50 --no-pager
journalctl -u gunicorn -n 50 --no-pager
sudo sed -n '1,120p' /etc/systemd/system/gunicorn.service
sudo sed -i 's|^Environment=.*|Environment="PATH=/opt/app/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"|' /etc/systemd/system/gunicorn.service
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn --no-pager | tail -n 20
sudo -n true && echo "sudo OK (NOPASSWD)"
curl -s http://127.0.0.1/environments | jq .
curl -s -X POST http://127.0.0.1/runs   -H 'Content-Type: application/json'   -d '{"environment_id":1}' | jq .
curl -s http://127.0.0.1/runs | jq .
curl -s http://127.0.0.1/runs/1/output
curl -s http://127.0.0.1/runs/2/output
sudo ls -l /var/sandboxes/1/run-*.log
sudo tail -n +1 -v /var/sandboxes/1/run-*.log
curl -s -X POST http://127.0.0.1/runs   -H 'Content-Type: application/json'   -d '{"environment_id":1,"command":"echo hello from run && date"}' | jq .
sudo ls -l /var/sandboxes/1/run-*.log
curl -s http://127.0.0.1/runs/3/output
exit
hostname
exit
udo tee /opt/app/app.py >/dev/null <<'PY'
sudo tee /opt/app/app.py >/dev/null <<'PY'
import os, subprocess, shlex, datetime
from flask import Flask, request, jsonify, Response, abort, send_file
# --- config ---
DB = dict(host="localhost", user="labuser", password="labpass", database="labcloud")
SANDBOX_ROOT = "/var/sandboxes"
SUDO = "/usr/bin/sudo"
SYSTEMD_RUN = "/usr/bin/systemd-run"
import mysql.connector
app = Flask(__name__)
# --- helpers ---
def db(): return mysql.connector.connect(**DB)
def ensure_dir(p): os.makedirs(p, exist_ok=True)
def init_db():
def unit_name(env_id, run_id): return f"env{env_id}-run{run_id}"
def systemctl_is_active(unit):
# --- rotas básicas ---
@app.get("/health")
def health(): return {"status":"ok","time":datetime.datetime.utcnow().isoformat()+"Z"}
# --- environments ---
@app.post("/environments")
def create_environment():
@app.get("/environments")
def list_environments():
@app.post("/environments/<int:env_id>/stop")
def stop_env(env_id):
# --- runs ---
@app.post("/runs")
def start_run():
@app.get("/runs")
def list_runs():
@app.get("/runs/<int:run_id>/output")
def get_output(run_id):
@app.get("/runs/<int:run_id>/download")
def download_output(run_id):
# --- UI simples em /ui ---
@app.get("/ui")
def ui():
<input name="cpu" type="number" value="50" min="1" max="100"> % CPU
<input name="mem" type="number" value="256" min="32"> MB RAM
<input name="cmd" style="width:40%" placeholder='cmd padrão (ex: echo hello)'>
<button>Criar</button></form>
<pre id="envs"></pre>
<h2>Runs</h2>
<form id="frun"><input name="env" type="number" placeholder="environment_id" required>
<input name="cmd" style="width:40%" placeholder="command (opcional)">
<button>Start</button></form>
<pre id="runs"></pre>
<h3>Output</h3>
<form id="fout"><input name="run" type="number" placeholder="run_id" required>
<button>Ver</button> <a id="dl" href="#">Download</a></form>
<pre id="log"></pre>
<script>
const $=s=>document.querySelector(s);
async function listEnvs(){ $('#envs').textContent = await (await fetch('/environments')).text() }
async function listRuns(){ $('#runs').textContent = await (await fetch('/runs')).text() }
$('#fenv').onsubmit=async e=>{e.preventDefault();
};
$('#frun').onsubmit=async e=>{e.preventDefault();
};
$('#fout').onsubmit=async e=>{e.preventDefault();
};
listEnvs(); listRuns();
</script>"""
    return Response(html, mimetype="text/html")

# cria tabelas mesmo com gunicorn importando
init_db()

if __name__ == "__main__":
    app.run("127.0.0.1", 8000)
PY
</script>"""
# cria tabelas mesmo com gunicorn importando
init_db() if __name__ == "__main__":;     app.run("127.0.0.1", 8000)
PY
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
curl -s http://127.0.0.1/health
curl -s http://127.0.0.1/environments | jq .
ls
ls -lh
hostname
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
exit
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo visudo
sudo systemd-run --unit=test-labcloud bash -lc "echo 'teste ok' >> /tmp/test-lab.log"
cat /tmp/test-lab.log
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo systemctl status mysql
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
curl -s -X POST http://127.0.0.1/runs -H 'Content-Type: application/json' -d '{"environment_id":21,"command":"date"}' | jq .
curl -s http://127.0.0.1/runs/26/output
exit
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo systemctl status gunicorn
sudo nano /etc/systemd/system/gunicorn.service
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo nano /etc/systemd/system/gunicorn.service
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo nano /etc/systemd/system/gunicorn.service
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo journalctl -u gunicorn -n 30 --no-pager
sudo python3 -m py_compile /opt/app/app.py
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo mkdir -p /opt/app/templates
sudo nano /opt/app/templates/ui.html
sudo systemctl restart gunicorn
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/ui.html
cd /opt/app
ls
mkdir -p static/
ls
ls static
cd static
cd ..
sudo nano /opt/app/static/style.css
sudo systemctl restart gunicorn
sudo systemctl restart apache2
cd /opt/app
sudo apt install sqlite3 -y
cd ..
sudo apt install sqlite3 -y
sudo sqlite3 /opt/app/labcloud.db
sudo apt install python3-flask python3-venv util-linux -y
sqlite3 /opt/app/labcloud.db "SELECT name FROM sqlite_master WHERE type='table';"
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
curl -X POST http://127.0.0.1/environments -H "Content-Type: application/json"      -d '{"name": "env1", "cpu_quota_pct": 50, "mem_limit_mb": 256}'
sudo journalctl -u gunicorn --no-pager | tail -n 30
ls
cd opt
ls
cd app
ls
cd ..
exit
sudo systemctl stop gunicorn
sudo chown -R vagrant:vagrant /opt/app
sudo chmod 775 /opt/app
ls
cd /opt
ls
cd app
ls
cd ..
sudo chmod 664 /opt/app/labcloud.db
sudo nano /etc/systemd/system/gunicorn.service
sudo systemctl daemon-reload
sudo systemctl start gunicorn
sudo systemctl status gunicorn --no-pager
sqlite3 /opt/app/labcloud.db "INSERT INTO environments(name,cpu_quota_pct,mem_limit_mb,status,created_at)
 VALUES('permtest',50,256,'stopped',datetime('now'));"
curl -s -X POST http://127.0.0.1/environments   -H 'Content-Type: application/json'   -d '{"name":"env1","cpu_quota_pct":50,"mem_limit_mb":256}' | jq .
curl -s http://127.0.0.1/environments | jq .
sudo nano /opt/app/app.py
sudo systemctl restart gunicorn
sudo chown -R vagrant:vagrant /opt/app
sudo chmod 775 /opt/app
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo apt update
sudo apt install -y cgroup-tools python3-psutil
sudo mkdir -p /sys/fs/cgroup/labcloud
sudo chmod -R 777 /sys/fs/cgroup/labcloud
ls /sys/fs/cgroup
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
ls /opt/app/.venv/bin/gunicorn
which gunicorn
sudo journalctl -u gunicorn -n 20 --no-pager
which gunicorn
source /opt/app/.venv/bin/activate
pip install psutil
pip show psutil
ls
cd ..
ls
deactivate
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
echo {cpu_quota} > cpu.max
echo "50000 100000" | sudo tee /sys/fs/cgroup/cpu.max
sudo systemctl edit systemd-logind.service
exit
sudo mkdir -p /sys/fs/cgroup/labcloud/env1
echo "50000 100000" | sudo tee /sys/fs/cgroup/labcloud/env1/cpu.max
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart systemd-logind
sudo mkdir -p /sys/fs/cgroup/labcloud/env1
echo "50000 100000" | sudo tee /sys/fs/cgroup/labcloud/env1/cpu.max
sudo mkdir -p /opt/app/cgroup_sim
sudo chmod -R 777 /opt/app/cgroup_sim
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn 
curl -s http://127.0.0.1/environments | jq
curl -s -X POST http://127.0.0.1/environments -H "Content-Type: application/json" -d '{"name":"env1","cpu_quota_pct":50,"mem_limit_mb":256}' | jq
curl -s http://127.0.0.1/stats | jq
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn 
curl -s -X POST http://127.0.0.1/environments   -H "Content-Type: application/json"   -d '{"name":"env1","cpu_quota_pct":50,"mem_limit_mb":256}' | jq
curl -s http://127.0.0.1/stats | jq
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn 
curl -X PUT http://127.0.0.1/update -H "Content-Type: application/json" -d '{"id": 1, "cpu_quota_pct": 80, "mem_limit_mb": 512}' | jq
curl -X PUT http://127.0.0.1/update -H "Content-Type: application/json" -d '{"id": 1, "cpu_quota_pct": 80, "mem_limit_mb": 512}' | jq
curl -X PUT http://127.0.0.1/update -H "Content-Type: application/json" -d '{"id":1,"cpu_quota_pct":80,"mem_limit_mb":512}' | jq
curl -v http://127.0.0.1/update
curl -X PUT http://127.0.0.1/update -H "Content-Type: application/json" -d '{"id":1,"cpu_quota_pct":80,"mem_limit_mb":512}'
sudo journalctl -u gunicorn -n 30 --no-pager
sudo mkdir -p /opt/app/cgroup_sim/permtest
sudo chmod -R 777 /opt/app/cgroup_sim
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X PUT http://127.0.0.1/update -H "Content-Type: application/json" -d '{"id":1,"cpu_quota_pct":80,"mem_limit_mb":512}'
exit
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo mkdir -p /opt/app/cgroup_sim/env1
sudo chmod -R 777 /opt/app/cgroup_sim
curl -s http://127.0.0.1/environments | jq
curl -X PUT http://127.0.0.1/update -H "Content-Type: application/json" -d '{"id":1,"cpu_quota_pct":80,"mem_limit_mb":512}' | jq
curl -s http://127.0.0.1/stats | jq
sudo mkdir -p /opt/app/cgroup_sim/env1
sudo bash -c 'echo "usage_usec 123456" > /opt/app/cgroup_sim/env1/cpu.stat'
sudo bash -c 'echo 268435456 > /opt/app/cgroup_sim/env1/memory.current'
sudo bash -c 'echo "50000 100000" > /opt/app/cgroup_sim/env1/cpu.max'
sudo bash -c 'echo 536870912 > /opt/app/cgroup_sim/env1/memory.max'
sudo chmod -R 777 /opt/app/cgroup_sim
curl -s http://127.0.0.1/stats | jq
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X POST http://127.0.0.1/environments -H "Content-Type: application/json" -d '{"name":"env3","cpu_quota_pct":70,"mem_limit_mb":512}' | jq
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X POST http://127.0.0.1/environments -H "Content-Type: application/json" -d '{"name":"env3","cpu_quota_pct":70,"mem_limit_mb":512}' | jq
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X POST http://127.0.0.1/environments -H "Content-Type: application/json" -d '{"name":"env3","cpu_quota_pct":70,"mem_limit_mb":512}' | jq
curl -X PUT http://127.0.0.1/update -H "Content-Type: application/json" -d '{"id":1,"cpu_quota_pct":80,"mem_limit_mb":1024}' | jq
curl -s http://127.0.0.1/stats | jq
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X POST http://127.0.0.1/environments -H "Content-Type: application/json" -d '{"name":"env4","cpu_quota_pct":60,"mem_limit_mb":256}' | jq
curl -s http://127.0.0.1/stats | jq
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X POST http://127.0.0.1/environments -H "Content-Type: application/json" -d '{"name":"env5","cpu_quota_pct":60,"mem_limit_mb":256}' | jq
watch -n 5 "curl -s http://127.0.0.1/stats | jq"
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X POST http://127.0.0.1/environments -H "Content-Type: application/json" -d '{"name":"env1","cpu_quota_pct":60,"mem_limit_mb":512}' | jq
watch -n 5 "curl -s http://127.0.0.1/stats | jq"
exit
cd /opt/app
ls
cd ..
sudo nano /opt/app/app.py
sudo mkdir -p /opt/app/cgroup_sim
sudo chmod -R 777 /opt/app/cgroup_sim
sudo mkdir -p /opt/app/templates
sudo mkdir -p /opt/app/static
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
curl -X POST http://127.0.0.1:8000/environments -H "Content-Type: application/json" -d '{"name":"env1","cpu_quota_pct":60,"mem_limit_mb":512}' | jq
curl -s http://127.0.0.1:8000/stats | jq
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo journal ctl -u gunicorn -n 30 --no-pager
sudo journalctl -u gunicorn -n 30 --no-pager
sudo nano /opt/app/app.py
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo mkdir -p /opt/app/templates /opt/app/static /opt/app/cgroup_sim
sudo chmod -R 777 /opt/app
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
exit
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
ls
cd var
cd /var
ls
cd /sys
ls
cd fs
ls
cd cgroup
ls
cat cgroup.stat
cd ..
exit
cat /sys/fs/cgroup/cgroup.controllers
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo journalctl -u gunicorn -n 30 --no-pager
sudo mkdir -p /sys/fs/cgroup/labcloud
sudo chmod -R 777 /sys/fs/cgroup/labcloud
sudo mkdir -p /sys/fs/cgroup/labcloud
sudo chown -R vagrant:vagrant /sys/fs/cgroup/labcloud
sudo chmod -R 755 /sys/fs/cgroup/labcloud
sudo bash -c "echo '+cpu +memory' > /sys/fs/cgroup/cgroup.subtree_control"
sudo systemctl edit gunicorn
sudo rm -rf /etc/systemd/system/gunicorn.service.d
sudo mkdir -p /etc/systemd/system/gunicorn.service.d
sudo nano /etc/systemd/system/gunicorn.service.d/override.conf
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo nano /etc/systemd/system/gunicorn.service.d/override.conf
sudo systemctl stop gunicorn 
sudo systemctl stop gunicorn
sudo rm -rf /etc/systemd/system/gunicorn.service.d
sudo systemctl daemon-reload
sudo bash -c 'cat > /etc/systemd/system/gunicorn.service.d/override.conf <<EOF
[Service]
User=root
Group=root
Delegate=yes
WorkingDirectory=/opt/app
Environment="PATH=/opt/app/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin"
ExecStart=/opt/app/.venv/bin/gunicorn -b 127.0.0.1:8000 app:app
Restart=always
EOF
EOF'
sudo bash -c 'cat > /etc/systemd/system/gunicorn.service.d/override.conf <<EOF
[Service]
User=root
Group=root
Delegate=yes
WorkingDirectory=/opt/app
Environment="PATH=/opt/app/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin"
ExecStart=/opt/app/.venv/bin/gunicorn -b 127.0.0.1:8000 app:app
Restart=always
EOF'
sudo mkdir -p /etc/systemd/system/gunicorn.service.d
sudo bash -c 'cat <<EOF > /etc/systemd/system/gunicorn.service.d/override.conf
[Service]
User=root
Group=root
Delegate=yes
WorkingDirectory=/opt/app
Environment="PATH=/opt/app/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin"
ExecStart=/opt/app/.venv/bin/gunicorn -b 127.0.0.1:8000 app:app
Restart=always
EOF'
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo rm -rf /etc/systemd/system/gunicorn.service.d
sudo systemctl daemon-reload
sudo mkdir -p /etc/systemd/system/gunicorn.service.d
sudo bash -c 'cat <<EOF > /etc/systemd/system/gunicorn.service.d/override.conf
[Service]
User=root
Group=root
Delegate=yes
WorkingDirectory=/opt/app
Environment="PATH=/opt/app/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin"
ExecStart=/opt/app/.venv/bin/gunicorn -b 127.0.0.1:8000 app:app
Restart=always
EOF'
cat /etc/systemd/system/gunicorn.service.d/override.conf
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl cat gunicorn
sudo nano /etc/systemd/system/gunicorn.service
sudo rm -rf /etc/systemd/system/gunicorn.service.d
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo mkdir -p /sys/fs/cgroup/labcloud/teste
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo tail -n 30 /var/log/syslog | grep gunicorn
sudo journalctl -u gunicorn -n 50 --no-pager
sudo journalctl -u gunicorn -xe --no-pager
ls -ld /sys/fs/cgroup/labcloud
ls -l /sys/fs/cgroup/labcloud
ps -aux | grep gunicorn
sudo journalctl -u gunicorn -n 50 --no-pager
sudo mkdir -p /sys/fs/cgroup/labcloud/testmanual
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/labcloud/testmanual/cpu.max'
sudo nano /etc/systemd/system/gunicorn.service
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo mkdir -p /sys/fs/cgroup/labcloud/testmanual
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/labcloud/testmanual/cpu.max'
systemctl show gunicorn | grep Delegate
mount | grep cgroup
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/labcloud
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/gunicorn.service/cgroup.subtree_control'
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/labcloud
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/gunicorn.service/cgroup.subtree_control'
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/cgroup.subtree_control'
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/gunicorn.service/cgroup.subtree_control'
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/labcloud
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/gunicorn.service/cgroup.subtree_control'
sudo systemctl stop gunicorn
ps aux | grep gunicorn
sudo kill -9 gunicorn
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/cgroup.subtree_control'
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/gunicorn.service/cgroup.subtree_control'
systemctl show -p ControlGroup gunicorn
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/cgroup.subtree_control'
sudo bash -c 'echo "+cpu +memory" > /sys/fs/cgroup/system.slice/gunicorn.service/cgroup.subtree_control'
cat /sys/fs/cgroup/system.slice/gunicorn.service/cgroup.subtree_control
sudo systemctl start gunicorn 
sudo systemctl status gunicorn 
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/env1
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/system.slice/gunicorn.service/env1/cpu.max'
sudo systemctl edit gunicorn
sudo nano /etc/systemd/system.conf
sudo nano /etc/systemd/system.conf.d/99-delegate.conf
sudo mkdir -p /etc/systemd/system.conf.d
sudo nano /etc/systemd/system.conf.d/99-delegate.conf
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo reboot
vagrant status
mount | grep cgroup
systemctl show gunicorn | grep Delegate
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/env1
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/system.slice/gunicorn.service/env1/cpu.max'
sudo nano /etc/systemd/system/gunicorn.service
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
sudo systemctl status gunicorn
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/env1
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/system.slice/gunicorn.service/env1/cpu.max'
ls -ld /sys/fs/cgroup/system.slice/gunicorn.service
sudo systemctl stop gunicorn
sudo chown -R vagrant:vagrant /sys/fs/cgroup/system.slice/gunicorn.service
sudo systemctl start gunicorn
sleep 1
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/env1
sudo chown -R vagrant:vagrant /sys/fs/cgroup/system.slice/gunicorn.service
sudo chmod -R 755 /sys/fs/cgroup/system.slice/gunicorn.service
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/system.slice/gunicorn.service/env1/cpu.max'
sudo nano /etc/systemd/system.conf.d/99-delegate.conf
sudo systemctl daemon-reexec 
sudo systemctl daemon-reload
sudo reboot
systemctl show gunicorn | grep Delegate
sudo mkdir -p /sys/fs/cgroup/system.slice/gunicorn.service/env1
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/system.slice/gunicorn.service/env1/cpu.max'
sudo nano /etc/systemd/system/gunicorn.slice
sudo systemctl edit --full gunicorn
sudo systemctl daemon-reexec 
sudo systemctl daemon-reload
sudo systemctl restart gunicorn
systemctl status gunicorn | grep CGroup
sudo mkdir -p /sys/fs/cgroup/gunicorn.slice/gunicorn.service/env1
sudo bash -c 'echo "20000 100000" > /sys/fs/cgroup/gunicorn.slice/gunicorn.service/env1/cpu.max'
sudo mkdir -p /sys/fs/cgroup/meucontainer
echo "20000 100000" | sudo tee /sys/fs/cgroup/meucontainer/cpu.max
echo "100M" | sudo tee /sys/fs/cgroup/meucontainer/memory.max
sudo unshare --pid --fork --mount-proc bash
mount | grep cgroup
sudo mkdir -p /sys/fs/cgroup/meucontainer
sudo apt update
sudo apt install apache2 libapache2-mod-wsgi-py3 -y
sudo a2enmod wsgi
sudo systemctl restart apache2
sudo nano /opt/app/app.wsgi
sudo nano /etc/apache2/sites-available/projeto.conf
sudo a2ensite projeto.conf
sudo systemctl reload apache2
sudo systemctl status apache2
sudo nano /opt/app/container.sh
sudo chmod +x /opt/app/container.sh
sudo ./container.sh ambiente1 "60000 100000" 256M "sleep 60"
cd /opt
cd /app
cd app
sudo ./container.sh ambiente1 "60000 100000" 256M "sleep 60"
cat /sys/fs/cgroup/ambiente1/cpu.max
cat /sys/fs/cgroup/ambiente1/memory.max
ps -ef | grep sleep
sudo unshare -pfm --mount-proc bash
ls
cd ..
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo visudo
sudo cat /etc/sudoers | tail -n 5
sudo apt update
sudo apt install apache2 libapache2-mod-wsgi-py3 -y
sudo nano /etc/apache2/sites-available/flaskapp.conf
sudo nano /opt/app/flaskapp.wsgi
sudo a2enmod wsgi
sudo a2ensite flaskapp
sudo systemctl restart apache2
sudo systemctl reload apache2
sudo systemctl status apache2
sudo nano /opt/app/templates/output.html
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
cd /opt/app
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl reload apache2
cd ..
sudo systemctl status apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
cd /opt/app
sudo python3 app.py
sudo tail -n 20 /var/log/apache2/error.log
sudo visudo
sudo chmod +x /opt/app/container.sh
sudo chown www-data:www-data /opt/app/container.sh
cd ..
sudo systemctl restart apache2
sudo systemctl restart gunicorn
cd /opt/app
sudo rm -rf __pycache__ *.pyc
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo python3 appy.py
sudo python3 app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl restart apache2
sudo nano /opt/app/templates/index.html
ls
cd templates
ls
sudo nano output.html
cd ..
sudo nano /opt/app/static/style.css
sudo systemctl restart apache2
sudo nano /opt/app/container.sh
sudo chmod +x /opt/app/container.sh
sudo systemctl restart apache2
sudo nano /opt/app/container.sh
cd ..
sudo chmod +x /opt/app/container.sh
sudo systemctl restart apache2
sudo systemctl status apache2
sudo cat /opt/app/logs/monitor.log
sudo mkdir -p /opt/app/logs
sudo chown -R www-data:www-data /opt/app/logs
sudo chmod -R 775 /opt/app/logs
sudo -u www-data bash -c "echo teste > /opt/app/logs/teste.log"
cat /opt/app/logs/teste.log
cat /opt/app/logs/monitor.log
sudo nano /opt/app/container.sh
sudo chmod +x /opt/app/container.sh
sudo systemctl restart apache2
sudo ls -l /opt/app/logs/
sudo cat /opt/app/log/testelog.log
sudo nano /opt/app/app.py
sudo chmod -R 777 /sys/fs/cgroup
sudo chmod +x /opt/app/container.sh
sudo systemctl restart apache2
sudo tail -n 30 /var/log/apache2/error.log
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/output.html
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/output.html
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/clean_ambiente.sh
sudo chmod +x /opt/app/clean_ambiente.sh
sudo bash /opt/app/clean_ambiente.sh backend
grep -R "SQLAlchemy" /opt/app/app.py
sudo nano /opt/app/app.py
sudo nano /opt/app/container.sh
sudo nano /opt/app/clean_ambiente.sh
sudo chmod +x /opt/app/container.sh
sudo chmod +x /opt/app/clean_ambiente.sh
sudo mysql -u root -p
sudo systemctl restart apache2
sudo mysql -u root -p
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo apt install python3-pip -y
sudo pip3 install flask flask_sqlalchemy pymysql 
sudo systemctl restart apache2
sudo tail -n 30 /var/log/apache2/error.log
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo mysql -u root
mysql -u root
mysql -u root -p
sudo systemctl restart apache2
mysql -u root -p
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
mysql -u root -p
sudo nano /opt/app/static/style.css
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/templates/output.html
sudo nano /opt/app/static/style.css
sudo systemctl restart apache2
exit
sudo cat /opt/app/logs/teste1.log
ps aux | grep teste.sh
cat /sys/fs/cgroup/teste1/cpu.max
cat /sys/fs/cgroup/teste1/memory.max
exit
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/static/style.css
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo rm -rf /opt/app/logs/*
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/static/style.css
ls /sys/fs
cd /sys/fs/cgroup
ls
cd ..
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/output.html
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
mysql -u root -p
sudo systemctl restart apache2
sudo nano /opt/app/static/style.css
sudo systemctl restart apache2
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo tail -n 30 /var/log/apache2/error.log
mysql -u root -p
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo tail -n 30 /var/log/apache2/error.log
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo update-locale LANG=C.UTF-8 LC_ALL=C.UTF-8
sudo systemctl restart apache2
echo $LANG
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /etc/apache2/sites-available/000-default.conf
sudo nano /opt/app/app.wsgi
sudo chmod 644 /opt/app/app.wsgi
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
python3
sudo nano /etc/apache2/mods-available/wsgi.conf
sudo systemctl restart apache2
sudo nano /etc/apache2/mods-available/wsgi.conf
sudo systemctl restart apache2
sudo journalctl -xeu apache2.service | tail -n 20
sudo nano /etc/apache2/mods-available/wsgi.conf
sudo systemctl restart apache2
sudo apachectl configtest
sudo nano /etc/apache2/mods-available/wsgi.conf
sudo systemctl restart apache2
sudo apachectl configtest
sudo nano /etc/apache2/mods-available/wsgi.conf
sudo apachectl configtest
sudo nano /etc/apache2/mods-available/wsgi.conf
sudo apachectl configtest
sudo nano /etc/apache2/mods-available/wsgi.conf
sudo apachectl configtest
sudo systemctl restart apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /var/www/html/flaskapp.wsgi
sudo nano /etc/apache2/sites-enabled/flaskapp.conf
sudo nano /opt/app/flaskapp.wsgi
sudo chown -R www-data:www-data /opt/app
sudo chmod -R 755 /opt/app
sudo apachectl configtest
sudo systemctl restart apache2
cgcreate -g memory,cpu:/ambiente1
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo mkdir -p /opt/app/scripts/criar_ambiente.sh
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo mkdir -p /opt/app/scripts
sudo chmod -R 777 /opt/app
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo rm -rf /opt/app/scripts/criar_ambiente.sh
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo bash /opt/app/scripts/criar_ambiente.sh teste1 50 128 teste.sh
cat /opt/app/logs/teste1.log
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo mkdir -p opt/app/programas
sudo nano /opt/app/programas/teste.sh
sudo chmod +x /opt/app/programas/teste.sh
sudo bash /opt/app/scripts/criar_ambiente.sh teste1 30 64 teste.sh
cat /opt/app/logs/teste1.log
sudo nano /opt/app/app.py
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/programas/teste.sh
sudo mkdir -p /opt/app/logs
sudo chmod -R 777 /opt/app
sudo python3 /opt/app/app.py
sudo nano /opt/app/app.py
sudo python3 /opt/app/app.py
sudo lsof -i :80
sudo nano /opt/app/app.wsgi
sudo nano /etc/apache2/sites-enabled/flaskapp.conf
sudo a2enmod wsgi
sudo systtemctl restart apache2
sudo systemctl restart apache2
sudo systemctl status apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo mkdir -p /opt/app/scripts /opt/app/logs /opt/app/programas
sudo chmod -R 777 /opt/app
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo bash /opt/app/scripts/criar_ambiente.sh ambiente1 50 128 teste.sh /opt/app/logs/ambiente1.log
cat /opt/app/logs/ambiente1.log
sudo nano /opt/app/app.py
sudo python3
cd /opt
cd /app
cd app
ls
sudo python3
sudo mysql -u root -p
cd ..
sudo nano /opt/app/templates/index.html
sudo nano /opt/app/app.py
sudo nano /opt/app/script/criar_ambiente.sh
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo mkdir -p /opt/app/{logs,scripts,programas}
sudo chmod -R 777 /opt/app
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
cd /opt/app
sudo python3 app.py
exit
sudo ls /sys/fs/cgroup/
sudo bash /opt/app/scripts/criar_ambiente.sh testeX 50 128 teste.sh /opt/app/logs/testeX.log
mount | grep cgroup
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo nano /opt/app/app.py
cd /opt/app
sudo systemctl restart apache2
sudo python3 app.py
cd ..
exit
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
cd /opt/app
sudo python3 app.py
sudo nano /opt/app/app.py
cd ..
sudo nano /opt/app/templates/erro.html
sudo nano /opt/app/templates/index.html
sudo systemctl status apache2
sudo systemctl restart apache2
cd /opt/app
sudo python3 app.py
sudo nano /opt/app/a
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo python3 app.py
cd ..
ls -l /opt/app/scripts/
sudo bash /opt/app/scripts/criar_ambiente.sh teste1 50 128 teste.sh /opt/app/logs/teste1.log
sudo systemctl restart apache2
sudo tail -n 20 /opt/app/flaskapp_error.log
cd /opt/app
sudo python3 app.py
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
cd ..
sudo chmod -R 777 /opt/app
cd /opt/app
sudo python3 app.py
sudo systemctl restart apache2
sudo python3 app.py
cd ..
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo bash /opt/app/scripts/criar_ambiente.sh testeCPU 70 256 teste.sh /opt/app/logs/testeCPU.log
sudo ls /sys/fs/cgroup/
sudo cat /opt/app/logs/testeCPU.log
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
cd /opt/app
sudo python3 app.py
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
cat app.py
sudo systemctl restart apache2
sudo python3 app.py
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo python3 app.py
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo python3 app.py
sudo ls /sys/fs/cgroup/
sudo cat /sys/fs/cgroup/testeCPU/cpu.max
sudo cat /sys/fs/cgroup/testeCPU/memory.max
sudo rm -rf /sys/fs/cgroup/teste1
cd ..
sudo rmdir /sys/fs/cgroup/teste1
sudo rmdir /sys/fs/cgroup/testeCPU
sudo rmdir /sys/fs/cgroup/testeX
sudo ls /sys/fs/cgroup/
cd /opt/app
sudo python3 app.py
sudo tail -n 30 /var/log/apache2/error.log
sudo systemctl stop apache2
sudo python3 app.py
sudo systemctl start apache2
sudo python3 app.py
sudo systemctl stop apache2
sudo python3 app.py
sudo lsof -i -P -n | grep python
sudo netstat -tulnp |  grep python
sudo python3 app.py
sudo systemctl start apache2
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo python3 app.py
sudo nano /opt/app/app.py
sudnano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl stop apache2
sudo python3 app.py
cd ..
cd..
cd ..
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
ls /opt/app/
sudo nano /opt/app/app.py
sudo nano /opt/app/templates/index.html
sudo chown -R www-data:www-data data logs
sudo chmod -R 775 data logs
sudo systemctl restart apache2
echo 'www-data ALL=(root) NOPASSWD: /opt/app/scripts/criar_ambiente.sh, /usr/bin/pkill, /bin/rm' | sudo EDITOR='tee -a' visudo -f /etc/sudoers.d/flaskapp
sudo visudo -c
sudo chmod 440 /etc/sudoers.d/flaskapp
sudo visudo -c
sudo chmod 440 /etc/sudoers.d/vagrant
sudo visudo -c
sudo mkdir -p /opt/app/data /op/app/logs /opt/app/scripts
sudo chown -R www-data:www-data /opt/app
sudo chmod -R 775 /opt/app
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo -u www-data sudo /opt/app/scripts/criar_ambiente.sh testeA 50 128 teste.sh /opt/app/logs/testeA.log
ls -l /opt/app/logs
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo tail -n 40 /var/log/apache2/error.log
sudo nano /opt/app/app.py
sudo mkdir -p /opt/app/logs
sudo chmod -R 777 /opt/app
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo python3 /opt/app/app.py
sudo chmod 777 /opt/app/ambientes.db
sudo chmod -R 777 /opt/app
sudo python3 /opt/app/app.py
sudo nano /opt/app/app.py
sudo chmod 777 /opt/app/labcloud.db
sudo chmod -R 777 /opt/app
sudo systemctl restart apache2
sudo python3 /opt/app/app.py
exit
cd /opt/app
ls
pwd
ls
cd ..
sudo chmod +x /opt/app/scripts/*.sh
sudo chmod -R 777 /opt/app
sudo chown -R www-data:www-data /opt/app
sudo visudo -f /etc/sudoers.d/flaskapp
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo ls -l /sys/fs/cgroup | grep gonzaloroque
ls sys/fs/cgroup/
sudo tail -n 20 /opt/app/logs/gonzaloroque.log
sudo find /sys/fs/cgroup -maxdepth 3 -type d -name "gonzaloroque"
sudo cat /sys/fs/cgroup/cpu/gonzaloroque/cpu.max
mount | grep cgroup
sudo ls -l /sys/fs/cgroup | grep gonzaloroque
sudo -u www-data bash -c "sudo /opt/app/scripts/criar_ambiente.sh testeweb 10 64 'echo via_web' /opt/app/logs/testeweb.log"
sudo visudo -f /etc/sudoers.d/flaskapp
sudo chmod 440 /etc/sudoers.d/flaskapp
sudo systemctl restart apache2
sudo tail -n 10 /opt/app/logs/gonzalozulu.log
sudo find /sys/fs/cgroup -maxdepth 2 -type d -name "gonzalozulu"
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo chown root:root /opt/app/scripts/criar_ambiente.sh
sudo chmod 755 /opt/app/scripts/criar_ambiente.sh
sudo bash /opt/app/scripts/criar_ambiente.sh testeok 15 64 "sleep 60" /opt/app/logs/testeok.log
sudo find /sys/fs/cgroup -maxdepth 1 -type d -name "testeok"
sudo cat /sys/fs/cgroup/testeok/cpu.max
sudo cat /sys/fs/cgroup/testeok/memory.max
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo systemctl restart apache2
sudo find /sys/fs/cgroup -maxdepth 1 -type d -name "testelivre"
sudo cat /sys/fs/cgroup/testelivre/cpu.max
sudo visudo -f /etc/sudoers.d/flaskapp
sudo chmod 440 /etc/sudoers.d/flaskapp
sudo visudo -c
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo chown root:root /opt/app/scripts/criar_ambiente.sh
sudo systemctl restart apache2
sudo find /sys/fs/cgroup -maxdepth 1 -type d -name "luisatest"
sudo tail -n 10 /opt/app/logs/luisatest.log
ps aux | grep apache2
sudo nano /opt/app/app.py
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo systemctl restart apache2
exit
cd ..
exit
pwd
sudo nano /opt/app/app.py
cd ..
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo systemctl restart apache2
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo systemctl restart apache2
cd ..
ls /sys/fs/cgroup/
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo nano /opt/app/scripts/parar_ambiente.sh
sudo chmod +x /opt/app/scripts/*.sh
sudo chown -R www-data:www-data /opt/app/logs
sudo systemctl restart apache2
cd /opt/app
sudo rm -f labcloud.db
sudo python3
ls -l labcloud.db
ls
cd ..
sudo find /opt/app -name "labcloud.db"
sudo rm -f /opt/app/instance/labcloud.db
cd /opt/app
sudo python3
ls -l /opt/app/labcloud.db
sudo find /opt/app -name "labcloud.db"
sudo python3
sudo python3 - <<'EOF'
from app import app,db
with app.app_context():
db.create_all()
print("Banco criado com sucesso")
EOF

sudo python3 - <<'EOF'
from app import app, db 
with app.app_context():
exit()
exit()
exit
EOF

sudo python3 - <<'EOF'
from app import app, db
with app.app_context():
db.create_all()
print("Deu certo")
EOF

sudo python3 - <<'EOF'
from app import app, db
with app.app_context():
    db.create_all()
    print("Deu certo")
EOF

ls -l /opt/app/labcloud.db
sudo systemctl restart apache2
sudo sqlite3 labcloud.db
exit
sudo systemctl restart apache2
sudo chmod 666 /opt/app/labcloud.db
sudo chown www-data:www-data /opt/app/labcloud.db
sudo chown -R www-data:www-data /opt/app/
sudo chmod -R 755 /opt/app
sudo systemctl restart apache2
cd ..
ls /sys/fs/cgroup
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo systemctl restart apache2
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo bash /opt/app/scripts/criar_ambiente.sh testmanual 20 128 5 "echo 'teste ok'" /opt/app/logs/testmanual.log
sudo find /sys/fs/cgroup -maxdepth 1 -type d -name "*testmanual*"
sudo cat /sys/fs/cgroup/testmanual/cpu.max
sudo cat /sys/fs/cgroup/testmanual/memory.max
sudo cat /sys/fs/cgroup/testmanual/io.max
sudo tail -n 10 /opt/app/logs/testmanual.log
cd /sys/fs/cgroup
ls
cd ..
cd /opt/app/scripts
./criar_ambiente.sh
sudo ./criar_ambiente.sh
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
./criar_ambiente.sh
sudo ./criar_ambiente.sh 
cd ..
sudo bash /opt/app/scripts/criar_ambiente.sh josii 20 128 5 "echo 'teste ok'" /opt/app/logs/josii.log
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo chmod +x /opt/app/scripts/criar_ambiente.sh
cd /opt/app/scripts
./criar_ambiente.sh
./criar_ambiente.sh peter 12 128 10 teste teste.log
sudo ./criar_ambiente.sh peter 12 128 10 teste teste.log
ls
cat teste.log
cd ..
sudo visudo
cd /opt/app/scripts
ls
rmdir teste.log
sudo rmdir teste.log
rm -f teste.log
sudo rm -f teste.log
ls
sudo visudo
ps aux | grep apache2
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo visudo
cd ..
sudo systemctl restart apache2
ls /sys/fs/cgroup
cat peter
exit
sudo find /sys/fs/cgroup/ -maxdepth 1 -type d -name "kauai"
sudo find /sys/fs/cgroup/ -maxdepth 1 -type d -name "teste.sh"
ls /sys/fs/cgroup/sys
ls /sys/fs/cgroup
cd /opt/app/scripts
ls
./criar_ambiente.sh 
sudo ./criar_ambiente.sh 
exit
cd ..
sudo nano /opt/app/scripts/criar_ambiente.sh
cat /opt/app/logs/ambiente_teste2.log
sudo bash /opt/app/scripts/criar_ambiente.sh ambiente_teste2 25 256 8 'echo "Ambiente teste 2 rodando com sucesso!"' /opt/app/logs/ambiente_test2.log
cat /opt/app/logs/ambiente_teste2.log
ls /sys/fs/cgroup/
sudo bash /opt/app/scripts/criar_ambiente.sh ambiente_teste2 25 256 8 'echo "Ambiente teste 2 rodando com sucesso!"' /opt/app/logs/ambiente_teste2.log
cat /opt/app/logs/ambiente_teste2.log
sudo nano /opt/app/app.py
sudo systemctl restart apache2
ls /sys/fs/cgroup
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo nano /opt/app/templates/output.html
sudo systemctl restart apache2
sudo visudo
sudo visudo -c
ps aux | grep apache2
sudo -u www-data whoami
sudo -u www-data sudo /opt/app/scripts/criar_ambiente.sh testweb 10 128 5 "echo 'ok webdata'" /opt/app/logs/testweb.log
sudo systemctl restart apache2
ls /sys/fs/cgroup
ls /opt/app/logs
cat /opt/app/logs/fronttest.log
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo chown vagrant:vagrant /opt/app/app.py
sudo chmod 664 /opt/app/app.py
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo tail -n 30 /var/log/apache2/error.log
sudo nano /opt/app/app.py
sudo systemctl restart apache2
sudo visudo
sudo systemctl restart apache2
sudo systemctl edit apache2
sudo systemctl show  apache2
sudo systemctl show  apache2 -p Delegate
sudo systemctl show  apache2
sudo systemctl edit apache2
sudo systemctl show  apache2 -p Delegate
sudo systemctl restart apache2
ls /sys/fs/cgroup
sudo mkdir -p /opt/app/uploads
sudo nano /opt/app/uploads/teste.py
sudo chmod +x /opt/app/uploads/teste.py
sudo bash /opt/app/scripts/criar_ambiente.sh amb_teste_prog 15 128 5 "python3 /opt/app/uploads/teste.py" /opt/app/logs/amb_teste_prog.log
cat /opt/app/logs/amb_teste_prog.log
sudo nano /opt/app/uploads/teste.py
sudo bash /opt/app/scripts/criar_ambiente.sh amb_teste_prog 15 128 5 "python3 /opt/app/uploads/teste.py" /opt/app/logs/amb_teste_prog.log
cat /opt/app/logs/amb_teste_prog.log
sudo nano /opt/app/uploads/teste.py
sudo nano /opt/app/uploads/teste2.py
sudo chmod +x /opt/app/uploads/teste2.py
sudo bash /opt/app/scripts/criar_ambiente.sh amb_teste_prog1 15 128 5 "python3 /opt/app/uploads/teste.py" /opt/app/logs/amb_teste_prog1.log
cat /opt/app/logs/amb_teste_prog1.log
sudo chmod -R 755 /opt/app/uploads
sudo chmod -R 755 /opt/app/scripts
sudo chmod -R 777 /opt/app/logs
sudo systemctl restart apache2
ls /sys/fs/cgroup
sudo nano /opt/app/templates/index.html
sudo systemctl restart apache2
sudo chown -R www-data:vagrant /opt/app/uploads
sudo chmod -R 775 /opt/app/uploads
sudo chmod -R 777 /opt/app/uploads
sudo chown -R www-data:vagrant /opt/app/logs
sudo chmod -R 775 /opt/app/logs
ls -ld /opt/app/uploads
sudo systemctl restart apache2
ls /sys/fs/cgroup
exit
sudo bash /opt/app/scripts/criar_ambiente.sh ambiente_teste2 25 256 8 'echo "Ambiente teste 2 rodando com sucesso!"' /opt/app/logs/ambiente_test2.log
exit
ls
cd uploads
ls
cd ..
sudo nano /opt/app/scripts/parar_ambiente.sh
sudo nano /opt/app/scripts/remover_ambiente.sh
sudo chmod +x /opt/app/scripts/parar_ambiente.sh
sudo chmod +x /opt/app/scripts/remover_ambiente.sh
ls /sys/fs/cgroup/
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo bash /opt/app/scripts/parar_ambiente.sh kauaieduha
sudo bash /opt/app/scripts/remover_ambiente.sh kauaieduha
ls /sys/fs/cgroup/
sudo systemctl restart apache2
sudo chmod -R 777 /opt/app/logs
sudo chmod -R 755 /opt/app/scripts
sudo chmod -R 777 /opt/app/uploads
sudo chown -R www-data:www-data /opt/app
sudo chown -R vagrant:vagrant /opt/app
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo chmod -R 777 /opt/app/
sudo chmod -R 777 /opt/app/uploads
sudo chmod -R 777 /opt/app/logs
sudo chmod -R 755 /opt/app/scripts
sudo chown -R vagrant:vagrant /opt/app
sudo chown -R www-data:www-data /opt/app
sudo chmod +x /opt/app/scripts/*.sh
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo nano /opt/app/scripts/parar_ambiente.sh
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo nano /opt/app/scripts/init_cgroup_global.sh
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo systemctl restart apache2
ls /sys/fs/cgroup/
ls /sys/fs/cgroup/labcloud
sudo bash /opt/app/scripts/init_cgroup_global.sh
sudo systemctl restart apache2
ls /sys/fs/cgroup/labcloud
sudo systemctl restart apache2
sudo nano /opt/app/scripts/parar_ambiente.sh
sudo nano /opt/app/scripts/remover_ambiente.sh
sudo chmod +x /opt/app/scripts/parar_ambiente.sh
sudo chmod +x /opt/app/scripts/remover_ambiente.sh
sudo chown -R vagrant:vagrant /opt/app/logs
sudo chmod -R 777 /opt/app/logs
ls /sys/fs/cgroup/labcloud
sudo bash /opt/app/scripts/parar_ambiente.sh caca
sudo bash /opt/app/scripts/remover_ambiente.sh caca
ls /sys/fs/cgroup/labcloud
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo bash /opt/app/scripts/criar_ambiente.sh capiva 10 128 10 "python3 /opt/app/uploads/testando.py" /opt/app/logs/capiva.log
sudo bash /opt/app/scripts/criar_ambiente.sh gremio 10 128 10 "python3 /opt/app/uploads/testando.py" /opt/app/logs/capiva.log
sudo chmod -R 755 /sys/fs/cgroup/labcloud
sudo chown -R root:root /sys/fs/cgroup/labcloud
sudo bash /opt/app/scripts/criar_ambiente.sh bressan 10 128 10 "python3 /opt/app/uploads/testando.py" /opt/app/logs/capiva.log
ls -ls /sys/fs/cgroup/labcloud
ls -ls /sys/fs/cgroup/labcloud/*
echo "+cpu +memory +io +cpuset +pids" > /sys/fs/cgroup/cgroup.subtree_control
sudo nano /opt/app/scripts/criar_ambiente.sh
sudo nano /opt/app/scripts/parar_ambiente.sh
sudo nano /opt/app/scripts/remover_ambiente.sh
sudo systemctl restart apache2
ls /sys/fs/cgroup/
ls /opt/app/script/
ls /opt/app/scripts/
ls /sys/fs/cgroup/
sudo systemctl restart apache2
sudo nano /opt/app/scripts/init_cgroup_global.sh 
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo systemctl restart apache2
ls /sys/fs/cgroup/
sudo systemctl restart apache2
sudo nano /opt/app/scripts/init_cgroup_global.sh 
ls /sys/fs/cgroup/
cd /opt/app
ls
sudo sqlite3 labcloud.db
cd ..
ls /sys/fs/cgroup/
cd /opt/app
git init
git add .
git commit -m "Primeiro commit do projeto LabCloud"
https://github.com/Gonzaloroque200407/vagrant
https://github.com/Gonzaloroque200407/vagrant.git
git remote add origin https://github.com/Gonzaloroque200407/vagrant
git config --global --add safe.directory /opt/app
git remote -v
git add .
git commit -m "Commit"
git push -u origin main
git branch -M main
git add .
git commit -m "PrimeiroC"
git push -u origin main
git remove origin
git remote remove origin
git remote add origin https://github.com/Gonzaloroque200407/vagrant.git
git branch -M main
git add .
git commit -m "Primeiro commit do projeto LabCloud"
git push -u origin main
exit
