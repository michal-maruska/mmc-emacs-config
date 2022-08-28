;; rmail
;;; The servers/methods:
(require 'gnus)

;;; i don't like the flickering:
(defun gnus-recenter (&optional n)
  "Center point in window and redisplay frame.
Also do horizontal recentering."
  (interactive "P")
  (when (and
         (boundp 'gnus-auto-center-summary)
         gnus-auto-center-summary
         (not (eq gnus-auto-center-summary 'vertical)))
    (gnus-horizontal-recenter))
  ;; mmc:
  (my-recenter n))




(require 'mailcap)
;; /usr/share/emacs/site-lisp/ognus/gnus-agent.el

;; uncompface

(setq gnus-select-method
      ;;      '(nntp "news.online.no")

      ;; news.linuxfromscratch.org
      ;;      '(nnspool "/disk2/slrnpull/")
      ;;      '(nntp "news.edu.sollentuna.se")


      ;;      '(nntp "news.sourceforge.org")
      ;;      '(nntp "news.deja.com")
      ;;      '(nntp "news.postgresql.org")


      ;;'(nntp "news.tin.it")
      ;;'(nntp "edu.technion.ac.il")
      ;;(nntp "bastion.laufenberg.com")
      ;; afpa01.gulliver.fr
      ;; NO infosun2.rus.uni-stuttgart.de.  news.monad.net  p5.karlsruhe.netsurf.de newsfeed.pnl.gov
      ;;' (nntp "news.dyndns.org")

      ;; IN-EXISTANT:
      ;;      '(nntp "cine88.cineca.it")
      ;;      '(nntp "genes.icgeb.trieste.it")
      ;;      '(nntp "news.uni-stuttgart.de")
      ;;      '(nntp "cma.cma.fr")
      ;;      '(nntp "nordita.dk")
      ;;>>>>>      '(nntp "VSB.CZ")

      ;;      '(nntp "news.worldonline.nl")
      ;;      '(nntp "nntp.gmd.de")


      ;;      '(nntp "news.informatik.uni-bremen.de")

      ;;      '(nntp "")
      ;;      '(nntp "")
      ;;      '(nntp "")
      ;;      '(nntp "")

      ;;      '(nntp "news.cs.tu-berlin.de")
      ;;      '(nntp "news.iol.it")
      ;;     '(nntp "news.tiscali.it")
      ;;      '(nntp "news.infostrada.it")


      (cond ((string= user-login-name "mmc")
             '(nnmh "private" (nnmh-directory "~/mail/")))
            ('t
             ;;'(nnmh "private" (nnmh-directory "~/Mail/")) ;/var/spool/slrnpull/news/
             ;;'(nnbabyl "private" (nnbabyl-mbox-file "~/rmail/RMAIL")
             ;; (nnbabyl-get-new-mail nil))
             '(nnmh "private" (nnmh-directory "~/Mail/")))))

; message-header-name-face

;; news.infostrada.it!nntp.infostrada.it!xmission!hammer.uoregon.edu!\
;; logbridge.uoregon.edu!newsfeed.berkeley.edu!ucberkeley!news.ucsc.edu!smiths



;(require 'message)

;;; `variables':
(setq
 ;; gnus-use-dribble-file 't
 ;; gnus-dribble-directory


;;; active file:
 ;; gnus-read-active-file


;;; server buffer

;;; group buffer
 ;; gnus-group-mode-line-format
 gnus-group-line-format "%M%S%p%P%5y/%5t: %(%g%)%l\n" ; ? P
 ;; M ... only marked
 ;; S ... subscrbed?
 ;; p ... process mark
 ;; P ... indentation
 ;; 5y ... # of read, unticketd, non-dormant
 ;; t ... total #


 gnus-face-5 'gnus-face-5
 gnus-treat-display-xface 'head

;;; `summary'
 gnus-extra-headers '(To Newsgroups)
 ;; nnmail-extra-headers gnus-extra-headers

 gnus-ignored-from-addresses
 (regexp-opt '("mmc@linux3.maruska.tin.it (Michal Maru‚¹ka)"))
 ;; "\\(mmc@\\(linux3\\.maruska\\.tin\\.it\\|maruska\\.dyndns\\.org\\)\\|Michal Maru‚¹ka\\)"
 gnus-summary-line-format   "%U%R%z%5{%d%}%I%( %[%4L: %-20,20f%]%) %s\n"
 ;;"%U%R%z%I%(%[%4L: %-20,20f%]%) %s\n")
                                        ;gnus-summary-highlight
                                        ;gnus-summary-normal-unread-face
 gnus-auto-select-first 'almost-quitly
 gnus-auto-select-same 't


 gnus-treat-buttonize 't		;100000 head

 gnus-treat-fill-article 't

;;; mime:
 ;; gnus-show-mime-method
 ;; gnus-show-mime
 ;; gnus-strict-mime
                                        ;gnus-summary-toggle-display-buttonized

;;; general:
 gnus-message-archive-group "archive"
 gnus-message-archive-method '(nnmh "archive"
                                    (nnmh-directory "~/Mail/archive/new/")
                                    ;; nnmh-get-new-mail
                                    (nnmh-be-safe nil)
                                    )
 ;; '(nnfolder "archive"
 ;;             (nnfolder-directory   "~/Mail/archive")
 ;;             (nnfolder-active-file "~/Mail/archive/active")
 ;;                                         (nnfolder-get-new-mail nil)
 ;;                                         (nnfolder-inhibit-expiry t))

 gnus-keep-backlog  100
 ;; gnus-default-subscribed-newsgroups nil
 gnus-large-newsgroup  30000
 )

;; (setq gnus-unbuttonized-mime-types nil)
;; (setq gnus-mime-display-multipart-related-as-mixed t)

(setq mm-discouraged-alternatives '("text/html" "text/richtext"))
; (setq gnus-keep-backlog  0)
;(prin1 gnus-group-highlight)
;(setq gc-cons-threshold 3500000)

; gnus-article-decode-hook
'(add-hook 'gnus-article-decode-hook
          'article-de-quoted-printable)
;;; handy functions/commands:
(defun my-gnus-edit-subject ()
  ""
  (interactive)
  (call-interactively 'gnus-summary-edit-article)
  ;; ???
  (set-buffer gnus-article-buffer)
  (goto-char (point-min))
  ;; go to subject:
  (let ((isearch-case-fold-search 't)
        (case-fold-search 't))
    (search-forward-regexp "^subject:"))
  (end-of-line))

(defun gnus-renumber-article-buffer ()
  "make the current (but on another frame) article buffer, irrelevant to gnus"
  (interactive)
  (with-current-buffer gnus-article-buffer
    ;"*Article*"
    (rename-uniquely)))

(defmacro try-and-protect-buffer (body)
  `(let ((buffer (current-buffer))
         (unwind-protect
             (save-excursion
               ,@body
               (setq ok 't))
           (unless ok
             (switch-to-buffer buffer))))))

(defun gnus-loaded-p ()
  ""
  (let* ((name "*Group*")
         (buffer (get-buffer name)))
    (and (bufferp buffer)
         (buffer-live-p buffer))))

(defun gnus-group-jump-to-group-select (prefix)
  "select interactively a (new) group and show it. As a hint,
display the *Groups* buffer, for the duration of gnus-group-jump-to-group"
  (interactive "P")
  (if (or
       (not (gnus-loaded-p))
       (not (functionp 'gnus-group-jump-to-group)))
      (gnus)
    (let ((buffer (current-buffer)) ;(w (window-configuration-to-register
          (ok nil))
      (unwind-protect
          (save-excursion ;(save-window-excursion
            (switch-to-buffer "*Group*")
            (call-interactively 'gnus-group-jump-to-group)
            (gnus-group-select-group prefix)
            (setq ok 't))
        (unless ok
          (switch-to-buffer buffer))))))



(defun test-gnus(prefix)
  (interactive "P")
  (switch-to-buffer-other-window "*Group*")
  (call-interactively 'gnus-group-jump-to-group)
  (switch-to-buffer "*Group*")
  (gnus-group-select-group prefix))


(when nil
  (define-key gnus-summary-mode-map
    ;;[(meta ? )]
    [(meta ?\ )]
    'gnus-summary-limit-map)

  (lookup-key gnus-summary-mode-map
              ;"\M- "
              ;"/"
              [(control ?c)]; "\c-c"
              )
  ;gnus-summary-backend-map
  )

(if running-xemacs
    (progn
     (define-key gnus-summary-mode-map [(meta ?P)]  'gnus-summary-prev-thread) ;top
     (define-key gnus-summary-mode-map [(meta ?N)]  'gnus-summary-next-thread)
     )
    (progn
     (define-key gnus-summary-mode-map [(meta shift ?p)]  'gnus-summary-prev-thread) ;top
     (define-key gnus-summary-mode-map [(meta shift ?n)]  'gnus-summary-next-thread)
     )
  )




;;; `load-after'
(eval-after-load "gnus"
  (lambda ()
    (mapcar
     (lambda (item)
       (substitute-key [delete] "\C-d" item)
       (substitute-key "/" "\M- " item))

      (delete nil
              (list
               gnus-summary-mode-map
               (if (boundp 'gnus-summary-limit-map)
                   gnus-summary-limit-map)
               (if (boundp 'gnus-summary-backend-map)
                   gnus-summary-backend-map)
               )))
    (define-key gnus-summary-mode-map [(control ?c) ?e] 'my-gnus-edit-subject)
    ))

;; should be a macro


(global-set-key [(alt ?g)] 'gnus-group-jump-to-group-select)


;(substitute-key [delete] "\C-d" gnus-summary-backend-map)
;(lookup-key gnus-summary-backend-map [delete])

(add-hook 'gnus-group-mode-hook
          'gnus-topic-mode)


;;;  `Hooks'
(defun my-gnus-article-hook ()
  ""
  (gnus-article-hide-signature)
  (setq fill-column 80); was 130
  )
;; gnus-article-mode-hook
(add-hook 'gnus-article-mode-hook
          'my-gnus-article-hook)


;;; MIME: (from the manual)
(defun my-save-all-jpeg-parts (handle)
  (when (equal (car (mm-handle-type handle)) "image/jpeg")
    (with-temp-buffer
      (insert (mm-get-part handle))
      (write-region (point-min) (point-max)
                    (read-file-name "Save jpeg to: ")))))


(setq gnus-article-mime-part-function nil
                                        ;'my-save-all-jpeg-parts
      )

(when nil
  (add-hook 'gnus-article-mode-hook	;gnus-article-mode-hook
                                        ;'ffap-gnus-hook)
            'my-gnus-article-hook)
  (remove-hook
   'gnus-article-mode-hook
                                        ;'ffap-gnus-hook)
   'my-gnus-article-hook)
                                        ; (setq gnus-article-mode-hook nil)
  )

;; (setq gnus-summary-mode-hook (cdr gnus-summary-mode-hook))


;;; keymaps
;(load "gnus-sum")
(eval-after-load "gnus-sum"
'(progn
   ;; there was:  read-digest-group ??  gnus-summary-enter-digest-group
   (define-key gnus-summary-mode-map [(control ?d)] 'gnus-summary-delete-article)

   (define-key gnus-summary-mode-map [(control ?c) ?>] (lookup-key gnus-summary-mode-map "Bm"))
   (define-key gnus-summary-mode-map [(control ?c) ?.] 'gnus-renumber-article-buffer)

   (define-key gnus-group-mode-map "f"
     (lookup-key gnus-group-mode-map [(control ?m)]))
                                        ;(when nil

   (when (facep 'gnus-summary-normal-ticked-face)
     (set-face-foreground 'gnus-summary-normal-ticked-face "yellow1"
                                        ;"dark grey"
                          ))
                                        ;"indian red"
   (custom-set-faces
    ;; Your init file should contain only one such instance.
    '(gnus-header-subject-face ((t (:foreground "red1" :weight bold :height 1.2)))))
                                        ; (face-background 'holiday-face)
   (make-face  'gnus-face-5)
   (set-face-background  'gnus-face-5 "chocolate4")
                                        ;(copy-face 'change-log-date-face 'gnus-face-5)		;gnus-face-5
   ))

;; gnus
;(require 'gnus-art)

(eval-after-load "gnus-art"
  '(progn
     (set-face-foreground 'gnus-header-content-face
                          "lawn green"
                          ;;"cyan"
                          )))


;;; secondary:
(setq nnbabyl-mbox-file "~/RMAIL"
      nnbabyl-get-new-mail nil)

;; gnus-article-treat (customize group)
;;

; (setq gnus-treat-fill-article nil)

(custom-set-variables
 '(gnus-treat-fill-article nil)
 ;; XEMACS
; '(gnus-header-name-face ((((class color) (type x)) (:foreground "tan"))))
 ;'(gnus-header-subject-face ((((class color) (type x)) (:foreground "pink"))))
 ;'(gnus-header-from-face ((((class color) (type x)) (:foreground "seagreen1"))))
 ;'(gnus-header-content-face ((((class color) (type x)) (:italic t :foreground "burlywood1"))))
 ;'(gnus-summary-selected-face ((t (:bold t))))
; '(gnus-summary-selected-face nil)
 )




(eval-after-load "gnus-art"
  '(mapcar
    (lambda (key)
      (define-key key "t" 'gnus-mime-view-part-as-type-text))
    (list gnus-article-mode-map
          gnus-mime-button-map)))

(define-key gnus-article-mode-map "y" 'my-gnus-edit-subject)


(defun gnus-mime-view-part-as-type-text ()
  "intended for form data: application/octet-stream"
  (interactive)
  (gnus-mime-view-part-as-type "text"))




;;; from other sources:
(when nil
  (custom-set-variables
   '(gnus-default-subscribed-newsgroups
     (quote ("transmeta.sw" "transmeta.general" "transmeta.astro"
             "transmeta.perf" "transmeta.news.csn" "transmeta.emacs.users")))
   '(gnuserv-done-function (lambda (bufname)))
   '(gnus-read-active-file (quote some))
   '(gnus-get-new-news-hook nil)
   '(gnus-summary-selected-face (quote gnus-summary-selected-face))
   '(gnus-after-getting-new-news-hook nil)
   '(gnus-novice-user nil)

   '(gnus-verbose 10)
   '(gnus-article-display-hook
     (quote (gnus-article-hide-boring-headers
             gnus-article-remove-trailing-blank-lines
             gnus-smiley-display
             gnus-article-hide-headers-if-wanted
             gnus-article-hide-boring-headers
             gnus-article-treat-overstrike
             gnus-article-maybe-highlight
             gnus-article-display-x-face)))
   '(gnus-subscribe-newsgroup-method (quote gnus-subscribe-zombies))
   '(gnus-check-bogus-newsgroups t)
   '(gnus-check-new-newsgroups nil)

   '(gnus-save-killed-list t)

   '(display-time-mail-balloon-gnus-group-face ((nil (:foreground "seagreen1"))))
   )
  )

;;;  Experimental:
;(require 'supersede)
(when nil
  (setq gnus-posting-styles '())
  (add-to-list 'gnus-posting-styles
               '((header "supersedes" ".")
                 ("Fcc" "whatever"))))
; gnus-pers.el



;;;  Rmail emulation:   (Beta requested:)

;; keymap:
(defvar gnus-summary-auto-show-mode-map (make-sparse-keymap) "")

;; we need to Quit it intuitively
(let ((map gnus-summary-auto-show-mode-map))
  (define-key map [(control ?x) ?1]
    (lambda ()
      (interactive)
      (gnus-summary-auto-show-mode -1)
      (delete-other-windows)
      )))

;(defvar gnus-auto-show-mode nil "")
;;; not for xemacs:
(unless running-xemacs
  (define-minor-mode
   gnus-summary-auto-show-mode
   "gnus summary: show the article after each command"
   ;; ?
   :init-value nil
   :lighter "Auto"
   :keymap gnus-summary-auto-show-mode-map
   'gnus-summary-auto-show-mode-init)
  (define-key gnus-summary-mode-map [(control ?c) ?2] 'gnus-summary-auto-show-mode)
  )
(when nil
  gnus-thread-ignore-subject
  gnus-simplify-subject-functions
  gnus-summary-gather-exclude-subject
  (setq gnus-summary-thread-gathering-function
        ;gnus-gather-threads-by-subject
        'gnus-gather-threads-by-references)
  )






(defun gnus-summary-auto-show-mode-init ()
  ""
  ;(make-local-variable 'gnus-auto-show-mode)
  ;(setq gnus-auto-show-mode (not gnus-auto-show-mode))
  ;(if gnus-auto-show-mode (setq mode-name
  )


; beta wants it:
(if (string= user-login-name "beta")
    (add-hook 'gnus-summary-mode-hook 'gnus-summary-auto-show-mode))
; (remove-hook 'gnus-summary-mode-hook 'gnus-auto-show-mode)


;post-command-hook


(defvar gnus-reposition-current-article-number nil "")
(defun gnus-reposition-current-article ()
  "show the article, whose header is under point (in the summary buffer)"

  (condition-case error-var		;we have to survive. next time maybe it's better
      (when (and (eq major-mode 'gnus-summary-mode)
                 gnus-summary-auto-show-mode)
        (let ((number (gnus-summary-article-number)))
          (unless (eq number gnus-reposition-current-article-number)
            (setq gnus-reposition-current-article-number number)
            (gnus-summary-show-article))))
    (error 't)))



(define-key gnus-summary-mode-map "f" 'gnus-summary-mail-forward)
; (lookup-key  gnus-summary-mode-map "f") -> gnus-summary-followup



(setq gnus-ignored-from-addresses
        (regexp-opt
         '("mmc@maruska.dyndns"
           "mmc@linux11.maruska.tin.it"
           "com@maruska.dyndns")))


(setq gnus-newsgroup-name "mail")


(setq gnus-single-article-buffer nil)
(require 'mailcap)





;;<delYsid>
(setq gnus-article-date-lapsed-new-header t
      gnus-treat-date-lapsed 'head)

(eval-after-load "mm-decode"
  '(add-to-list 'mm-discouraged-alternatives "text/html"))



;(require 'w3m)

;(gnus-compile)


'(if running-xemacs
    (set-keymap-parent gnus-article-mode-map widget-keymap)
  (keymap-parent gnus-article-mode-map))


'(setq gnus-directory  "~/mail/agent/"
      gnus-agent-directory  "~/mail/agent/"
      gnus-article-save-directory   "~/mail/agent/"
      gnus-cache-directory   "~/mail/agent/"
      gnus-cache-active-file  "~/mail/agent/cache/active"
      gnus-current-score-file  "~/mail/agent/com.SCORE"
      ;gnus-current-startup-file
      gnus-duplicate-file "~/mail/agent/suppression"
      gnus-kill-files-directory
      gnus-predefined-server-alist
      gnus-score-cache
      nndraft-directory
      )
(setq message-subject-trailing-was-query 't)


;;application/x-dia-diagram

(provide 'mmc-gnus)
