# Minimal makefile for Sphinx documentation
#
# To build the public documentation, run: $ make html
# To build the internal documentation, run: $ make html-internal

# Automatically build the public documentation, run: $ make html-live
# Automatically build the internal documentation, run: $ make html-internal-live

# You can set these variables from the command line.
SPHINXOPTS    =
SPHINXBUILD   = sphinx-build
SPHINXAUTOBUILD = sphinx-autobuild
SPHINXPROJ    = copo-docs
SOURCEDIR     = .
BUILDDIR      = _build
INTERNALBUILDDIR = _build-internal
PORT          = 8002

# Log directory
LOGDIR        = $(SOURCEDIR)/logs
DOC8LOG       = $(LOGDIR)/checks-doc8.log
LINKCHECKLOG  = $(LOGDIR)/checks-links.log
RSTCHECKLOG   = $(LOGDIR)/checks-rst.log
SPELLINGLOG   = $(LOGDIR)/checks-spelling.log

# Ignore directives, roles and paths
RSTCHECK_IGNORED_DIRECTIVES = toctree,glossary,collapse,figure,autoclass,currentmodule,seealso,grid,tab-set,youtube
RSTCHECK_IGNORED_ROLES = abbr,email,term,ref

# Python virtual environment and requirements
VENV         ?= venv
REQUIREMENTS ?= requirements.txt
PYTHON       ?= python3.13

# doc8 2.0.0 requires docutils <=0.21.2, which conflicts with the patched docutils
# used to build the docs, so it is installed in its own virtual environment
DOC8VERSION   = 2.0.0
DOC8VENV      = $(VENV)/doc8-$(DOC8VERSION)

# Run every target with the venv's programs (sphinx-build, sphinx-autobuild, rstcheck, python)
export PATH := $(abspath $(VENV))/bin:$(PATH)

# Stop another Python's packages (e.g. from PYTHONPATH in a shell profile) leaking into the venv
unexport PYTHONPATH PYTHONHOME

# Put it first so that "make" without argument is like "make help".
help: $(VENV)/bin/activate
	@$(SPHINXBUILD) -M help "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

.PHONY: help Makefile

# Keep the catch-all Sphinx target below from treating the requirements file as a target
$(REQUIREMENTS): ;

# Create the venv if it doesn't exist, and reinstall when the requirements file changes
$(VENV)/bin/activate: $(REQUIREMENTS)
	@if [ ! -x "$(VENV)/bin/python" ]; then \
		echo "Creating virtual environment in $(VENV)"; \
		$(PYTHON) -m venv $(VENV); \
	fi
	@if ! $(VENV)/bin/python -m pip --version >/dev/null 2>&1; then \
		echo "Installing pip in $(VENV)"; \
		$(VENV)/bin/python -m ensurepip --upgrade; \
	fi
	@echo "Installing requirements from $(REQUIREMENTS)"
	@$(VENV)/bin/python -m pip install --upgrade pip
	@$(VENV)/bin/python -m pip install -r $(REQUIREMENTS)
	@touch $(VENV)/bin/activate

# Create the separate venv for doc8
$(DOC8VENV)/bin/doc8: | $(VENV)/bin/activate
	@echo "Installing doc8 in $(DOC8VENV)"
	@$(VENV)/bin/python -m venv $(DOC8VENV)
	@$(DOC8VENV)/bin/python -m pip install doc8==$(DOC8VERSION)

# Command to make internal docs
html-internal: $(VENV)/bin/activate
	@echo "Building internal docs"
	@mkdir -p $(INTERNALBUILDDIR)
	@# Check if port is in use and kill the process if so
	@if lsof -i TCP:$(PORT) | grep LISTEN >/dev/null 2>&1; then \
		PID=$$(lsof -ti TCP:$(PORT)); \
		echo "Port $(PORT) is in use by PID $$PID. Killing it..."; \
		kill -9 $$PID; \
	fi
	@$(SPHINXBUILD) -M html "$(SOURCEDIR)" "$(INTERNALBUILDDIR)" $(SPHINXOPTS) $(O) -t internal

