#!/usr/bin/env guile
!#

;;; [tangle|build|reconfigure]

(use-modules (ice-9 match)
	     (ice-9 format))

(define %substitute-urls
  (string-append
   "--substitute-urls="
   (string-join
    '("https://substitutes.asahi-guix.org"
      "https://substitutes.nonguix.org"
      "https://bordeaus.guix.gnu.org"
      "https://ci.guix.gnu.org"))))

(define (run . cmd)
  (format #t "~{~a ~}~%" cmd)
  (let ((code (status:exit-val (apply system* cmd))))
    (unless (zero? code)
      (error (format #f "failed (~a): ~{~a ~}" code cmd)))))

(define (tangle)
  (run "emacs" "-quick" "-batch"
       "--load" "ob-tangle"
       "--eval" "(org-babel-tangle-file \"config.org\")"))

(define (build)
  (tangle)
  (run "guix" "system" "build" "config.scm" %substitute-urls))

(define (reconfigure)
  (tangle)
  (run "sudo" "guix" "system" "reconfigure" "config.scm" %substitute-urls))

(match (cdr (command-line))
  (("tangle") (tangle))
  (("build") (build))
  (("reconfigure") (reconfigure))
  (_ (format #t "Usage: guile maak.scm
[tangle|build|reconfigure]~%")))
