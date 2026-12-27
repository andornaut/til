.DEFAULT_GOAL := check

RUBY_IMAGE := ruby:$(shell cat .ruby-version)
MARKDOWN_IMAGE := node:26.15.1
SHELLCHECK_IMAGE := koalaman/shellcheck:v0.12.0

export RUBY_IMAGE MARKDOWN_IMAGE SHELLCHECK_IMAGE
export CHECK_TIMEOUT_SECONDS CHECK_MEMORY CHECK_SCRATCH_SIZE CHECK_WORK_SIZE CHECK_TMP_SIZE

.PHONY: check lint

check lint:
	@./tests/container/check-stock $@
