FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    python3-pip \
    python3-setuptools \
    sshpass \
    && rm -rf /var/lib/apt/lists/*

# Install Ansible
RUN pip3 install --no-cache-dir ansible-core==2.19.3 ansible-lint

# Copy Ansible project
COPY . /ansible
WORKDIR /ansible

# Install Ansible collections
RUN ansible-galaxy collection install -r collections/requirements.yml

# Set up entrypoint
ENTRYPOINT ["ansible-playbook"]
