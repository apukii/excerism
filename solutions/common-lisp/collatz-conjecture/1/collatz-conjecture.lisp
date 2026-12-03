(defpackage :collatz-conjecture
  (:use :cl)
  (:export :collatz))

(in-package :collatz-conjecture)

(defun collatz-step (n)
  (if (evenp n)
      (/ n 2)
      (+ (* 3 n) 1)))

(defun collatz-steps (n)
  (when (and (integerp n) (> n 0))
    (labels ((count-steps (curr steps)
                          (if (= curr 1)
                              steps
                              (count-steps (collatz-step curr) (1+ steps)))))
            (count-steps n 0))))

(defun collatz (n)
  (collatz-steps n))
