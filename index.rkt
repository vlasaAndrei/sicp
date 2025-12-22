#lang sicp

(define (list-ref items n)
  (if (= n 0)
      (car items)
      (list-ref (cdr items) (- n 1))))


(define (length items)
  (if (null? items)
      0
      (+ 1 (length (cdr items)))))

; Exercise 2.17
(define (last-pair list)
  (if(null? (cdr list))
     list
     (last-pair (cdr list))))

; (last-pair (list 23 72 149 34))


; Exercise 2.18

(define (reverse lst)
  (define (reverse-iter output-list lst)
    (if (null? lst)
        output-list
        (reverse-iter (cons (car lst) output-list) (cdr lst))))
  (reverse-iter '() lst))



(reverse (list 1 4 9 16 25))
