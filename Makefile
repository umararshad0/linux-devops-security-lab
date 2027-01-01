.PHONY: test
test:
	@for t in tests/*/*.sh; do bash "$$t" || exit 1; done
