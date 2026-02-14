;; UI - remove everything
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(tooltip-mode -1)
(set-fringe-mode 0)
(setq inhibit-startup-screen t)
(setq use-dialog-box nil)

;; Custom dark theme - pure #1b1b1b everywhere
(custom-set-faces
 '(default ((t (:background "#1b1b1b" :foreground "#e0e0e0"))))
 '(fringe ((t (:background "#1b1b1b"))))
 '(mode-line ((t (:background "#2b2b2b" :foreground "#e0e0e0" :box nil))))
 '(mode-line-inactive ((t (:background "#1b1b1b" :foreground "#666666" :box nil))))
 '(minibuffer-prompt ((t (:foreground "#82aaff"))))
 '(region ((t (:background "#3b3b3b"))))
 '(vertical-border ((t (:foreground "#2b2b2b"))))
 '(line-number ((t (:background "#1b1b1b" :foreground "#555555"))))
 '(line-number-current-line ((t (:background "#1b1b1b" :foreground "#e0e0e0"))))
 '(header-line ((t (:background "#1b1b1b"))))
 '(tab-bar ((t (:background "#1b1b1b"))))
 '(tab-bar-tab ((t (:background "#2b2b2b"))))
 '(tab-bar-tab-inactive ((t (:background "#1b1b1b")))))

;; vterm same background
(add-hook 'vterm-mode-hook
  (lambda () (face-remap-add-relative 'default :background "#1b1b1b")))
(setq vterm-kill-buffer-on-exit t)
(defun my/vterm-exit-hook ()
  (when (= 1 (length (window-list)))
    (delete-frame)))
(add-hook ''vterm-exit-functions
	  (lambda (&rest _) (run-at-time 0.1 nil #'/my/vterm-exit-hook)))

;; Minimal mode-line
(setq-default mode-line-format
  '(" %e " (:eval (buffer-name)) " %l:%c %* "))

;; Font
(set-fontset-font t 'han "Noto Sans CJK SC")

;; Line numbers in code
(add-hook 'prog-mode-hook 'display-line-numbers-mode)

;; No backup/autosave clutter
(setq make-backup-files nil)
(setq auto-save-default nil)

;; Org
(setq org-src-fontify-natively t
      org-src-tab-acts-natively t
      org-edit-src-content-indentation 0)

;; Terminal
(when (require 'vterm nil t)
  (global-set-key (kbd "C-c t") (lambda ()
				  (interactive)
				  (vterm t))))

;; Git
(when (require 'magit nil t)
  (global-set-key (kbd "C-x g") 'magit-status))

;; Completion
(when (require 'vertico nil t)
  (vertico-mode))

(when (require 'orderless nil t)
  (setq completion-styles '(orderless basic)))

(when (require 'marginalia nil t)
  (marginalia-mode))

;; Show available keys
(when (require 'which-key nil t)
  (which-key-mode))

;; Disable mouse
(dolist (event '(mouse-1 mouse-2 mouse-3
                down-mouse-1 down-mouse-2 down-mouse-3
                drag-mouse-1 drag-mouse-2 drag-mouse-3))
  (global-unset-key (vector event)))
(setq mouse-wheel-mode nil)
