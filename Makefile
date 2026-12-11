MAINFILE = main
BUILDDIR = build
OUTPUT_OPTS = max_print_line=400

VIEWER = zathura
VIEWER_OPTS =
VIEWER_POST_OPTS = &>/dev/null &


ENGINE = pdflatex
ENGINE_OPTS = --output-directory=$(BUILDDIR) --shell-escape

# ANSI terminal colors (see 'man tput') and
# https://linuxtidbits.wordpress.com/2008/08/11/output-color-on-bash-scripts/
#
# Don't use color if there isn't a $TERM environment variable:
ifneq ($(strip $(TERM)),)
	BOLD=$(shell tput bold)
	RED=$(shell tput setaf 1)
	GREEN=$(shell tput setaf 2)
	BLUE=$(shell tput setaf 4)
	MAGENTA=$(shell tput setaf 5)
	WHITE=$(shell tput setaf 7)
	RESET=$(shell tput sgr0 )
endif

# Calling the engine only
pdf:	
	@echo "$(BOLD)Compiling$(RESET) ${MAINFILE}.tex at \"${BUILDDIR}\" folder using ${ENGINE} engine ...$(RESET)"
	@$(MAKE) -s check
	@$(OUTPUT_OPTS) $(ENGINE) $(ENGINE_OPTS) $(MAINFILE).tex

# Calls the engine once, compiles bibliography and runs engine twice
bib: 	
	clear
	@echo "$(BOLD)Compiling $(GREEN)${MAINFILE}.tex$(WHITE) at $(MAGENTA)$(BOLD)\"${BUILDDIR}\"$(WHITE) folder using $(BLUE)${ENGINE} $(WHITE) engine ...$(RESET)"
	@echo "Compiling first run..."
	@$(MAKE) -s pdf > /dev/null
	@echo "Compiling bibliography..."
	@bibtex $(BUILDDIR)/$(MAINFILE) > /dev/null ||:
	@echo "Compiling second run..."
	@$(MAKE) -s pdf > /dev/null
	@$(MAKE) -s pdf > /dev/null

# Calls PDF viewer
view:
	$(VIEWER) $(VIEWER_OPTS) $(BUILDDIR)/$(MAINFILE).pdf $(VIEWER_POST_OPTS)

# Compiles the complete document and calls viewer
all:
	@$(MAKE) -s bib
	@echo "Calling viewer... "
	@$(MAKE) -s view

# Deletes the BUILDDIR
clean:
	@$(MAKE) -s bib
	@cp $(BUILDDIR)/${MAINFILE}.pdf ./
	@$(VIEWER) $(VIEWER_OPTS) $(MAINFILE).pdf
	@rm -r $(BUILDDIR)

# Checks if BUILDDIR exists. If not, creates it.
check:
	@if [ ! -d ${BUILDDIR} ] ; then \
		echo -n "$(BOLD)BUILDDIR check: $(RED)BUILDDIR not found$(WHITE). Creating it...$(RESET)" ; \
		mkdir ${BUILDDIR} ; \
		echo "	$(GREEN)Done.$(RESET)" ; \
	fi