.PHONY: html-internal Makefile

# Automatically build (public) docs
# e.g. html-live: checks to run checks before live building
html-live: $(VENV)/bin/activate
	@echo "Automatically building docs"
	@mkdir -p $(BUILDDIR)
	@# Check if port is in use and kill the process if so
	@if lsof -i TCP:$(PORT) | grep LISTEN >/dev/null 2>&1; then \
		PID=$$(lsof -ti TCP:$(PORT)); \
		echo "Port $(PORT) is in use by PID $$PID. Killing it..."; \
		kill -9 $$PID; \
	fi
	@$(SPHINXAUTOBUILD) --port=$(PORT) --open-browser "$(SOURCEDIR)"/ "$(BUILDDIR)"
	@echo
	@echo "The HTML pages are in $(BUILDDIR)/html."

.PHONY: html-live Makefile

# Lint, spelling and link checks
# '-@' means continue on errors
checks: $(VENV)/bin/activate $(DOC8VENV)/bin/doc8
	@echo "Starting documentation checks..."
	@mkdir -p $(LOGDIR)
	@echo "Checking reStructuredText syntax with rstcheck..."
	-@rstcheck --ignore-directives=$(RSTCHECK_IGNORED_DIRECTIVES) \
	    --ignore-roles=$(RSTCHECK_IGNORED_ROLES) \
	    $(shell find $(SOURCEDIR) -name '*.rst') \
	    > $(RSTCHECKLOG) 2>&1 || true
	@echo "Results saved to $(RSTCHECKLOG)"
	@echo
	@echo "Checking .rst files with doc8..."
	-@find $(SOURCEDIR) -name '*.rst'    \
		! -path '$(SOURCEDIR)/$(BUILDDIR)*' \
		! -path '$(SOURCEDIR)/$(INTERNALBUILDDIR)*' \
		! -path '$(SOURCEDIR)/venv*' \
		-print0 | xargs -0 $(DOC8VENV)/bin/doc8 > $(DOC8LOG) 2>&1
	@echo "Results saved to $(DOC8LOG)"
	@echo
	@echo "Checking grammar and spelling with language_tool_python..."
	@python assets/files/scripts/check-grammar.py
	@echo "Results saved to $(SPELLINGLOG)"
	@echo
	@echo "Checking links with linkcheck..."
	-@sphinx-build -b linkcheck $(SOURCEDIR) $(BUILDDIR)/linkcheck > $(LINKCHECKLOG) 2>&1
	@echo "Results saved to $(LINKCHECKLOG)"
	@echo
	@echo "All checks complete."

.PHONY: checks Makefile

# Automatically build internal docs
html-internal-live: $(VENV)/bin/activate
	@echo "Automatically building internal docs"
	@mkdir -p $(INTERNALBUILDDIR)
	@# Check if port is in use and kill the process if so
	@if lsof -i TCP:$(PORT) | grep LISTEN >/dev/null 2>&1; then \
		PID=$$(lsof -ti TCP:$(PORT)); \
		echo "Port $(PORT) is in use by PID $$PID. Killing it..."; \
		kill -9 $$PID; \
	fi
	@$(SPHINXAUTOBUILD) --port=$(PORT) --open-browser "$(SOURCEDIR)"/ "$(INTERNALBUILDDIR)"
	@echo
	@echo "The internal HTML pages are in $(INTERNALBUILDDIR)/html."

.PHONY: html-internal-live Makefile

# Catch-all target: route all unknown targets to Sphinx using the new
# "make mode" option.  $(O) is meant as a shortcut for $(SPHINXOPTS).
%: Makefile $(VENV)/bin/activate
	@$(SPHINXBUILD) -M $@ "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)