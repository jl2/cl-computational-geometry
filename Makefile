# Build computational-geometry

computational-geometry: *.lisp *.asd Makefile
	buildapp --output computational-geometry \
             --load ~/quicklisp/setup.lisp \
             --eval '(ql:quickload :computational-geometry)' \
             --entry 'computational-geometry:main'

test: t/*.lisp *.lisp *.asd Makefile
	sbcl --eval "(ql:quickload :computational-geometry.test)" \
		 --eval "(setf 5am::*on-error* :debug)" \
		 --eval "(5am:run-all-tests :summary :suite)" \
		 --eval "(quit)"

clean:
	rm -Rf manifest.txt  *.fasl

.PHONY: clean test
