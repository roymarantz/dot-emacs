;;; org-mode
;(add-to-list 'package-archives   moved above
;	     '("org" . "http://orgmode.olg/elpa") t)
(setq org-list-allow-alphabetical t)
(setq org-todo-keywords
      '((sequence "TODO" "ACTIVE" "PAUSED" "|" "DONE" "CANCELED")))
(setq org-todo-keyword-faces
      '(("TODO" . org-warning)
	("ACTIVE" . "Green")
	("PAUSED" . "Orange")
	("CANCELED" . (:foreground "Blue" :weight bold))))
;; (require 'epa-file)
;; (epa-file-enable)
;; ;; don't prompt for passphrase always
;; (setq epa-file-cache-passphrase-for-symmetric-encryption t)

;;; for org-capture
(require 'server)
(unless (server-running-p)
  (server-start))

(require 'seq)
(require 'org)
(require 'org-capture)
(require 'org-protocol)
;;(featurep 'org-protocol)

;; (defun my/org-capture-current-buffer ()
;;   "Return the current buffer and point as an Org capture target."
;;   (list (current-buffer) (point)))

(defun my/org-capture-in-previous-org-buffer ()
  "Capture at point in the most recently used Org buffer."
  (let ((buffer
         (seq-find
          (lambda (buf)
            (and (buffer-live-p buf)
                 (with-current-buffer buf
                   (derived-mode-p 'org-mode))))
          (buffer-list))))
    (unless buffer
      (user-error "No other live Org buffer found"))
    (set-buffer buffer)
    (point)))

(defun my/org-url-fragment ()
  "Return the fragment portion of the captured URL."
  (let ((url (plist-get org-capture-plist :link)))
    (when (and url
               (string-match "#\\(.*\\)$" url))
      (url-unhex-string (match-string 1 url)))))

(defun my/org-url-fragment ()
  "Return the URL fragment, or an empty string."
  (let ((url (plist-get org-capture-plist :link)))
    (if (and url (string-match "#\\(.*\\)$" url))
        (url-unhex-string (match-string 1 url))
      "")))

(setq org-capture-templates
      '(("w" "Plain note" plain
         (function my/org-capture-in-previous-org-buffer)
	 "%a %i%?")
	("x" "Checkbox item" checkitem
         (function my/org-capture-in-previous-org-buffer)
         "- [ ] %(my/org-url-fragment)%?\n%A\n%i"
	 :empty-lines-after 1)
	("i" "Item" item
         (function my/org-capture-in-previous-org-buffer)
         "- %(my/org-url-fragment)%?\n%A\n%i"
	 :empty-lines 1)
	))
