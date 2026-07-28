EMACS ?= emacs
BATCH  = $(EMACS) --batch -L . -L palettes

.PHONY: build test compile clean

build: ## Generate example themes into ./themes/
	$(BATCH) -l examples/build.el

test: ## Run the ERT test suite
	$(EMACS) --batch -L . -l test/themegen-test.el \
		-f ert-run-tests-batch-and-exit

compile: ## Byte-compile the library (surfaces warnings)
	$(BATCH) --eval '(setq byte-compile-error-on-warn nil)' \
		-f batch-byte-compile themegen.el themegen-faces.el

clean: ## Remove generated themes and byte-compiled files
	rm -rf themes *.elc palettes/*.elc

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN{FS=":.*?## "}{printf "  %-10s %s\n",$$1,$$2}'
