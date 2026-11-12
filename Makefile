HANDIN  := handin.tgz

#  What goes in handin.tgz.  doc/ holds your proofs (CSE 505); export
#  doc/A5.pdf first so that it is in it.
SUBMIT  := dune-project lib test doc

.DEFAULT_GOAL := help
.PHONY: help build test repl utop fmt handin clean

help:
	@echo "make build    compile your interpreter and tests"
	@echo "make test     run your test suite"
	@echo "make repl     start the Ruse REPL on your interpreter"
	@echo "make utop     a toplevel with your library loaded"
	@echo "make fmt      format your code"
	@echo "make handin   produce $(HANDIN) to upload to Autolab"
	@echo "make clean    remove build output and $(HANDIN)"

build:
	dune build --profile release

test:
	dune test --profile release

repl:
	dune exec --profile release bin/main.exe

utop:
	dune utop lib --profile release

fmt:
	@dune fmt || true

handin:
	@rm -f $(HANDIN)
	@COPYFILE_DISABLE=1 tar --no-xattrs --exclude='_build' --exclude='._*' --exclude='.DS_Store' \
		--exclude='*:Zone.Identifier' \
		-czf $(HANDIN) $(SUBMIT)
	@echo "Created $(HANDIN).  Contents:"
	@tar -tzf $(HANDIN) | sed 's/^/  /'

clean:
	dune clean
	rm -f $(HANDIN)
