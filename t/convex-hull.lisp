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

(in-package :computational-geometry.test)

(def-suite :convex-hull)
(in-suite :convex-hull)

(test too-few-points
  (signals error
    (cg:convex-hull (list (vec2 0 0) (vec2 100 100)))))

(test right-of
  (is-false (cg::is-right-of (vec2 -1 0) (vec2 0 0) (vec2 0 1)))
  (is-true (cg::is-right-of (vec2 0 -1) (vec2 0 0) (vec2 1 0)))
  (is-true (cg::is-right-of (vec2 1 0) (vec2 0 0) (vec2 0 1))))

(test triangle
  (let ((points (list (vec2 0 0)
                      (vec2 100 0)
                      (vec2 100 100))))
    (loop :for pt :in points
          :for hull-pt :in (convex-hull points)
          :do
             (is-true (v= pt hull-pt)))

    (let ((unsorted (list (vec2 100 0)
                          (vec2 0 0)
                          (vec2 100 100))))
      (loop :for pt :in points
            :for hull-pt :in (convex-hull unsorted)
            :do
               (is-true (v= pt hull-pt))))))

(test quad
  (let ((points (list (vec2 0 0)
                      (vec2 100 0)
                      (vec2 100 100))))
    (loop :for pt :in points
          :for hull-pt :in (convex-hull points)
          :do
             (is-true (v= pt hull-pt)))

    (let ((unsorted (list (vec2 100 0)
                          (vec2 0 0)
                          (vec2 100 100))))
      (loop :for pt :in points
            :for hull-pt :in (convex-hull unsorted)
            :do
               (is-true (v= pt hull-pt))))))
(test randoms
  (let ((points (list (vec2 23.0 -19.0)
                      (vec2 -1.0 -38.0)
                      (vec2 2.0 -13.0)
                      (vec2 -38.0 22.0)
                      (vec2 35.0 5.0)
                      (vec2 -19.0 14.0)
                      (vec2 2.0 2.0)))

        (hull (list (vec2 -38.0 22.0)
                    (vec2 35.0 5.0)
                    (vec2 23.0 -19.0)
                    (vec2 -1.0 -38.0))))
    
    (is-true (equalp (cg:convex-hull points) hull)))
  (let ((points (list (vec2 -1.2745304 1.2194023) (vec2 -3.2275705 2.4094572) (vec2 1.630806 1.9836988)
                      (vec2 1.5718088 0.5970373) (vec2 -2.5896616 -2.009737) (vec2 -2.0849247 2.7295132)
                      (vec2 -1.1583138 -0.7743788) (vec2 1.7550354 0.08093929) (vec2 -3.2323742 1.1536245)
                      (vec2 1.3724747 -1.5641108) (vec2 -1.9496794 0.5453472) (vec2 0.1707573 -2.5257902)
                      (vec2 -1.6285486 0.1843214) (vec2 3.3700151 -2.1209927) (vec2 1.2466936 -3.9284153)
                      (vec2 -0.62126255 3.4430733) (vec2 0.31353664 2.0330467)))
        (hull (list (vec2 -2.5896616 -2.009737) (vec2 -3.2323742 1.1536245) (vec2 -3.2275705 2.4094572)
                    (vec2 -0.62126255 3.4430733) (vec2 1.630806 1.9836988) (vec2 3.3700151 -2.1209927)
                    (vec2 1.2466936 -3.9284153))))
    (is-true (equalp (cg:convex-hull points) hull))))
