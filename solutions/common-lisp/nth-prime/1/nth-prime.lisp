(defpackage :nth-prime
  (:use :cl)
  (:export :find-prime))

(in-package :nth-prime)

(defun prime-p (num)
	   (cond ((< num 2) nil)
		 ((= num 2) t)
		 ((evenp num) nil)
		 (t (loop for i from 3 to (isqrt num) by 2
			  never (zerop (mod num i))))))

(defun find-prime (n)
	   (when (< n 1)
	     (return-from find-prime nil))
	   (loop with count = 0
		 for candidate from 2
		 when (prime-p candidate)
		   do (incf count)
		 when (= count n)
		   return candidate))
