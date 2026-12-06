;(set-frame-font "fontset-standard")
;; Not working (set-frame-font "fontset-startup")


;; create a new fontset.
(unless (query-fontset
	 "fontset-4") ;; fixme!
  (create-fontset-from-fontset-spec
   "-*-lucidatypewriter-*-r-normal-*-14-*-*-*-*-*-fontset-4")

    ;; I should force emacs (C part) to take -Medium- rather than -Bold- version.  and Bold for :bold faces!
  (set-fontset-font
   "fontset-4"
   `(,(decode-char 'ucs #x0400) . ,(decode-char 'ucs #x04ff))
   ;;"Cronyx-Helvetica-Bold-R-Normal-*-25-180-100-100-P-98-KOI8-R"
   "*-*-*-R-Normal-*-14-*-*-*-*-*-koi8-r")
  )

(set-fontset-font
 "fontset-4"
 ()
 "*-*-*-R-Normal-*-14-*-*-*-*-*-koi8-r")

(create-fontset-from-fontset-spec
   "-*-lucidatypewriter-bold-r-normal-*-18-*-*-*-*-*-fontset-5")


;; Make FONT the font of future new frames: an explicit `font' frame
;; parameter in `default-frame-alist' overrides both the `default'
;; face font and any X resource on newly created frames.
(defun mmc-letters-default-frame-font (font)
  (setq default-frame-alist
        (cons (cons 'font font)
              (assq-delete-all 'font default-frame-alist))))

(defun  small-letters (&optional arg)
  "MM's preference for SMALLers under X11  1280x1024

With prefix ARG (C-u), apply it to all frames and make it the
default font for future new frames; otherwise only the current one."
  (interactive "P")
  (unless (string-match "XEmacs" emacs-version)
    (set-frame-font "-*-lucidatypewriter-*-r-normal-*-14-*-*-*-*-*-fontset-4"
                    nil
                    (and arg t)         ;t: all frames + default for future new frames
                    ;;"-*-lucidatypewriter-medium-r-normal-*-14-*-*-*-*-*-fontset-1"
                    ;;"-*-fixed-medium-r-normal-*-16-*-*-*-*-*-fontset-standard"
                    )
    (when arg
      (mmc-letters-default-frame-font
       "-*-lucidatypewriter-*-r-normal-*-14-*-*-*-*-*-fontset-4")))
  (when nil
    (modify-frame-parameters
     ;; resize the frame:
     (selected-frame)
     '((top . 25)
       (left . 3)
       (width . 182)
       (height . 76)))))


;; this is pre-requisite:
(create-fontset-from-fontset-spec
 ;;"-Misc-Fixed-Medium-R-Normal--15-140-75-75-C-90-ISO8859-1"
 ;; "-*-*-*-*-*-*-20-*-*-*-*-*-*-5"
 ;; it must be created first... no idea
 "-*-lucidatypewriter-*-r-normal-*-20-*-*-*-*-*-fontset-6"
 ;; fontset-6
                                        ; -*-lucidatypewriter-bold-r-normal-*-18-*-*-*-*-*-fontset-5
 ;; "-*-lucidatypewriter-medium-r-normal-*-18-*-*-*-*-*-fontset-1"
 ;; "-*-fixed-medium-r-normal-*-16-*-*-*-*-*-fontset-standard"
 )

(defun medium-letters (&optional arg)
  "MM's preference for MEDIUM letters under X11  1280x1024

With prefix ARG (C-u), apply it to all frames and make it the
default font for future new frames; otherwise only the current one."
  (interactive "P")
  (let ((font
         "-*-lucidatypewriter-*-r-normal-*-20-*-*-*-*-*-fontset-6"
         ))
    (set-frame-font
     font
     'keep-size-change-lines
     (and arg t)                        ;t: all frames + default for future new frames
     )

    (when arg
      (mmc-letters-default-frame-font
       font))
    ))

(set-fontset-font
 "fontset-5"
 `(,(decode-char 'ucs #x0400) . ,(decode-char 'ucs #x04ff))
 ;;"Cronyx-Helvetica-Bold-R-Normal-*-25-180-100-100-P-98-KOI8-R"
 "*-*-*-R-Normal-*-16-*-*-*-*-*-koi8-r")


(defun medium-size ()
  "Trim the frame size ..."
  (interactive)
  (modify-frame-parameters
   (selected-frame)
   (list
    (cons 'width  90)
    (cons 'height 40)
    )))

;; Emacs.Fontset-1: -*-lucidatypewriter-medium-r-normal-*-20-*-*-*-*-*-fontset-1,\
;; cyrillic-iso8859-5:-*-*-*-r-normal-*-25-*-*-*-*-*-*-r,
;; cyrillic-koi8:-cronyx-fixedz-*-r-normal--24-*-koi8-r*-*

(create-fontset-from-fontset-spec
 ;; "-*-lucidatypewriter-medium-r-normal-*-25-*-*-*-*-*-fontset-2"
 "-*-lucidatypewriter-*-r-normal-*-34-*-*-*-*-*-fontset-2"
 ;; "-*-lucidatypewriter-bold-r-normal-*-20-*-*-*-*-*-fontset-3"
 ;; "-*-lucidatypewriter-medium-r-normal-*-34-*-*-*-*-*-fontset-2"
 ;; (error "Font not available" #<font-spec nil nil lucidatypewriter nil fontset-1 medium r normal 25 nil nil nil
 ;;   ((:name . "-*-lucidatypewriter-medium-r-normal-*-25-*-*-*-*-*-fontset-1")
 ;;   (:user-spec . "-*-lucidatypewriter-medium-r-normal-*-25-*-*-*-*-*-fontset-1"))>)
)

;; This one is finally parametrized by the X.
(defun  big-letters (&optional arg)
  "MM's preference for BIG letters under X11  1280x1024

With prefix ARG (C-u), apply it to all frames and make it the
default font for future new frames; otherwise only the current one."
  (interactive "P")
  (let* ((fontsize 20)
         (width (- (/ (x-display-pixel-width) (/ (* 2 fontsize) 3))
                    2)) ;125
         (height (- (/ (x-display-pixel-height) (1+ fontsize))
                    (if running-xemacs 8 6))
                ) ;48
         (font ;;"fontset-1"
          ;; 4k  20-> 24
          ;; 25
          "-*-lucidatypewriter-*-r-normal-*-34-*-*-*-*-*-fontset-2"
          )
        (frame				;(window-frame  (get-buffer-window (current-buffer)))
         (selected-frame) ))
    (unless (string-match "XEmacs" emacs-version)
      (condition-case error
          (set-frame-font font
                          'keep-size-change-lines
                          (and arg t)
                          ))
      (when arg
        (mmc-letters-default-frame-font font)))
    (message "%d %d" width height)
    (setq fill-column (- width 1))))


;;
(modify-frame-parameters
     frame
     (list
      (cons 'width  width)
      (cons 'height height)
      (cons 'top  25)
      (cons 'left  3)
      ;; (unsplittable 't) (modeline . 'nil)
      ;;(cons 'width  (- (/ (x-display-pixel-width) 12) 3))
      ;;'(height . 34)))
      ;;(cons 'height  (- (/ (x-display-pixel-height) 20) 5))
      ))
    (message "%d %d" width height)
    (setq fill-column (- width 1))))
;


'(modify-frame-parameters
     frame
     (list
      (cons 'width  width)
      (cons 'height height)
      (cons 'top  25)
      (cons 'left  3)
      ;; (unsplittable 't) (modeline . 'nil)
      ;;(cons 'width  (- (/ (x-display-pixel-width) 12) 3))
      ;;'(height . 34)))
      ;;(cons 'height  (- (/ (x-display-pixel-height) 20) 5))
      ))


(global-set-key [(control f2)] 'big-letters)
(global-set-key [(control f3)] 'medium-letters)
(global-set-key [(control f4)] 'small-letters)

(provide 'mmc-letters)
