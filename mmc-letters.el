;;;  -*- lexical-binding: t; -*-
;; create a new fontset.

;;; 4 ... used for what? -- `small'
(unless (query-fontset
         "fontset-4")
  (create-fontset-from-fontset-spec
   "-*-lucidatypewriter-*-r-normal-*-14-*-*-*-*-*-fontset-4")

  ;; I should force emacs (C part) to take -Medium- rather than -Bold- version.
  ;; and Bold for :bold faces!
  (set-fontset-font
   "fontset-4"
   `(,(decode-char 'ucs #x0400) . ,(decode-char 'ucs #x04ff))
   "*-*-*-R-Normal-*-14-*-*-*-*-*-koi8-r"))

(set-fontset-font
 "fontset-4"
 nil
 "*-*-*-R-Normal-*-14-*-*-*-*-*-koi8-r")


;;; 2   `big'
(message "Create the fontset 2:")
(create-fontset-from-fontset-spec
 "-*-lucidatypewriter-*-r-normal-*-34-*-*-*-*-*-fontset-2")
(query-fontset "fontset-2")
(x-list-fonts "-*-lucidatypewriter-*-r-normal-*-34-*")
(find-font (font-spec :family "lucidatypewriter"))

(message "init: gui=%S backend=%S fonts=%S fontset=%S"
         (display-graphic-p)
         (frame-parameter nil 'font-backend)
         (x-list-fonts "-*-lucidatypewriter-*-r-normal-*-34-*" nil nil 1)
         (query-fontset "fontset-2"))

;;; 5 ...
(create-fontset-from-fontset-spec
 "-*-lucidatypewriter-bold-r-normal-*-18-*-*-*-*-*-fontset-5")

(set-fontset-font
 "fontset-5"
 `(,(decode-char 'ucs #x0400) . ,(decode-char 'ucs #x04ff))
 "*-*-*-R-Normal-*-16-*-*-*-*-*-koi8-r")


;; this is pre-requisite:  `medium'
(create-fontset-from-fontset-spec
 "-*-lucidatypewriter-*-r-normal-*-20-*-*-*-*-*-fontset-6")


;; Make FONT the font of future new frames: an explicit `font' frame
;; parameter in `default-frame-alist' overrides both the `default'
;; face font and any X resource on newly created frames.
(defun mmc-set-default-frame-font (font)
  (setq default-frame-alist
        (cons (cons 'font font)
              (assq-delete-all 'font default-frame-alist))))

(defun small-letters (&optional arg)
  "MM's preference for SMALLers under X11  1280x1024

With prefix ARG (C-u), apply it to all frames and make it the
default font for future new frames; otherwise only the current one."
  (interactive "P")
  (let ((font "fontset-4"))
    (unless (string-match "XEmacs" emacs-version)
      (set-frame-font font
                      nil
                      (and arg t))      ;t: all frames + default for future new frames
      (when arg
        (mmc-set-default-frame-font font)))))

(defun medium-letters (&optional arg)
  "MM's preference for MEDIUM letters under X11  1280x1024

With prefix ARG (C-u), apply it to all frames and make it the
default font for future new frames; otherwise only the current one."
  (interactive "P")
  (let ((font "fontset-6"))
    (set-frame-font
     font
     'keep-size-change-lines
     (and arg t))                        ;t: all frames + default for future new frames

    (when arg
      (mmc-set-default-frame-font
       font))))


(defun medium-size ()
  "Trim the frame size ..."
  (interactive)
  (modify-frame-parameters
   (selected-frame)
   (list
    (cons 'width 90)
    (cons 'height 40))))

;; This one is finally parametrized by the X.
(defun big-letters (&optional arg)
  "MM's preference for BIG letters under X11  1280x1024

With prefix ARG (C-u), apply it to all frames and make it the
default font for future new frames; otherwise only the current one."
  (interactive "P")
  (let* ((fontsize 20)
         (width (- (/ (x-display-pixel-width) (/ (* 2 fontsize) 3))
                   2)) ;125
         (height (- (/ (x-display-pixel-height) (1+ fontsize))
                    (if (bound-and-true-p running-xemacs) 8 6))) ;48
         (font "fontset-2"))
    (unless (string-match "XEmacs" emacs-version)
      (set-frame-font font
                      'keep-size-change-lines
                      (and arg t))
      (when arg
        (mmc-set-default-frame-font font)))
    (message "%d %d" width height)
    (setq fill-column (- width 1))))


(global-set-key [(control f2)] 'big-letters)
(global-set-key [(control f3)] 'medium-letters)
(global-set-key [(control f4)] 'small-letters)

(provide 'mmc-letters)
