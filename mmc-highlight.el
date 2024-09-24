
;; 21 May 01:    i realize that it IS great to have the current line BOLD
(require 'highlight-current-line)
(highlight-current-line-on 't)


;; [05 mag 06]
;; (require 'highline)
;; (copy-face 'bold-italic 'highlight)

;; highline-face (quote highlight-current-line-face)

(defun hl (prefix)
  "PREFIX -> off"
  (interactive "P")
  (if prefix
      (highline-mode-off)
    ;bold-italic   laptop!
    (copy-face 'bold-italic 'highline-face)
    (copy-face 'bold-italic 'highlight-current-line-face)
    (highline-mode-on)))

(defun hl-old (prefix)
  "PREFIX -> off"
  (interactive "P")
  (highlight-current-line-on (not prefix))
  ; (highlight-current-line-on nil)
  ;(face-foreground 'bold-italic)
  ;(face-background 'bold-italic)
  ; face-user-default-spec
  ;(face-b 'bold-italic)
  (if (facep 'bold-italic)
      ;; fixme: i am loosing it, why?!
      (condition-case nil
          (copy-face
           ;;'widget-button-face
           ;; 'bold
           'bold-italic
           'highlight-current-line-face)
        (error 't))))

;;
(copy-face 'bold 'highline-face)
(copy-face 'bold 'highlight-current-line-face)

(copy-face 'bold-italic 'highline-face)
(copy-face 'bold-italic 'highlight-current-line-face)


(defvar highlight-candidate-faces () "")
(setq  highlight-candidate-faces
       (list
       'custom-set-face
       'bold
       'highlight
       'isearch
       ))


;;fixme: face-set-after-frame-default

; after-make-frame-functions
(add-hook
 'after-make-frame-functions
 'highlight-in-frame)


(defun highlight-in-frame (frame)
  ""
  (hl nil))


(defun change-highlight-face (prefix)
  ""
  (interactive "p")
  (message "change-highlight-face")
  (copy-face
   (nth prefix highlight-candidate-faces)
   'highlight-current-line-face))

;;  ctl-x-map [?w] 'mdb-start-search)ne-key
(define-key my-global-keymap "H" 'change-highlight-face)


(call-interactively 'hl)
