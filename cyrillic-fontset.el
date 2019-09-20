;;; Hacks to ensure good (large) cyrillic font in the fontset(s)

;; fix a bug int:
;; /usr/share/emacs/27.0.50/lisp/international/fontset.el
(defun fontset-name-p (fontset)
  "Return non-nil if FONTSET is valid as fontset name.
A valid fontset name should conform to XLFD (X Logical Font Description)
with \"fontset-SOMETHING\" in `<CHARSET_REGISTRY>' field.
A fontset alias name recorded in `fontset-alias-alist' is also a valid
fontset name."
  (or (and (string-match xlfd-tight-regexp fontset)
           (let* ((registry
                  (match-string (1+ xlfd-regexp-registry-subnum) fontset))
                  (match (string-match "\\`fontset-" registry)))
             (and match ;; <<< must check this
                  (= 0 match))))
      (consp (rassoc fontset fontset-alias-alist))))


(when (under-x)
  ;; if the user has already resized the frame, this would force another change:
  ;;(big-letters)
  (when (eq (framep (selected-frame)) 'x)

    (let* ((font			;"-*-lucidatypewriter-medium-r-normal-*-18-*-*-*-*-*-fontset-7"
            ;; bug: what if the fontset does not exist!  then we divide by zero (below)!
            (frame-parameter (selected-frame) 'font)
                                        ;"fontset-1"
            ;; (aref (fontset-info (frame-parameter (selected-frame) 'font)) 1)
            ))
      (when (fontset-name-p font)
        (let (
              ;;(font-height (aref (fontset-info font) 1))
              (font-width
               (window-font-width ) ;; (selected-window) font)
               ;;&optional window face
               ;;(aref (fontset-info font) 1))
              ))
          ;; fixme: some pxsizes are not available!
          (cond
           ((between font-width 22 27)
            (setq font-width 25))
           ((between font-width 19 21)
            (setq font-width 20))
           )

          (set-fontset-font
           ;; current fontset:
           font ;; (frame-parameter nil 'font)
           `(,(decode-char 'ucs #x0400) . ,(decode-char 'ucs #x04ff))
           ;;"Cronyx-Helvetica-Bold-R-Normal-*-25-180-100-100-P-98-KOI8-R"
           (format "*-*-medium-R-*-*-%d-*-*-*-*-*-koi8-r" font-width)
           ;; Normal
           ;;`(nil . "koi8-r") ;; "koi8-r"
           )
          (format "*-*-medium-R-*-*-%d-*-*-*-*-*-koi8-r" font-width))
        ))

;;; How to make bold?

    ;; I want to set a fixed font in a fontset. If i put "*" in the stroke field,  out of "bold" and "medium" available fonts, "bold" is
    ;; picked. So I specify "medium", but the 'bold face does not use "bold". I guess I have to specify 'bold face w/ a different fontset, but then
    ;; 'default and 'bold faces might happen to be of different size.

    ;; todo: I'm not able to set the default X font to use for ascii chars! So I have to create a NEW fontset w/ the right setting!
    ;; Create suitable for `bold' face:
    (unless (query-fontset "fontset-3") ;; fixme!
      (create-fontset-from-fontset-spec
       "-*-lucidatypewriter-bold-r-normal-*-20-*-*-*-*-*-fontset-3")

    ;; I should force emacs (C part) to take -Medium- rather than -Bold- version.  and Bold for :bold faces!
      (set-fontset-font
       "fontset-3"
       `(,(decode-char 'ucs #x0400) . ,(decode-char 'ucs #x04ff))
       ;;"Cronyx-Helvetica-Bold-R-Normal-*-25-180-100-100-P-98-KOI8-R"
       "*-*-bold-R-Normal-*-25-*-*-*-*-*-koi8-r")
      )
    )

  (eval-after-load "hl-line"
    '(progn
       ;; (copy-face 'buffer-menu-buffer 'highlight)
       (setq hl-line-face 'bold-italic)
       (copy-face 'bold-italic 'highlight)
       ;; Fixme: This should be copied to `bold' !
       (set-face-font 'highlight "fontset-3")))
  )
