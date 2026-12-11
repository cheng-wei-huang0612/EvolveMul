.DEFAULT_GOAL := help
archive_bench_script := $(dir $(lastword $(MAKEFILE_LIST)))genReadme.sh

ifneq ($(filter bench,$(MAKECMDGOALS)),)
ifneq ($(firstword $(MAKECMDGOALS)),bench)
$(error Usage: make bench <hash>)
endif
ifneq ($(words $(MAKECMDGOALS)),2)
$(error Usage: make bench <hash>)
endif

override EVOLVEMUL_BENCH_HASH := $(word 2,$(MAKECMDGOALS))
export EVOLVEMUL_BENCH_HASH
export CORE

.DEFAULT:
	@:
endif

.PHONY: help bench
help:
	@printf '%s\n' 'Usage: make bench <hash> [CORE=pcore|ecore]'

bench:
	@"$(archive_bench_script)" --archive-bench "$$EVOLVEMUL_BENCH_HASH"
