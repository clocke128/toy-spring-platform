# Toy Spring Platform

This is a small public example of the kind of platform engineering I do at work.

The Spring application is intentionally simple. The interesting part is everything around it: creating the environment, building the application consistently, deploying it to Kubernetes, waiting for it to become healthy, and testing that it actually responds.

## What it does

```mermaid
flowchart TD
    A["Ansible"] --> B["Build Java container"]
    A --> C["Create kind cluster"]
    B --> C
    C --> D["Deploy Spring Boot"]
    D --> E["Run functional test"]
```

Running one command:

```bash
make demo
```

causes Ansible to:

1. Detect Docker or Podman.
2. Create a local Kubernetes cluster with kind.
3. Build the Spring Boot application using Java 17.
4. Load the resulting image into the cluster.
5. Deploy two application replicas and a Kubernetes Service.
6. Wait for Kubernetes readiness and liveness checks.
7. Launch a separate test pod that calls the application.
8. Fail the deployment if the expected response is not returned.

The application exposes:

```text
GET /hello
GET /actuator/health
```

A successful response looks like:

```json
{
  "message": "Hello from Spring Boot on Kubernetes",
  "timestamp": "2026-08-27T21:00:00Z"
}
```

## Why this exists

At work, I spend less time writing application features and more time building the systems that let applications run reliably and repeatably.

The rough data-science analogy would be the difference between creating a model or analysis and building the reproducible pipeline around it: defining the environment, packaging dependencies, orchestrating execution, validating outputs, and leaving enough evidence to diagnose failures later.

This repository is a deliberately tiny, non-proprietary version of that work.

## Run it locally

Prerequisites:

* Ansible
* kind
* kubectl
* Docker or Podman

Deploy and test everything:

```bash
make demo
```

Inspect the resulting Kubernetes objects:

```bash
make status
```

Remove the cluster:

```bash
make clean
```

## Automated proof

The GitHub Actions workflow repeats the full process on a clean temporary machine whenever the repository changes.

A green workflow run means the project successfully built the Java application, created a new Kubernetes cluster, deployed the application, passed its health checks, and received the expected response from the functional test.

## Where this can go next

Future iterations can add Helm packaging, persistent storage, a small database or data-processing service, failure injection, and automated diagnostic evidence collection.

