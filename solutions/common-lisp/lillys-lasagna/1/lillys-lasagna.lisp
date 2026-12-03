(defpackage :lillys-lasagna
  (:use :cl)
  (:export :expected-time-in-oven
           :remaining-minutes-in-oven
           :preparation-time-in-minutes
           :elapsed-time-in-minutes))

(in-package :lillys-lasagna)

;; Define function expected-time-in-oven
(defun expected-time-in-oven ()
  ""
  337)

;; Define function remaining-minutes-in-oven
(defun remaining-minutes-in-oven (m)
  ""
  (- (expected-time-in-oven) m))

;; Define function preparation-time-in-minutes
(defun preparation-time-in-minutes (stage)
  ""
  (* 19 stage))

;; Define function elapsed-time-in-minutes
(defun elapsed-time-in-minutes (stages minutes)
  ""
  (+ (preparation-time-in-minutes stages) minutes))