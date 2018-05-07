;; -*- mode: scheme; coding: utf-8 -*-

;;;;
;;;; Copyright (C) 2018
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


(define-module (tests number)
  #:use-module (ice-9 receive)
  #:use-module (oop goops)
  #:use-module (unit-test)
  #:use-module (grip number))


(define-class <grip-tests-number> (<test-case>))


(define-method (test-radian->degree (self <grip-tests-number>))
  (assert-numeric-= 180.0
                    (radian->degree %pi)
                    0))

(define-method (test-degree->radian (self <grip-tests-number>))
  (assert-numeric-= %pi
                    (degree->radian 180.0)
                    1.0e-15))

(define-method (test-float-zero? (self <grip-tests-number>))
  (assert-false (float-zero? 1.0e-3))
  (assert-true (float-zero? 1.0e-4))
  (assert-false (float-zero? 1.0e-4 1.0e-5))
  (assert-true (float-zero? 1.0e-5 1.0e-5)))

(define-method (test-float<? (self <grip-tests-number>))
  (assert-false (float<? 1.0 1.0))
  (assert-true (float<? 1.0 1.1))
  (assert-true (float<? -1.0 1.0))
  (assert-false (float<? 1.0e-5 1.0e-4))
  (assert-true (float<? 1.0e-5 1.0e-4 1.0e-6)))

(define-method (test-float<=? (self <grip-tests-number>))
  (assert-true (float<=? 1.0 1.0))
  (assert-true (float<=? 1.0 1.1))
  (assert-true (float<=? -1.0 1.0))
  (assert-true (float<=? 1.0e-5 1.0e-4))
  (assert-true (float<=? 1.0e-4 1.0e-4))
  (assert-true (float<=? 1.0e-4 1.0e-5))
  (assert-false (float<=? 1.0e-4 1.0e-5 1.0e-5)))

(define-method (test-float>? (self <grip-tests-number>))
  (assert-false (float>? 1.0 1.0))
  (assert-true (float>? 1.1 1.0))
  (assert-true (float>? 1.0 -1.0))
  (assert-false (float>? 1.0e-4 1.0e-5))
  (assert-true (float>? 1.0e-4 1.0e-5 1.0e-6)))

(define-method (test-float>=? (self <grip-tests-number>))
  (assert-true (float>=? 1.0 1.0))
  (assert-true (float>=? 1.1 1.0))
  (assert-true (float>=? 1.0 -1.0))
  (assert-true (float>=? 1.0e-4 1.0e-5))
  (assert-true (float>=? 1.0e-4 1.0e-4))
  (assert-true (float>=? 1.0e-5 1.0e-4))
  (assert-false (float>=? 1.0e-5 1.0e-3))
  (assert-true (float>=? 1.0e-4 1.0e-5 1.0e-5)))

(define-method (test-float-round (self <grip-tests-number>))
  (assert-true (= (float-round 1.12345) 1.12))
  (assert-true (= (float-round 1.12345 2) 1.12))
  (assert-true (= (float-round 1.12345 3) 1.123)))

(define-method (test-float-member (self <grip-tests-number>))
  (let ((vals '(1.12 1.0e-4)))
    (assert-true (= (float-member 1.12 vals) 0))
    (assert-false (float-member 1.13 vals))
    (assert-false (float-member 1.0e-3 vals))
    (assert-true (= (float-member 1.0e-4 vals) 1))
    (assert-true (= (float-member 1.0e-5 vals) 1))))


(exit-with-summary (run-all-defined-test-cases))
