(require 'mmc-font-lock)

;; fixme:  `mmc-font-lock'  defines new faces, here we customize them?

(when nil
  (copy-face
   ;;'widget-button-face
   ;; 'bold
                                        ;widget-documentation-face
                                        ;widget-button-face
   custom-button-face
                                        ;'bold-italic
                                        ;'highlight-current-line-face
   )
  (if (not (under-x))
      (set-foreground-color "white"))

  (set-face-foreground
   'widget-field-face
                                        ;'custom-button-face
   "red"
   )

  (set-face-background
   'custom-button-face
   "red")
  )



(unless running-xemacs
  (set-face-background 'font-lock-warning-face "blue")
  )
(setq search-higlight t)
(make-face 'isearch)
(set-face-background 'isearch "yellow")
(setq-default search-highlight t)

(setq query-replace-highlight 'true)

(unless running-xemacs
  (set-face-foreground  font-lock-comment-face "OrangeRed"); Turquoise
  )
;--------------------------------
;grande
;(set-frame-font "fontset-1")
;medio
;(set-frame-font "fontset-standard")
;(set-frame-font "fontset-0")
;(set-frame-font "fontset-startup")

;(set-face-stipple 'bold "menu10")
;(set-face-background 'bold "pink")
;(print x-bitmap-file-path)


;(message "%s " now)
;     (format-time-string "%a %b %e " now)


(defun set-face-colors (face fore back)
  "combines in 1 command all those related to colors of a face"
  (set-face-foreground face fore)
  (set-face-background face back))

(when nil
  (set-face-colors 'modeline   "GreenYellow" "black")
  (set-face-colors 'modeline   "White" "Red")
;(face-background 'modeline)
  )

;; After a long period 05 Mar 01
(unless running-xemacs
  (set-face-colors 'font-lock-string-face  "Gold" "Black"))

(set-face-colors 'isearch "black" "gold")

(unless running-xemacs
  (set-face-colors 'region "white" "MediumBlue")
  ;;--------------- Frmam
  (set-face-colors 'font-lock-keyword-face "green" "Navy")
  (set-face-colors 'font-lock-function-name-face  "Green"  "Brown")
  )
;(set-face-colors '  "Brown"  "Green")
(set-face-colors 'font-lock-section-face "OrangeRed" "black")
;---------------
(set-face-colors 'font-lock-def-face "Red" "Black")
(set-face-colors 'font-lock-def-face "Yellow" "Red")
;---------------
(set-face-colors 'font-lock-lemma-face   "Navy" "Tan")
(set-face-colors 'font-lock-th-face   "White" "DarkGreen")
;(set-face-foreground 'font-lock-th-face  "DarkGreen")

(set-face-colors 'font-lock-secondary   "Grey" "gold")
(set-face-foreground 'font-lock-secondary   "Grey" )

(set-face-colors 'font-lock-important   "GreenYellow" "black")


(defface widget-field-face
  '((((class grayscale color)
      (background light))
     (:background "gray85"))
    (((class grayscale color)
      (background dark))
     (:background "dim gray"))
    (t
     (:italic t)))
  "Face used for editable fields."
  :group 'widget-faces)


(copy-face 'outline-2 'outline-temp)
(set-face-background 'outline-2 "sienna")
(set-face-foreground 'outline-2 "PaleGreen")
(set-face-attribute 'outline-2 nil :box nil)
; 'outline-temp
;(describe-face 'outline-2)
;(describe-face 'font-lock-function-name-face)


;;; ediff unreadable:
;; (describe-face 'ediff-even-diff-A) light grey
;; after this it all turned readable again? NO
;; (set-face-background 'ediff-even-diff-A "Orange")
(set-face-background 'ediff-odd-diff-A "grey12")

;; I don't see much point in A & B being different.
;; odd ... slightly. non-current yes, passive so less contrast.
(set-face-background 'ediff-odd-diff-B "grey12") ;; this one. non-current B. what is odd?
(set-face-background 'ediff-even-diff-B "grey15") ;; indeed non-current & B & even
(set-face-background 'ediff-even-diff-A "grey15") ;; indeed non-current & B & even
;; OrangeRed


(provide 'mmc-faces)
