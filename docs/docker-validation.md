# Docker validation — Phase 3

This document records the manual validation required for the containerization phase.

## Build

```powershell
docker build -t <dockerhub-username>/simple-service:phase-3 .
```

## Run

```powershell
docker run --rm -p 10000:10000 <dockerhub-username>/simple-service:phase-3
```

## Verify

Open the Swagger documentation:

- http://localhost:10000/docs

Check the API endpoint:

- http://localhost:10000/dice/roll

The expected response is an integer between 1 and 6.

## Current status

The Dockerfile has been updated to:
- Use a recent uv image rather than the legacy 0.5.9 binary.
- Install production dependencies only.
- Run Uvicorn without synchronizing or modifying the environment at container startup.

The build and runtime checks must still be executed with Docker before Phase 3 can be marked complete.
