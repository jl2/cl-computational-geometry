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

(defun setup-center-coordinate-system (width height
                                       &key
                                         (x-scale 1)
                                         (y-scale -1)
                                         font-size)

  (c:scale x-scale y-scale)
  (c:translate (/ width 2) (/ height -2))


  (when font-size
    (c:set-font-size font-size))

  (let ((matrix (cairo:get-font-matrix)))
    (setf (cairo:trans-matrix-yy matrix) (* -1 (cairo:trans-matrix-yy matrix)))
    (cairo:set-font-matrix matrix)))

(defun show-convex-hull (&key
                           (name "images/hull-1")
                           (width 1200) (height 1200)
                           (point-count 73)
                           (points (loop
                                     :for i :below point-count
                                     :collecting (vec2-random (- (/ width 3))
                                                              (/ width 3) ) ))
                           (png-file-name (asdf:system-relative-pathname :computational-geometry
                                                                         name
                                                                         :type "png"))


                           (open-with :emacs)

                           (line-width 2))
  "Show the convex hull of a set of points."
  (let ((real-file-name (gt:normalize-and-create-directories png-file-name))
        (hull (time (convex-hull points))))

    (c:with-png-file (real-file-name :argb32 width height)
      (c:set-source-rgba 0.05 0.05 0.05 1.0)
      (c:paint)

      (c:set-line-width line-width)
      (setup-center-coordinate-system width height :font-size 20)


      ;; Draw the hull
      (c:set-source-rgba 0 0.0 1 1.0)
      (c:move-to (vx (car hull)) (vy (car hull)))

      (loop
        :for count :from 1
        :for i :below point-count
        :for pt :in (cdr hull)
        :do
           (c:line-to (vx pt) (vy pt)))
      (c:line-to (vx (car hull)) (vy (car hull)))
      (c:stroke)

      ;; Draw the points.
      (c:set-source-rgba 1 0.0 0 0.7)
      (loop
        :with tick-radius = 4
        :for i :below point-count
        :for pt :in points
        :do
           (c:move-to (- (vx pt) tick-radius) (vy pt))
           (c:line-to (+ (vx pt) tick-radius) (vy pt))
           (c:stroke)
           (c:move-to (vx pt) (- (vy pt) tick-radius))
           (c:line-to (vx pt) (+ (vy pt) tick-radius) ))


           (c:stroke)

      ;; Show the coordinates for points in the hull
      (c:set-source-rgba 0 1.0 0 1.0)
      (loop :with text-offset = 2
            :for count :from 0
            :for pt :in hull
            :do
               (c:move-to (+ (vx pt) text-offset)
                          (+ (vy pt) text-offset))
               (c:show-text (format nil "~a ~a" count pt)))
      (c:stroke)


      )
    (gt:maybe-open real-file-name :with open-with)))

;; (show-convex-hull :name "images/hull-1"
;;                   :points (list (vec2 -400 -300) (vec2 -700 700) (vec2 -500 ) (vec2 400 800)))
;; (show-convex-hull :name "images/hull-2"
;;                   :points (list (vec2 -400 -300) (vec2 -500 0) (vec2 400 800)))
;; (show-convex-hull :name "images/hull-3" :point-count 23)
