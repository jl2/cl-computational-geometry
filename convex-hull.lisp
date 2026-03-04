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

(declaim (inline vx vy vz is-right-of vec2<))

(defun convex-hull (points)
  "Find the convex hull of a list of points."
  (declare (optimize (speed 3) (space 0) (safety 0) (debug 0)))
  (cond
    ((<= (length points) 2)
     (error "Can not find convex hull of only ~a points." (length points)))
    ((< (length points) 4)
     (sort (copy-list points) #'vec2<))
    (t
     ;; The algorithm is to sort the points from top to bottom and then start at the top
     ;; finding the left and right halves of the hull
     (let* ((sorted-points (sort (copy-list points) #'vec2<))
            (right (list (cadr sorted-points) (car sorted-points)) )
            (left (list (cadr sorted-points) (car sorted-points)) ))
       (loop
         :for pt :of-type vec2 :in (cddr sorted-points)
         :do
            ;; Decide if pt is in the left half of the convex hull
            (push pt left)
            (loop
              :for pt1  :of-type vec2 = (car left)
              :for pt2  :of-type vec2 = (cadr left)
              :for pt3  :of-type vec2 = (caddr left)
              :while (and (> (length left) 2)
                          (not (is-right-of pt2 pt1 pt3)))
              :do
                 (pop left)
                 (pop left)
                 (push pt1 left))

            ;; Decide if pt is in the right half of the convex hull
            (push pt right)
            (loop
              :for pt1  :of-type vec2 = (car right)
              :for pt2  :of-type vec2 = (cadr right)
              :for pt3  :of-type vec2 = (caddr right)

              :while (and (> (length right) 2)
                          (not (is-right-of pt3 pt1 pt2)))
              :do
                 (pop right)
                 (pop right)
                 (push pt1 right))
         )

       ;; Combine the halves by removing the duplicate first and last points in the left half,
       ;; and reversing left so that the compute hull starts at the bottom and loops clockwise
       (pop left)
       (setf left (reverse left))
       (pop left)
       (concatenate 'list left right)))))

;;(cg:show-convex-hull :name "images/hull-3" :point-count 23)









