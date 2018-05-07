;; -*- mode: scheme; coding: utf-8 -*-

;;;;
;;;; Copyright (C) 2011 - 2018
;;;; David Pirotte <david at altosw dot be>

;;;; This file is part of Grip.
;;;; A Grip of Really Important Procedures.

;;;; Grip is free software: you can redistribute it and/or modify it
;;;; under the terms of the GNU General Public License as published by
;;;; the Free Software Foundation, either version 3 of the License, or
;;;; (at your option) any later version.

;;;; Grip is distributed in the hope that it will be useful WARRANTY;
;;;; without even the implied warranty of MERCHANTABILITY or FITNESS FOR
;;;; A PARTICULAR PURPOSE.  See the GNU General Public License for more
;;;; details.

;;;; You should have received a copy of the GNU General Public License
;;;; along with Grip.  If not, see <http://www.gnu.org/licenses/>.
;;;;

;;; Commentary:

;;; Code:


(define-module (grip number float)
  #:use-module (ice-9 match)
  ;; #:use-module (cv support libgrip)

  #:export (float-zero?
	    float=?
	    float<?
	    float<=?
	    float>?
	    float>=?
	    float-round
	    float-member
            #;float->int))


;;;
;;; Default precision
;;;

(define %float-precision 1.0e-4)


;;;
;;; Procedures
;;;

(define* (float-zero? f1 #:optional (prec %float-precision))
  (<= (abs f1) prec))

(define* (float=? f1 f2 #:optional (prec %float-precision))
  (<= (abs (- f1 f2)) prec))

(define* (float<? f1 f2 #:optional (prec %float-precision))
  (let ((diff (- f1 f2)))
    (and (negative? diff)
	 (> (abs diff) prec))))

(define* (float<=? f1 f2 #:optional (prec %float-precision))
  (let* ((diff (- f1 f2))
         (abs-diff (abs diff)))
    (or (<= abs-diff prec)
        (and (negative? diff)
	     (> abs-diff prec)))))

(define* (float>? f1 f2 #:optional (prec %float-precision))
  (let ((diff (- f1 f2)))
    (and (positive? diff)
	 (> (abs diff) prec))))

(define* (float>=? f1 f2 #:optional (prec %float-precision))
  (let* ((diff (- f1 f2))
         (abs-diff (abs diff)))
    (or (<= abs-diff prec)
        (and (positive? diff)
	     (> abs-diff prec)))))

(define (float-round float . dec)
  (let ((m (match dec
	     (() 100)
	     ((k) (expt 10 k)))))
    (/ (round (* m float)) m)))

(define* (float-member f vals #:optional (prec %float-precision))
  (let ((n-val (length vals))
	(result #f))
    (case n-val
      ((0) #f)
      (else
       (do ((i 0
	       (+ i 1)))
	   ((or (= i n-val)
		result) result)
	 (when (float=? f (list-ref vals i) prec)
	   (set! result i)))))))


;;;
;;; From ligrip
;;;

#;(define float->int float-to-int-c)
