# rust-restate-playground

A playground for [Restate](https://restate.dev), in Rust

<!-- toc -->

* [Getting started](#getting-started)
* [Contributing](#contributing)
  * [Open in a container](#open-in-a-container)
  * [Commit style](#commit-style)

<!-- Regenerate with "pre-commit run -a markdown-toc" -->

<!-- tocstop -->

## Getting started

The service is built with the [Restate Rust SDK](https://docs.rs/restate-sdk)
and listens on port `9080` (override with `PORT`).

1. Start the Restate server (the devcontainer starts it automatically when the
   folder opens):

   ```sh
   restate-server
   ```

1. Run the service:

   ```sh
   make run
   ```

1. Register it with Restate:

   ```sh
   make register
   ```

1. Call the `Greeter` service through the Restate ingress on port `8080`:

   ```sh
   make greet NAME=Ewan
   ```

The Restate UI is at <http://localhost:9070>.

Other useful targets: `make build`, `make lint` and `make test`.

## Contributing

### Open in a container

* [Open in a container](https://code.visualstudio.com/docs/devcontainers/containers)

### Commit style

All commits must be done in the [Conventional Commit](https://www.conventionalcommits.org)
format.

```git
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```
