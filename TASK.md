# 📋 Project Task Checklist - ASCII Art Web Dockerize

This document tracks the implementation progress, completed features, testing coverage, Dockerization work, and improvements made throughout the development of the **ASCII Art Web Dockerize** project.

---

# 🟥 1. Core Server & Routing

- [x] Create the web server using the Go standard library (`net/http`).
- [x] Register the **Home** endpoint (`GET /`).
- [x] Register the **ASCII Art** endpoint (`POST /ascii-art`).
- [x] Serve static assets through the `/static/` route.
- [x] Keep routing logic isolated inside the `server` package.
- [x] Build the application router using `http.NewServeMux()`.

---

# 🟧 2. HTTP Status Code Handling

- [x] Return **200 OK** for successful page rendering.
- [x] Return **400 Bad Request** for invalid user input.
- [x] Return **404 Not Found** for unknown routes.
- [x] Return **405 Method Not Allowed** for unsupported HTTP methods.
- [x] Return **500 Internal Server Error** when templates or banner files cannot be loaded.

---

# 🟨 3. Input Validation & Security

- [x] Reject empty submissions.
- [x] Reject non-printable and non-ASCII characters.
- [x] Accept printable ASCII characters (32–126).
- [x] Support multiline text input.
- [x] Validate banner selection before loading files.
- [x] Reject invalid banner names.

---

# 🟩 4. Banner File Processing

- [x] Load banner files from the `banners/` directory.
- [x] Read banner files line by line.
- [x] Remove Windows carriage returns (`\r`) for cross-platform compatibility.
- [x] Return file system errors when banner resources cannot be opened.

---

# 🟦 5. ASCII Art Rendering

- [x] Convert literal `\\n` sequences into real newlines.
- [x] Normalize Windows line endings (`\r\n`).
- [x] Split multiline input correctly.
- [x] Render printable ASCII characters using the selected banner.
- [x] Preserve empty lines between text blocks.
- [x] Remove the unwanted trailing newline from the final output.

---

# 🟪 6. User Interface

- [x] Build the web interface using HTML templates.
- [x] Display generated ASCII art inside a `<pre>` element.
- [x] Maintain submitted form values after validation errors.
- [x] Display validation messages directly on the page.
- [x] Provide a page reset button.
- [x] Display custom error pages for HTTP errors.

---

# 🟫 7. CSS & User Experience

- [x] Create a custom responsive layout.
- [x] Apply a consistent visual design across all pages.
- [x] Improve usability with hover and focus effects.
- [x] Provide immediate visual feedback during user interaction.
- [x] Ensure generated ASCII art remains readable on all backgrounds.
- [x] Support desktop and mobile devices using responsive media queries.
- [x] Maintain a consistent color palette and typography.
- [x] Keep the interface intuitive and easy to navigate.

---

# 🐳 8. Dockerization

- [x] Add a Dockerfile to containerize the Go web application.
- [x] Use a multi-stage Docker build.
- [x] Build the application inside the official Go image.
- [x] Compile a static Linux binary using `CGO_ENABLED=0` and `GOOS=linux`.
- [x] Use a lightweight Alpine image as the final runtime image.
- [x] Copy only the compiled binary and required runtime assets into the final image.
- [x] Copy the `banners/`, `templates/`, and `static/` directories into the runtime image.
- [x] Expose port `8080` for the web server.
- [x] Define the container startup command using `CMD`.
- [x] Add Docker image metadata using `LABEL`.

---

# 📦 9. Docker Image & Container Verification

- [x] Build the Docker image successfully with `docker build`.
- [x] Verify that the Docker image appears in `docker images`.
- [x] Run the application inside a Docker container.
- [x] Publish the container port using `-p 8080:8080`.
- [x] Verify that the website opens correctly at `http://localhost:8080`.
- [x] Inspect the container filesystem using an interactive shell.
- [x] Confirm that the runtime container contains the expected binary and asset directories.
- [x] Confirm that stopped containers can be inspected with `docker ps -a`.

---

# 🧹 10. Docker Cleanup & Build Context

- [x] Add a `.dockerignore` file.
- [x] Exclude unnecessary files from the Docker build context.
- [x] Avoid copying Git metadata into the Docker image.
- [x] Avoid copying documentation-only files into the runtime image.
- [x] Remove stopped containers using Docker cleanup commands.
- [x] Document Docker cleanup commands for unused objects.

---

# ⬜ 11. Testing

- [x] Test input validation.
- [x] Test banner file loading.
- [x] Test banner loading failure.
- [x] Test ASCII art generation.
- [x] Test successful handler responses.
- [x] Test handler error responses.
- [x] Verify HTTP status code handling.
- [x] Verify HTTP route registration.
- [x] Test static file serving.
- [x] Integration test for the application router.

---

# 🛠 12. Bug Fixes & Improvements

- [x] Fixed duplicate `WriteHeader()` calls.
- [x] Fixed unwanted trailing newline generation.
- [x] Added custom HTML error pages.
- [x] Preserved user input and banner selection after validation failures.
- [x] Added responsive CSS styling.
- [x] Added static asset routing.
- [x] Improved Windows compatibility by removing carriage returns from banner files.
- [x] Added automated tests covering the application's core packages.
- [x] Fixed Alpine runtime execution by building a static Linux binary.
- [x] Reduced final image size using a multi-stage Docker build.
- [x] Improved Docker build efficiency using `.dockerignore`.