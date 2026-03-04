;; Copyright (c) 2026 Jeremiah LaRocco <jeremiah_larocco@fastmail.com>

;; Permission to use, copy, modify, and/or distribute this software for any
;; purpose with or without fee is hereby granted, provided that the above
;; copyright notice and this permission notice appear in all copies.

;; THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
;; WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
;; MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
;; ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
;; WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
;; ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
;; OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

(in-package :computational-geometry)


(defun vec2< (a b)
  (declare (optimize (speed 3) (safety 0) (debug 0)))
  (with-vec2 (ax ay) a
    (with-vec2 (bx by) b
      (cond ((or (< ay by)
                 (and (= ay by)
                      (< ax bx)))
             t)
            (t nil)))))
(declaim (inline is-right-of))

(defun is-right-of (query-pt pt1 pt2)
  "Returns t if query is 'right of' the line from pt1 to pt2."
  (declare (optimize (speed 3) (safety 0) (debug 0)))
  (let ((det
          (- (+ (* (vx pt2)
                   (vy query-pt))
                (* (vx pt1)
                   (vy pt2))
                (* (vy pt1)
                   (vx query-pt)))
             (+ (* (vy pt2)
                   (vx query-pt))
                (* (vy pt1)
                   (vx pt2))
                (* (vx pt1)
                   (vy query-pt))))))
    (< det 0)))
