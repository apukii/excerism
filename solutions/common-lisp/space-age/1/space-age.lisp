(defpackage :space-age
  (:use :cl)
  (:export :on-mercury
           :on-venus
           :on-earth
           :on-mars
           :on-jupiter
           :on-saturn
           :on-uranus
           :on-neptune))

(in-package :space-age)

(defun on-earth (sec-old)
	   (/ sec-old 31557600.0))

(defun on-mercury (sec-old)
	   (/ (on-earth sec-old) 0.2408467))

(defun on-venus (sec-old)
	   (/ (on-earth sec-old) 0.61519726))

(defun on-mars (sec-old)
	   (/ (on-earth sec-old) 1.8808158))

(defun on-jupiter (sec-old)
	   (/ (on-earth sec-old) 11.862615))

(defun on-saturn (sec-old)
	   (/ (on-earth sec-old) 29.447498))

(defun on-uranus (sec-old)
	   (/ (on-earth sec-old) 84.016846))

(defun on-neptune (sec-old)
	   (/ (on-earth sec-old) 164.79132))