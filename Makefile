# Copyright 2026 Simon Emms <simon@simonemms.com>
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

SERVICE_URL ?= http://localhost:9080

build:
	cargo build
.PHONY: build

lint:
	cargo fmt --all --check
	cargo clippy --all-targets -- -D warnings
.PHONY: lint

test:
	cargo test
.PHONY: test

run:
	cargo run
.PHONY: run

register:
	restate --yes deployments register $(SERVICE_URL)
.PHONY: register

greet:
	curl -s localhost:8080/Greeter/greet --json '"$(or $(NAME),Restate)"'
.PHONY: greet
