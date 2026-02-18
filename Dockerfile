FROM agent0ai/agent-zero:latest

# Fix the scipy bug right after the base image
RUN /opt/venv-a0/bin/pip install "scipy<1.15" --force-reinstall --no-deps

# Optional: also pin numpy for extra safety
RUN /opt/venv-a0/bin/pip install "numpy<2.2"
