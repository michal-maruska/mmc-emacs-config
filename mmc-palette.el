(defvar global-palettes nil "a list of my color combinations")

(setq global-palettes
      ;; front   back		cursor
      '(("black" "GreenYellow" "Red" 'dark)
	("White" "LimeGreen" "Aquamarine" 'dark);;  Aquamarine Blue Cyan MediumSpringGreen 
	("MidnightBlue" "yellow" "green" 'dark)
	("Red" "Salmon" "White" 'dark)
	("White" "Salmon" "Red" 'dark)
	("Pink" "Black" "Red" 'dark)
	("white" "black" "green" 'brigth)
	("Black" "Pink" "Red" 'dark)
	("Red" "Khaki" "green" 'dark)
	("white" "DarkSlateBlue" "red" 'dark)
	("Black" "white" "red" 'dark)
	("Black" "white" "green" 'light)
	))

;; day-light colors/theme
(when nil
  (set-background-color "Black") ;; Gold SteelBlue MediumSeaGreen DimGray

  (set-foreground-color "")
  (set-foreground-color "SpringGreen")
  (set-cursor-color "violet")
  (set-cursor-color "green")
  (set-cursor-color "Magenta")
  (set-cursor-color "Firebrick")
  (set-cursor-color "Blue")
  (set-cursor-color "MediumSpringGreen")
  (set-cursor-color "Cyan")
  (set-cursor-color "Coral")
  )


; (set-foreground-color "White")

;; (select-palette 2)
(defun select-palette (num)
  "Select a pre-defined palette"
  (interactive "n")
  (let* ((P (nth num global-palettes))
	(f (car P))
	(b (car (cdr P)))
	(c (nth 2 P))
	(m (nth 3 P)) )
					;    (message (car P))
    (unless (string-match "XEmacs" emacs-version)
      (set-foreground-color f)
      (set-background-color b)
      (set-cursor-color c)
      )
    (modify-frame-parameters (selected-frame)
			     (list (cons 'color-mode m)))))

(assoc 'color-mode (frame-parameters (selected-frame)))


; background-mode '

;(set-foreground-color "LightBlue")
;(set-foreground-color "White")
;(set-background-color "DarkSlateBlue")
;(set-cursor-color "red")
;(set-cursor-color "DarkGreen")

;(set-foreground-color "white")
;(set-foreground-color "GreenYellow")
;(set-background-color "black")

;(set-cursor-color "red")
;(set-cursor-color "DarkTurquoise")

(unless running-xemacs
  (set-face-colors 'highlight "Black" "PaleGreen")
  (set-face-colors 'highlight "Black" "SpringGreen")
  (set-face-colors 'mode-line "Black" "SpringGreen")
)

;;(unless running-xemacs
(when (boundp 'frame-update-faces)
  ;; fixme: so in emacs24 what needs to be done?
  (frame-update-faces (selected-frame))
  (frame-update-face-colors (selected-frame))
  )
; (x-color-values "SpringGreen")



(provide 'mmc-palette)
