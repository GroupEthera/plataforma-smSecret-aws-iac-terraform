.PHONY: init validate validate-all plan fmt fmt-check lint security clean help

.DEFAULT_GOAL := help

SHELL := /usr/bin/env bash
TF ?= terraform
TFLINT ?= tflint
TFSEC ?= tfsec
GITLEAKS ?= gitleaks
TF_DIR ?= .
TF_INIT_ARGS ?= -backend=false
TF_ROOTS := . examples/basic

## init: Initialize a Terraform root (override with TF_DIR=path)
init:
	@echo "Initializing $(TF_DIR)..."
	$(TF) -chdir=$(TF_DIR) init $(TF_INIT_ARGS)

## validate: Validate a Terraform root (override with TF_DIR=path)
validate: init
	@echo "Validating $(TF_DIR)..."
	$(TF) -chdir=$(TF_DIR) validate

## validate-all: Validate the module root and every example root
validate-all:
	@set -euo pipefail; \
	for dir in $(TF_ROOTS); do \
		echo "==> $$dir"; \
		$(TF) -chdir=$$dir init $(TF_INIT_ARGS) >/dev/null; \
		$(TF) -chdir=$$dir validate; \
	done

## fmt: Format Terraform code recursively
fmt:
	@echo "Formatting Terraform files..."
	$(TF) fmt -recursive

## fmt-check: Check Terraform formatting recursively
fmt-check:
	@echo "Checking Terraform formatting..."
	$(TF) fmt -check -recursive

## plan: Create a plan for a Terraform root (requires credentials and variables)
plan: init
	@echo "Planning $(TF_DIR)..."
	$(TF) -chdir=$(TF_DIR) plan -out=tfplan

## lint: Run tflint for the module root and every example root
lint:
	@set -euo pipefail; \
	$(TFLINT) --init; \
	for dir in $(TF_ROOTS); do \
		echo "==> $$dir"; \
		$(TFLINT) --chdir=$$dir; \
	done

## security: Run tfsec and gitleaks against the repository
security:
	$(TFSEC) .
	$(GITLEAKS) dir . --no-banner

## clean: Remove Terraform artifacts from all roots
clean:
	@echo "Cleaning Terraform artifacts..."
	@find . -type d -name .terraform -prune -exec rm -rf {} +
	@find . -type f \( -name '*.tfplan' -o -name '.terraform.lock.hcl' -o -name '*.tfstate' -o -name '*.tfstate.*' \) -delete

## help: Display this help message
help:
	@grep -E '^## ' Makefile | awk 'BEGIN {FS = "## "}; {print $$2}'
