FROM agent0ai/agent-zero:latest

# Upgrade pip in the venv and clear cache to avoid layer issues
RUN /opt/venv-a0/bin/pip install --upgrade pip setuptools wheel --no-cache-dir

# Force downgrade SciPy to last good series (1.14.x) + pin NumPy compatibly
# --force-reinstall ensures it overwrites even if marked as satisfied
RUN /opt/venv-a0/bin/pip install "scipy<1.15" "numpy<2.0" --force-reinstall --no-cache-dir

# Optional: If still issues, you can add this to verify versions at build time
RUN /opt/venv-a0/bin/python -c "import scipy; print('SciPy:', scipy.__version__); import numpy; print('NumPy:', numpy.__version__)"
