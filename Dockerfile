FROM python:3.15-alpine@sha256:0f9552bb28711333da16915ec146f5e6bb44a7fdac9ced15dc17c2e0206346dd

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH=/app

COPY src/netbird_gitops /app/netbird_gitops

USER 65532:65532
ENTRYPOINT ["python", "-m", "netbird_gitops"]
