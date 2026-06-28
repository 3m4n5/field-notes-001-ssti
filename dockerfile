FROM python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
	PYTHONUNBUFFERED=1

WORKDIR /usr/local/app

# Update OS packages to pull in security fixes, install minimal CA certs, then clean up
RUN apt-get update \
	&& apt-get upgrade -y \
	&& apt-get install -y --no-install-recommends ca-certificates \
	&& rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

# ensure latest pip, then install python deps
RUN python -m pip install --upgrade pip \
	&& pip install --no-cache-dir -r requirements.txt

COPY ssti-app ./ssti-app
CMD ["python", "-m", "ssti-app.main"]


