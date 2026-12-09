# Define local binary directory
LOCALBIN = $(shell pwd)/.bin

# Define the linter binary path
GOLANGCI_LINT = $(LOCALBIN)/golangci-lint

.PHONY: all lint lint-fix clean setup-hooks

all: lint

# Run the linter
lint: $(GOLANGCI_LINT)
	@echo "==> Running golangci-lint..."
	$(GOLANGCI_LINT) run ./...

# Run the linter and automatically fix safe issues (like formatting)
lint-fix: $(GOLANGCI_LINT)
	@echo "==> Running golangci-lint and fixing issues..."
	$(GOLANGCI_LINT) run --fix ./...
	
GOLANGCI_LINT_VERSION ?= v1.64.8   # replace with the version from the command above

$(GOLANGCI_LINT):
	@echo "==> Installing golangci-lint $(GOLANGCI_LINT_VERSION) to $(LOCALBIN)..."
	@mkdir -p $(LOCALBIN)
	GOBIN=$(LOCALBIN) go install github.com/golangci/golangci-lint/cmd/golangci-lint@$(GOLANGCI_LINT_VERSION)

# This configures the developer's local Git to use the tracked hooks folder
setup-hooks:
	@echo "==> Configuring Git hooks..."
	git config core.hooksPath .githooks/hooks
	@chmod +x .githooks/hooks/commit-msg
	@chmod +x .githooks/hooks/pre-push
	@echo "✅ Git hooks are now active!"

# Clean up local binaries
clean:
	rm -rf $(LOCALBIN)