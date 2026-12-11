FROM quay.io/fedora/fedora-minimal:latest@sha256:eb8355090c51ebf77f3d76b9bdfc554942791bac4057dcbf656db8d8cd87e268

# Install nodejs and deps
RUN set -x \
  && microdnf -y install nodejs-npm mediainfo \
  # Create workdir
  && mkdir /flood

# Copy npm package spec
COPY package*.json /flood

# Set workdir
WORKDIR /flood

# Install npm packages
RUN node --version \
    && npm install \
    && npm ls \
    && npm cache clean --force

# Expose port 3000
EXPOSE 3000

# Flood
ENV FLOOD_OPTION_HOST="0.0.0.0"
ENTRYPOINT ["npx", "flood"]
