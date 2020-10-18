(require 'whitespace)
(require 'mmc-keys) ;; my-global-keymap
(require 'mmc-simple)

(setq whitespace-style '(
                         ;; I want to see TABS used. as face
                         face
                         tabs ;; make tabs visible by face.

                         ;; tab-mark ;; the >> sign

                         ;; trailing as face
                         trailing
                         ;; tabs vs space:
                         space-before-tab
                         ;; space-before-tab::space ;; when cleaning -> replace tabs with space?
                         ;; space-mark space as dots.
                         ;; never tabs:

                         space-after-tab
                         ;; for cleaning up:
                         ;; convert TABS -> spaces:

                         ;; fixme: this displays 8 spaces in face!
                         ;; indentation::space ;; only if indent-tabs-mode is t & spaces
                         indentation ;; << ALL spaces

                         ;; I don't like this:
                         ;; empty

                         ;; face
                         ))

(defun whitespace-color-on ()
  "Turn on color visualization."
  (when (whitespace-style-face-p)
    ;; save current point and refontify when necessary
    (set (make-local-variable 'whitespace-point)
         (point))
    (setq whitespace-point--used
          (let ((ol (make-overlay (point) (point) nil nil t)))
            (delete-overlay ol) ol))
    (set (make-local-variable 'whitespace-font-lock-refontify)
         0)
    (set (make-local-variable 'whitespace-bob-marker)
         (point-min-marker))
    (set (make-local-variable 'whitespace-eob-marker)
         (point-max-marker))
    (set (make-local-variable 'whitespace-buffer-changed)
         nil)
    (add-hook 'post-command-hook #'whitespace-post-command-hook nil t)
    (add-hook 'before-change-functions #'whitespace-buffer-changed nil t)
    ;; Add whitespace-mode color into font lock.
    (setq
     whitespace-font-lock-keywords
     `(
       (whitespace-point--flush-used)
       ,@(when (memq 'spaces whitespace-active-style)
           ;; Show SPACEs.
           `((,whitespace-space-regexp 1 whitespace-space t)
             ;; Show HARD SPACEs.
             (,whitespace-hspace-regexp 1 whitespace-hspace t)))
       ,@(when (memq 'tabs whitespace-active-style)
           ;; Show TABs.
           `((,whitespace-tab-regexp 1 whitespace-tab t)))
       ,@(when (memq 'trailing whitespace-active-style)
           ;; Show trailing blanks.
           `((,#'whitespace-trailing-regexp 1 whitespace-trailing t)))
       ,@(when (or (memq 'lines      whitespace-active-style)
                   (memq 'lines-tail whitespace-active-style))
           ;; Show "long" lines.
           `((,(let ((line-column (or whitespace-line-column fill-column)))
                 (format
                  "^\\([^\t\n]\\{%s\\}\\|[^\t\n]\\{0,%s\\}\t\\)\\{%d\\}%s\\(.+\\)$"
                  whitespace-tab-width
                  (1- whitespace-tab-width)
                  (/ line-column whitespace-tab-width)
                  (let ((rem (% line-column whitespace-tab-width)))
                    (if (zerop rem)
                        ""
                      (format ".\\{%d\\}" rem)))))
              ,(if (memq 'lines whitespace-active-style)
                   0                    ; whole line
                 2)                     ; line tail
              whitespace-line prepend)))
       ,@(when (or (memq 'space-before-tab whitespace-active-style)
                   (memq 'space-before-tab::tab whitespace-active-style)
                   (memq 'space-before-tab::space whitespace-active-style))
           `((,whitespace-space-before-tab-regexp
              ,(cond
                ((memq 'space-before-tab whitespace-active-style)
                 ;; Show SPACEs before TAB (indent-tabs-mode).
                 1) ;; 2019 fixme:  (if whitespace-indent-tabs-mode 1 2))
                ((memq 'space-before-tab::tab whitespace-active-style)
                 1)
                ((memq 'space-before-tab::space whitespace-active-style)
                 2))
              whitespace-space-before-tab t)))
       ,@(when (or (memq 'indentation whitespace-active-style)
                   (memq 'indentation::tab whitespace-active-style)
                   ;;  mmc:
                   ;;(memq 'indentation::space whitespace-active-style)
                   )
           `((,(cond
                ((memq 'indentation whitespace-active-style)
                 ;; Show indentation SPACEs (indent-tabs-mode).
                 (whitespace-indentation-regexp))
                ((memq 'indentation::tab whitespace-active-style)
                 ;; Show indentation SPACEs (SPACEs).
                 (whitespace-indentation-regexp 'tab))
                ;; mmc:
                (nil ; (memq 'indentation::space whitespace-active-style)
                 ;; Show indentation SPACEs (TABs).
                 (whitespace-indentation-regexp 'space)))
              1 whitespace-indentation t)))
       ,@(when (memq 'big-indent whitespace-active-style)
           ;; Show big indentation.
           `((,whitespace-big-indent-regexp 1 'whitespace-big-indent t)))
       ,@(when (memq 'empty whitespace-active-style)
           ;; Show empty lines at beginning of buffer.
           `((,#'whitespace-empty-at-bob-regexp
              1 whitespace-empty t)
             ;; Show empty lines at end of buffer.
             (,#'whitespace-empty-at-eob-regexp
              1 whitespace-empty t)))
       ,@(when (or (memq 'space-after-tab whitespace-active-style)
                   (memq 'space-after-tab::tab whitespace-active-style)
                   (memq 'space-after-tab::space whitespace-active-style))
           `((,(cond
                ((memq 'space-after-tab whitespace-active-style)
                 ;; Show SPACEs after TAB (indent-tabs-mode).
                 (whitespace-space-after-tab-regexp))
                ((memq 'space-after-tab::tab whitespace-active-style)
                 ;; Show SPACEs after TAB (SPACEs).
                 (whitespace-space-after-tab-regexp 'tab))
                ((memq 'space-after-tab::space whitespace-active-style)
                 ;; Show SPACEs after TAB (TABs).
                 (whitespace-space-after-tab-regexp 'space)))
              1 whitespace-space-after-tab t)))))
    (font-lock-add-keywords nil whitespace-font-lock-keywords t)
    (font-lock-flush)))

;; is this some "region" map?
(global-set-key (kbd "\C-x r W") 'whitespace-cleanup-region)
(define-key my-global-keymap "$" 'whitespace-cleanup)

;; fails in:
;; GNU Emacs 24.5.1 (x86_64-pc-linux-gnu, GTK+ Version 3.22.5) of 2017-01-01 on binet, modified by Debian
;; (void-function font-lock-flush)
(global-whitespace-mode 1)


(setq show-trailing-whitespace t)
(setq-default show-trailing-whitespace t)
;; use M-x whitespace-cleanup-region
;;        xxx

(defun toggle-indent-tabs-mode ()
  "Switch `indent-tabs-mode' inside the buffer"
  (interactive)
  (let ((mode major-mode)
        (mode-value (not indent-tabs-mode)))
    (funcall mode)
    ;; this will reset it!
    (setq indent-tabs-mode mode-value)
    (when t                             ;nil
      (font-lock-mode -1)
      (whitespace-mode -1)              ; (call-interactively
      (whitespace-mode t)
      (font-lock-mode 1))))

(provide 'mmc-whitespace)
