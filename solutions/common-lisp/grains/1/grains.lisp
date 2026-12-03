(defpackage :grains
  (:use :cl)
  (:export :square :total))
(in-package :grains)

(defun square (n)
	   (case n
	     (1 1)
	     (2 2)
	     (3 4)
	     (t (* 2 (square (- n 1))))))

(defun total ()
	   (loop for i from 1 to 64
		 sum (square i)))