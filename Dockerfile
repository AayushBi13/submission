FROM puppet/puppetserver:latest

USER root

# Copy base server configuration into the image.
COPY puppet.conf /etc/puppetlabs/puppet/puppet.conf
COPY autosign.conf /etc/puppetlabs/puppet/autosign.conf

# Ensure production manifest exists in the expected path.
RUN mkdir -p /etc/puppetlabs/code/environments/production/manifests

USER puppet
