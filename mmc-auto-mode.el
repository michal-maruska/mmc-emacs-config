'(setcdr
 (rassoc 'psql-mode auto-mode-alist)
 'sql-mode)

;(add-to-list 'auto-mode-alist '("\\.kahua" . scheme-mode) )    '("\\.acc\\'" . scheme-mode))

;; (define (alist-overwrite-or-append alist diff)
;;   (foreach
;;    (lambda (i)
;;      (if (member i alist)
;;          (aput )
;;        (
;;          )
;;    diff
;;   )

(setq auto-mode-alist
      (append
       ;; BEFORE:
       auto-mode-alist
       ;; AFTER
       '(

         ("\\.kahua" . scheme-mode)

;; fixme: these go after ...
;; everything under etc is very likely "# coments, and simple shell assignements"
         ("\\.zfunc" . sh-mode)              ;
         ("etc" . sh-mode)              ;
         ("/i/" . sh-mode)              ;
         ("etc/profile" . sh-mode)
         ("etc/zsh" . sh-mode)


         ("\\.p?sql$" . psql-mode )
         ("\\.py$" . python-mode )
         ("\\.sed" . awk-mode)
         ("\\.in" . m4-mode)
         ;;;
         ("\\.sawfishrc$" . sawfish-mode)
         ("\\.jl$" . sawfish-mode)
         ("/sawfish/$" . sawfish-mode)
;(add-to-set auto-mode-alist '("\\.l$" . flex-mode))
;(add-to-set! auto-mode-alist '("\\.y$" . bison-mode))
         ("/conf/[^/]*$" . sh-mode)
         (".conf$" . sh-mode)
         ("/home/mmc/configure/.*$" . sh-mode)
         ;("\\.jl" . emacs-lisp-mode)
         ("rc$" . sh-mode)
         ("\\.cfg" . sh-mode)
;;; Last resort: directories:

;;19 May 01  : cannot stand it anymore
;;       ("/perl/" . perl-mode)
;; i need more intelligent
         ("\\.html$" . hm--html-mode)	;XEmacs !!!!
         ;; ??
         ("/tmp/foto/doc/[^/]+/[^/]+/$" . scan-mode)
         ("\\.css\\'" . css-mode)





         ;; tex:
         ("/etc/texmf/" . sh-mode)
         ("\\.tip$" . tex-mode)

;; ??
         ("make\\." . sh-mode)          ; make.conf/global etc...

;; gentoo:
         ("/portage/" . sh-mode)
         ("/s/" . sh-mode)
         ("\\.ebuild$" . sh-mode)


         ("/share/zsh/" . sh-mode)
         ("/zsh/" . sh-mode)
                                        ;("/scheme/" . scheme-mode)
         ("\\.scm$" . scheme-mode)
         ("\\.ss$" . scheme-mode)
         ("\\.stub$" . scheme-mode)


         ("\\.links/bookmarks" . lb-mode)
         ("activity/shell" . sh-mode)
         ("todo" . outline-mode)
         ("crontab" . crontab-mode)
         ("TAGS" . fundamental-mode)
         ("onfigure" . sh-mode)
         ("^/etc/" . sh-mode)
         ("/usr/X11/lib/X11/xkb"  . c-mode)
         ("/lib/X11/config/" . c-mode)


         (".emacs.desktop" . emacs-lisp-mode)
         ("www/embperl/" . cperl-mode)
         ("jscript/.*.js" . java-mode)
         ("\\.js$" . java-mode)
         ("www/perl/" . cperl-mode)
         (".html.\\(en\\|it\\|ru\\|cz\\)$" . html-mode)
         ("/etc/rc.d/" . sh-mode)
         ("MCONFIG" .sh-mode)           ;linux-utils
         ;; perl:
         ("\\.xs" . c-mode)
         ("\\.pg" . sql-mode)
         ("/usr/share/zsh/functions/" . sh-mode)

         (".sawfish/custom" . sawfish-mode)
         ("\\.sawfishrc$"  . sawfish-mode)
         ("\\.jl$"         . sawfish-mode)
         ("\\.sawfish/rc$" . sawfish-mode)


         ;;
         ("etc" . sh-mode)
         ("\\.ebuild$" . sh-mode)
         ("/wiki/" . emacs-wiki-mode)
         )
       (list
        (cons
         "\.ep$"
         (if (string=  (user-login-name) "mmc")
             'cperl-mode
           'html-mode)))
       ))

;; (adelete 'auto-mode-alist "/perl/")

(length auto-mode-alist)
;(setq auto-mode-alist
;      (remove '("/wiki/" . emacs-wiki) auto-mode-alist))




;;;  en/de-coding:

; contents:  auto-coding-regexp-alist
;; filename: auto-coding-alist


(provide 'mmc-auto-mode)
