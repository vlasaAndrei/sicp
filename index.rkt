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

; Exercise 2.19
(define (cc amount coin-values)
  (cond ((= amount 0) 1)
        ((or (< amount 0) (no-more? coin-values)) 0)
        (else
         (+ (cc amount
                (except-first-denomination
                 coin-values))
            (cc (- amount
                   (first-denomination
                    coin-values))
                coin-values)))))

(define (no-more? coin-values) (null? coin-values))

(define (except-first-denomination coin-values) (cdr coin-values))

(define (first-denomination coin-values) (car coin-values))

(define us-coins (list 25 10 5 1 50))
(define uk-coins (list  50 20 0.5 10 5 2 1 100 ))

(cc 125 us-coins)
(cc 125 uk-coins)

; Exercise 2.20

(define (filter-list w condition)
  (if (null? w)
      '()
      (if (condition (car w))
          (cons (car w) (filter-list (cdr w) condition))
          (filter-list (cdr w) condition))))

(define (same-parity . w)
  (if (even? (car w))
      (filter-list w even?)
      (filter-list w odd?)
      ))


(same-parity 1 2 3 4 5 6 7)

(same-parity 2 3 4 5 6 7)