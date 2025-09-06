
# AvanduHub CMS

AvanduHub is a modular Odoo 18 CMS/Marketplace, ready for local development and cloud deployment.

---

## Features
- Odoo 18 + PostgreSQL
- Dockerized setup
- Persistent volumes for data
- Custom modules: marketplace, jobs, Mpesa, theme, base config
- Environment variable configuration

---

## Local Development (Docker Compose)

1. Copy `.env.template` to `.env` and edit values as needed:
   ```bash
   cp .env.template .env
   # Edit .env to set your passwords and ports
   ```

2. Build and start the stack:
   ```bash
   docker-compose up --build
   ```

3. Access Odoo at [http://localhost:8069](http://localhost:8069) (or your configured port).

4. Stop services:
   ```bash
   docker-compose down
   ```
   Remove all data (be careful!):
   ```bash
   docker-compose down -v
   ```

---

## Cloud Deployment (DigitalOcean, AWS, etc.)

1. Provision a Linux VM (Ubuntu 22.04+ recommended).
2. Install Docker and Docker Compose:
   ```bash
   sudo apt update && sudo apt install -y docker.io docker-compose
   ```
3. Clone your AvanduHub repo and set up `.env` as above.
4. (Optional) Set up persistent storage (block storage, volumes).
5. Run:
   ```bash
   docker-compose up -d --build
   ```
6. Ensure ports 80/443 (web) and 8069 (Odoo) are open in your firewall/security group.

---

## Domain & Reverse Proxy (Nginx)

1. Point your domain DNS to your server's public IP.
2. Install Nginx:
   ```bash
   sudo apt install nginx
   ```
3. Create a config in `/etc/nginx/sites-available/avandu`:
   ```nginx
   server {
       listen 80;
       server_name yourdomain.com;

       location / {
           proxy_pass http://127.0.0.1:8069;
           proxy_set_header Host $host;
           proxy_set_header X-Real-IP $remote_addr;
           proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
           proxy_set_header X-Forwarded-Proto $scheme;
       }
   }
   ```
4. Enable config and restart Nginx:
   ```bash
   sudo ln -s /etc/nginx/sites-available/avandu /etc/nginx/sites-enabled/
   sudo nginx -t && sudo systemctl reload nginx
   ```

---

## Security Best Practices

- **HTTPS:**
  - Use [Let’s Encrypt](https://certbot.eff.org/) for a free SSL certificate:
    ```bash
    sudo apt install certbot python3-certbot-nginx
    sudo certbot --nginx -d yourdomain.com
    ```
- **Strong Admin Password:**
  - Set a strong `ADMIN_PASSWORD` in your `.env` before first launch.
- **Firewall:**
  - Only expose necessary ports (80, 443, 8069 if needed).
- **Keep software updated:**
  - Regularly update Odoo, Docker images, and your OS.

---

## Developer Notes

- Custom modules are in `/addons` (see: `theme_avandu`, `avandu_base`, `avandu_marketplace`, `avandu_jobs`, `avandu_mpesa`).
- To add modules, place them in `/addons` and update `docker-compose.yml` if needed.
- Use Odoo's developer mode for debugging and module updates.
- For Mpesa integration, set sandbox credentials in `.env` and configure callbacks as per module docs.
- Pull requests and issues are welcome!

---

**Replace all placeholder passwords in `.env` before deploying to production!**
