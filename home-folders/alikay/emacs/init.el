;; -*- lexical-binding: nil; -*- 

;; -- Initalize Package Sources --
(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
			 ("org" . "https://orgmode.org/elpa/")
			 ("elpa" . "https://elpa.gnu.org/packages/")
			 ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(if (not package--initialized)
    (package-initialize))

(unless package-archive-contents
  (package-refresh-contents))
(unless (package-installed-p 'use-package)
   (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)
;; -- Basic Setup --
(tool-bar-mode -1) ; Hide the toolbar
(menu-bar-mode -1) ; Show the menubar (File, Edit, etc...)
(scroll-bar-mode -1)
;(tab-bar-mode 1) ; Show tabs bar at the top
;(setq tab-bar-show 1) ; Only show tabs when > 1 tab is open
(setq inhibit-startup-message t) ; Hide the splash screen
(setq visible-bell t) ; Flash the top and bottom of the screen when the bell would ring
(setq echo-keystrokes 0.01) ; Show keystrokes in the bottom immediatly
(setq-default cursor-type 'bar) ; Make the cursor a bar instead of a block
(setq sentence-end-double-space nil) ; Prevent adding two spaces after periods
(setq delete-by-moving-to-trash t) ; Delete moves to trash instead of deleting
;(pixel-scroll-precision-mode 1) ; Make scrolling pixel based instead of character based
(setq-default cursor-in-non-selected-windows nil) ; Don't draw cursors in non selected windows
(setq highlight-nonselected-windows nil) ; Don't do selection highlighting in non focused windows
(global-goto-address-mode) ; Make URL's links
(setq word-wrap t)
(setq wrap-prefix (make-string 30 ?\s))
(fset 'yes-or-no-p 'y-or-n-p)  ;; Ask for y/n instead of yes/no
(electric-pair-mode 1) ; Add closing delimiters when the opening ones are typed

(global-set-key (kbd "<escape>") 'keyboard-escape-quit) ; Make escape quit minibuffer prompts

; I don't want to view these buffers when switching left and right!
(setq skippable-buffers '("*Messages*" "*Backtrace*" "*Async-native-compile-log*" "*lsp-log*" "*omnisharp*" "*omnisharp::stderr*" "*css-ls*" "*css-ls::stderr*" "*html-ls::stderr*" "*html-ls*" "magit-diff:\\(.*\\)" "magit-process:\\(.*\\)" "*Compile-Log*" "*envrc-direnv - \\(.*\\)*" "*rust-analyzer*" "*rust-analyzer::stderr*" "*pylsp*" "*pylsp::stderr*"))
(defun member-by-regex (target regex-list)
  (let (value)
    (dolist (regex regex-list value)
      (when (string-match regex target)
	(setq value t)))))
(defun change-buffer-with-skips (change-buffer)
  (interactive)
  (funcall change-buffer)
  (while (member-by-regex (buffer-name) skippable-buffers)
    (funcall change-buffer)))
(defun next-buffer-with-skips ()
  (interactive)
  (change-buffer-with-skips 'next-buffer))
(defun previous-buffer-with-skips ()
  (interactive)
  (change-buffer-with-skips 'previous-buffer))

(global-set-key (kbd "C-;") 'previous-buffer-with-skips)
(global-set-key (kbd "C-'") 'next-buffer-with-skips)

; Make frames have transparent backgrounds - pretty!
; (set-frame-parameter (selected-frame) 'alpha-background 90)
; (add-to-list 'default-frame-alist '(alpha-background 90 90))

; Line Numbers
; (column-number-mode)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)
(dolist (mode '(org-mode-hook ; Don't display line numbers in the following modes
		term-mode-hook
		shell-mode-hook
		eshell-mode-hook
		eat-mode-hook
		help-mode-hook))
  (add-hook mode (lambda() (display-line-numbers-mode 0))))

; Prevent filesystem clutter
(setq
 make-backup-files nil
 auto-save-default nil
 create-lockfiles nil)

; Make scripts executable automatically
(add-hook 'after-save-hook
	  'executable-make-buffer-file-executable-if-script-p)

; Direnv Integration
; Must be early in the file so that it is at the *start* of the init hooks: this makes it run first (and ensures dependancies are in the environment when lsp-mode and others are started)
(use-package envrc
  :hook (after-init . envrc-global-mode))

; Dired setup
(setq
 dired-create-destination-dirs 'ask
 dired-kill-when-opening-new-dired-buffer t ; Don't open each directory in a new buffer
 dired-do-revert-buffer t)
(add-hook 'dired-mode-hook
 (lambda ()
  (define-key dired-mode-map [mouse-2] 'dired-mouse-find-file) ; Don't open folders in new windows when clicking in dired
 ))


;Improved window navigation
(use-package windmove
  :bind*
  (("M-<left>" . windmove-left)
   ("M-<right>" . windmove-right)
   ("M-<up>" . windmove-up)
   ("M-<down>" . windmove-down))
  :config
  (setq windmove-wrap-around t))

; Set font
(set-face-attribute 'default nil
		    :family "Space Mono"
		    :height 120
		    :weight 'normal
		    :width 'normal)

;; -- Packages --
;(use-package gruvbox-theme
;  :ensure t
;  :config
					;  (load-theme 'gruvbox t))

(use-package doom-themes
  :config
  (let ((chosen-theme 'doom-moonlight))
    (doom-themes-visual-bell-config)
    (doom-themes-org-config)
    (setq doom-challenger-deep-brighter-comments t
          doom-challenger-deep-brighter-modeline t
          doom-rouge-brighter-comments t
          doom-ir-black-brighter-comments t
          modus-themes-org-blocks 'gray-background
          doom-dark+-blue-modeline nil)
    (load-theme chosen-theme t)))

(use-package rainbow-delimiters ; Rainbow brackets
  :hook (prog-mode . rainbow-delimiters-mode))

(use-package auto-dim-other-buffers
  :config (auto-dim-other-buffers-mode t))

(use-package which-key ; Show kbd shortcuts when in the middle of a shortcut
  :init (which-key-mode)
  :diminish which-key-mode
  :config
  (setq which-key-idle-delay 2))

(use-package multiple-cursors)
(global-unset-key (kbd "M-<down-mouse-1>"))
(global-set-key (kbd "M-<mouse-1>") 'mc/add-cursor-on-click)

(use-package nix-ts-mode ; Major mode for editing .nix files
  :mode "\\.nix\\'")

(use-package kdl-mode ; Major mode for editing .kdl files
  :mode "\\.kdl\\'")

(use-package rust-ts-mode
  :mode "\\.rs\\'")

; eat for using TUI's in eshell
(use-package eat
  :config
  (eat-eshell-mode)
  (setq eshell-visual-commands '()))

; LSP Support
(use-package lsp-mode
  :init
  ;; set prefix for lsp-command-keymap (few alternatives - "C-l", "C-c l")
  (setq lsp-keymap-prefix "C-c l")
  :hook (
         (bash-ts-mode . lsp)
	 (c-mode . lsp)
	 (c++-mode . lsp)
	 (css-mode . lsp)
	 (csharp-mode . lsp)
	 (html-mode . lsp)
	 (js-mode . lsp)
	 (python-mode . lsp)
	 (rust-ts-mode . lsp)
	 ;(nix-ts-mode . lsp) ; Disabled because nix eval uses 10gb of memory and then coredumps
	 
         ;; if you want which-key integration
         (lsp-mode . lsp-enable-which-key-integration))
  :commands lsp)

(use-package lsp-ui
  :commands lsp-ui-mode
  :config
  (setq lsp-ui-sideline-show-diagnostics nil)
  (setq lsp-ui-doc-show-with-cursor t))

(use-package company
  :hook ((after-init-hook . global-company-mode))
  :bind (("C-." . company-complete)))

(setq read-process-output-max (* 4 1024 1024)) ; Allow LSP to read a sensible amount of data
(setq gc-cons-threshold 100000000)

(use-package flyspell
  :config
  (add-to-list 'auto-mode-alist '("\\.md\\'" . flyspell-mode)))

(use-package flycheck
  :config
  (global-flycheck-annotate-mode t) ; Inline error diagnostics
)

; Automatically activate yaml mode when editing a yaml file (dunno why this doesn't happen automatically \(o.o)/
(add-to-list 'auto-mode-alist '("\\.ya?ml\\'" . yaml-ts-mode))

(use-package doom-modeline ; Fancy modeline
  :init (doom-modeline-mode 1))

; Projectile
(use-package projectile
  :diminish projectile-mode
  :config (projectile-mode)
  :custom ((projectile-completion-system 'ivy))
  :bind-keymap
  ("C-c p" . projectile-command-map)
  :bind (("C-p" . 'projectile-find-file) ; Make C-p find files (i will never use this for moving lines lol)
         ("C-S-f" . 'projectile-search-regexp-review)
	 ("C-S-s" . 'projectile-search-regexp-review))
  :init
  ;(when (file-directory-p "~/Projects/Code")
  ;  (setq projectile-project-search-path '("~/Projects/Code")))
  (setq projectile-switch-project-action #'projectile-dired))
(use-package counsel-projectile
  :config (counsel-projectile-mode))

; Magit
(use-package magit
   :bind (("C-x g" . magit)))

; Counsel
(use-package counsel
  :bind (("M-x" . counsel-M-x)
	 ("C-x b" . counsel-ibuffer)
	 ("C-x C-f" . counsel-find-file)
	 :map minibuffer-local-map
	 ("C-r" . 'counsel-minibuffer-history))
  :config
  (setq ivy-initial-inputs-alist nil))

;; Use `nerd-icons' as Dirvish's icon backend
(use-package nerd-icons)

; Dirvish
(use-package dirvish
  :config
  (dirvish-override-dired-mode t)
  (setq dirvish-attributes
      (append
       ;; The order of these attributes is insignificant, they are always
       ;; displayed in the same position.
       '(vc-state subtree-state nerd-icons collapse)
       ;; Other attributes are displayed in the order they appear in this list.
       '(git-msg file-modes file-time file-size)))
  ;; open large directory (over 20000 files) asynchronously with `fd' command
  (setq dirvish-large-directory-threshold 20000)
  (setq dired-mouse-drag-files t)
  (setq mouse-drag-and-drop-region-cross-program t)

  :bind (("C-c e" . dirvish-side)
	 :map dirvish-mode-map
	      ("<left>"  . dired-up-directory)
	      ("<right>" . dired-find-file)))
  
; Beacon
;; (use-package beacon
;;   :init (beacon-mode 1)
;;   :config
;;   (setq beacon-color "#ea9a97"))

; Ivy completion
(use-package ivy
  :init (ivy-mode 1)
  :diminish
  :bind (("C-s" . swiper)
	 :map ivy-minibuffer-map
	 ("TAB" . ivy-alt-done)
	 ("C-l" . ivy-alt-done)
	 ("C-j" . ivy-next-line)
	 ("C-k" . ivy-previous-line)
	 :map ivy-switch-buffer-map
	 ("C-k" . ivy-previous-line)
	 ("C-l" . ivy-done)
	 ("C-d" . ivy-switch-buffer-kill)
	 :map ivy-reverse-i-search-map
	 ("C-k" . ivy-previous-line)
	 ("C-d" . ivy-reverse-i-search-kill)))

;; Make the last used command be the first-one
(use-package ivy-prescient
  :init
  (ivy-prescient-mode 1)
  (prescient-persist-mode 1))

(use-package ivy-rich
  :init (ivy-rich-mode 1))

; Delete selections when typing instead of just unselecting
(use-package delsel
  :config
  (delete-selection-mode 1))

; Swiper search
(use-package swiper
  :config
  (global-set-key (kbd "C-s") 'swiper))

; Fancy startup screen
(use-package dashboard
  :config
  (dashboard-setup-startup-hook)
  :init
  (setq dashboard-startupify-list '(;dashboard-insert-banner
                                  dashboard-insert-newline
                                  ;dashboard-insert-banner-title
                                  dashboard-insert-newline
                                  dashboard-insert-navigator
                                  dashboard-insert-newline
                                  dashboard-insert-init-info
                                  dashboard-insert-items
                                  dashboard-insert-newline))
                                  ;dashboard-insert-footer))
  (setq dashboard-items '((recents   . 10)
                          ;(bookmarks . 5)
                          (projects  . 10)
                          (agenda    . 5)))
                          ;(registers . 5)))
  (setq dashboard-startup-banner 'logo)
  (setq dashboard-projects-backend 'projectile)
  (setq dashboard-center-content t)
  (setq dashboard-banner-logo-title "Welcome to Emacs Dashboard"))

; Configure lsp-booster (copied from https://github.com/blahgeek/emacs-lsp-booster)
;; (defun lsp-booster--advice-json-parse (old-fn &rest args)
;;   "Try to parse bytecode instead of json."
;;   (or
;;    (when (equal (following-char) ?#)
;;      (let ((bytecode (read (current-buffer))))
;;        (when (byte-code-function-p bytecode)
;;          (funcall bytecode))))
;;    (apply old-fn args)))
;; (advice-add (if (progn (require 'json)
;;                        (fboundp 'json-parse-buffer))
;;                 'json-parse-buffer
;;               'json-read)
;;             :around
;;             #'lsp-booster--advice-json-parse)

;; (defun lsp-booster--advice-final-command (old-fn cmd &optional test?)
;;   "Prepend emacs-lsp-booster command to lsp CMD."
;;   (let ((orig-result (funcall old-fn cmd test?)))
;;     (if (and (not test?)                             ;; for check lsp-server-present?
;;              (not (file-remote-p default-directory)) ;; see lsp-resolve-final-command, it would add extra shell wrapper
;;              lsp-use-plists
;;              (not (functionp 'json-rpc-connection))  ;; native json-rpc
;;              (executable-find "emacs-lsp-booster"))
;;         (progn
;;           (when-let ((command-from-exec-path (executable-find (car orig-result))))  ;; resolve command from exec-path (in case not found in $PATH)
;;             (setcar orig-result command-from-exec-path))
;;           (message "Using emacs-lsp-booster for %s!" orig-result)
;;           (cons "emacs-lsp-booster" orig-result))
;;       orig-result)))
;; (advice-add 'lsp-resolve-final-command :around #'lsp-booster--advice-final-command)

;; -- Custom --
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("f1e8339b04aef8f145dd4782d03499d9d716fdc0361319411ac2efc603249326"
     "d80952c58cf1b06d936b1392c38230b74ae1a2a6729594770762dc0779ac66b7"
     default))
 '(mouse-wheel-progressive-speed nil)
 '(mouse-wheel-scroll-amount
   '(5 ((shift) . hscroll) ((meta)) ((control meta) . global-text-scale)
       ((control) . text-scale)))
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(auto-dim-other-buffers ((t (:background "#141424")))))
