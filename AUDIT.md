# 📋 ASCII Art Web Dockerize - Audit Checklist

---

# 🟥 Functional

- Has the requirement for allowed packages been respected?
- Does the Go application use only standard Go packages?
- Does the project include a Dockerfile?
- Can the Docker image be built successfully from the project Dockerfile?
- Does the Docker image appear when running `docker images`?
- Can a Docker container be created and started from the built image?
- Does the container expose and publish the web server port correctly?
- Can the website be accessed from the browser at `http://localhost:8080`?
- Does the Dockerfile include metadata using `LABEL`?
- Does the container filesystem contain the expected runtime files and directories?
- Does the runtime container include the compiled binary?
- Does the runtime container include the `banners/`, `templates/`, and `static/` directories?
- Does the project handle unused Docker objects and stopped containers properly?
- Does the project satisfy all mandatory Dockerize requirements?
- If not, explain why the project should fail (Empty Work, Incomplete Work, Invalid Compilation, Crashing, Cheating, Leaks, etc.).

---

# 🟧 Docker Build

- Can the image be built using the following command?

```bash
docker build -t ascii-art-web-dockerize .