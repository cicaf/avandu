FROM odoo:18.0

# Install extra dependencies if needed
# RUN pip3 install --upgrade pip && pip3 install <your-dependencies>

# Copy custom addons (if any)
# COPY ./addons /mnt/extra-addons

# Expose Odoo port
EXPOSE 8069
