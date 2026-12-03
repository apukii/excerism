(defpackage :lillys-lasagna-leftovers
  (:use :cl)
  (:export
   :preparation-time
   :remaining-minutes-in-oven
   :split-leftovers))

(in-package :lillys-lasagna-leftovers)

;; Define function preparation-time
(defun preparation-time (&rest layer) (* (length layer) 19))

;; Define function remaining-minutes-in-oven
(defun remaining-minutes-in-oven (&optional (time :normal))
	   (case time
	     (:normal 337)
	     (:shorter 237)
	     (:very-short 137)
	     (:longer 437)
	     (:very-long 537)
	     ((nil) 0)))

;; Define function split-leftovers
(defun split-leftovers (&key (weight nil weight-supplied-p) (human 10) (alien 10))
	   (cond
	     ((not weight-supplied-p) :just-split-it)
	     ((null weight) :looks-like-someone-was-hungry)
	     (t (- weight human alien))))
