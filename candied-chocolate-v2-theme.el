(deftheme candied-chocolate-v2
  "Created 2026-03-07. Mathematically transformed from candied-peach-on-purple-theme.
   Source palette: candied-peach-on-purple v2.0 (background #3C1053).
   Target background: #2e1100 (original candied-chocolate dark brown).
   
   Transformation method: HSL (Hue Saturation Lightness) delta from source
   background applied to target background. WCAG AAA (Web Content Accessibility
   Guidelines, Level AAA) compliance enforced via binary-search lightness
   adjustment (minimum 7:1 contrast ratio).
   
   11+ visually distinct colors; anti-bland philosophy preserved.")

(custom-theme-set-faces
 'candied-chocolate-v2

 ;; ========================================
 ;; BASIC INTERFACE ELEMENTS
 ;; ========================================

 ;; Cursor - bright green accent (transformed from coral #FF9B85)
 '(cursor ((t (:background "#63ff50"))))

 ;; Font families - standard defaults
 '(fixed-pitch ((t (:family "Monospace"))))
 '(variable-pitch ((((type w32)) (:foundry "outline" :family "Arial")) (t (:family "Sans Serif"))))

 ;; Special characters - transformed from peach skin-tone variants
 '(escape-glyph ((((background dark)) (:foreground "#afff7e"))   ; transformed #FFB3BA
                 (((type pc))         (:foreground "#86ff6b"))   ; transformed #FFAAA0
                 (t                   (:foreground "#45ff45"))))  ; transformed #FFA07A
 '(homoglyph ((((background dark)) (:foreground "#afff7e"))
              (((type pc))         (:foreground "#86ff6b"))
              (t                   (:foreground "#45ff45"))))

 ;; Minibuffer prompt - periwinkle blue (transformed from light green #90EE90)
 '(minibuffer-prompt ((t (:foreground "#7ba1ff" :weight bold))))  ; 7.01:1 AAA

 ;; Selection and highlighting - warm brown variants
 ;; DESIGN NOTE: Region/highlight backgrounds sit OVER the main bg (#2e1100).
 ;; They don't need to contrast with the bg; they need to be visually distinct.
 ;; The foreground text on them (#00fffe) provides the readability.
 '(highlight ((t (:background "#802b00"))))                       ; transformed #6A1B9A
 '(region ((t (:extend t :background "#6b1100" :foreground "#00fffe")))) ; transformed #4A148C / #b7de56
 '(secondary-selection ((t (:extend t :background "#974d02"))))  ; transformed #8E24AA
 '(trailing-whitespace ((t (:background "#e87d0b"))))            ; transformed #BA55D3

 ;; Shadow text
 '(shadow ((((class color grayscale) (min-colors 88) (background light)) (:foreground "grey50"))
           (((class color grayscale) (min-colors 88) (background dark))  (:foreground "grey70"))
           (((class color) (min-colors 8) (background light))            (:foreground "green"))
           (((class color) (min-colors 8) (background dark))             (:foreground "yellow"))))

 ;; ========================================
 ;; SYNTAX HIGHLIGHTING (FONT-LOCK FACES)
 ;; ========================================
 ;; All colors transformed from candied-peach-on-purple via HSL delta method.
 ;; All meet WCAG AAA 7:1 minimum contrast against #2e1100 background.

 '(font-lock-builtin-face      ((t (:weight bold :foreground "#ff76a6"))))  ; coral pink   7.02:1 AAA  transformed #afb3f0
 '(font-lock-comment-delimiter-face ((t (:inherit font-lock-comment-face))))
 '(font-lock-comment-face      ((t (:foreground "#e69393"))))               ; muted rose   7.49:1 AAA  transformed #d2cbe3
 '(font-lock-constant-face     ((t (:foreground "#ff73b9"))))               ; hot pink     7.03:1 AAA  transformed #96a8eb
 '(font-lock-doc-face          ((t (:foreground "#ffaa5e"))))               ; warm orange  9.33:1 AAA  transformed #dca4ee
 '(font-lock-doc-markup-face   ((t (:inherit (font-lock-constant-face)))))
 '(font-lock-function-name-face ((t (:foreground "#acff2f" :weight bold)))) ; elec. green 14.29:1 AAA  transformed #e67d9e
 '(font-lock-keyword-face      ((t (:foreground "#fe62ff" :weight bold))))  ; bright mag.  7.03:1 AAA  transformed #96d3eb
 '(font-lock-negation-char-face ((t (:foreground "#32ff12"))))              ; vivid green 12.91:1      transformed #FF6347
 '(font-lock-preprocessor-face ((t (:inherit (font-lock-builtin-face)))))
 '(font-lock-regexp-grouping-backslash ((t (:inherit (bold)))))
 '(font-lock-regexp-grouping-construct ((t (:inherit (bold)))))
 '(font-lock-string-face       ((t (:foreground "#f0efbf"))))               ; cream       14.88:1 AAA  transformed #f6eef4
 '(font-lock-type-face         ((t (:foreground "#ffd32f"))))               ; golden yel  12.21:1 AAA  transformed #e67dde
 '(font-lock-variable-name-face ((t (:foreground "#ffd500"))))              ; pure gold   12.35:1 AAA  transformed #de56cd
 '(font-lock-warning-face      ((t (:foreground "#ffffff" :background "#ff6347")))) ; white on tomato

 ;; ========================================
 ;; ADDITIONAL SYNTAX ELEMENTS
 ;; ========================================

 '(font-lock-error-face    ((t (:foreground "#ffffff" :background "#8B0000"))))
 '(font-lock-number-face   ((t (:foreground "#acff2f"))))   ; transformed #e67d9e (same as functions)
 '(font-lock-operator-face ((t (:foreground "#fe62ff"))))   ; transformed #96d3eb (same as keywords)
 '(font-lock-property-face ((t (:foreground "#ffaa5e"))))   ; transformed #dca4ee (same as docs)
 '(font-lock-bracket-face  ((t (:foreground "#ff76a6"))))   ; transformed #afb3f0 (same as builtins)

 ;; ========================================
 ;; INTERACTIVE ELEMENTS
 ;; ========================================

 '(button ((t (:inherit (link)))))
 '(link         ((t (:foreground "#eab634"))))              ; goldenrod    9.39:1 AAA  transformed #d380d3
 '(link-visited ((t (:foreground "#e69393" :inherit (link))))) ; muted rose 7.49:1 AAA transformed #d2cbe3

 ;; ========================================
 ;; INTERFACE CHROME
 ;; ========================================

 ;; Fringe and borders - minty green (transformed from warm parchment/sage)
 '(fringe ((t (:foreground "#358c4d" :background "#a7f6d5")))) ; transformed #8B7D6B / #F4F1DE

 ;; Header-line: very dark near-black brown background (transformed #2A0A3D)
 ;; DESIGN NOTE: #120600 is darker than the main bg, creating a visually
 ;; recessed header, consistent with peach-on-purple's dark header-line.
 '(header-line ((t (:inherit mode-line :background "#120600" :foreground "#00fffe" :box nil))))

 ;; Tooltip - minty background with dark brown text
 '(tooltip ((t (:foreground "#2e1100" :background "#a3f9e0" :inherit (variable-pitch)))))

 ;; Mode line - ACTIVE: cyan background (#00fffe) with dark brown text (#2e1100)
 ;; DESIGN NOTE: The mode-line accent color is the transformation of #b7de56
 ;; (the lime green that served as both default text AND mode-line bg in
 ;; peach-on-purple). On chocolate, this becomes cyan #00fffe - visually
 ;; consistent with the default text color, creating an elegant fg/bg inversion.
 ;; Contrast: #2e1100 on #00fffe = 13.99:1 AAA.
 '(mode-line          ((t (:weight bold :foreground "#2e1100" :background "#00fffe"))))
 '(mode-line-buffer-id ((t (:weight bold :foreground "#120600" :background "#00fffe")))) ; slightly darker fg
 '(mode-line-emphasis  ((t (:weight bold))))
 '(mode-line-highlight ((t (:background "#acff2f"))))       ; electric green accent (transformed #e67d9e)

 ;; Mode line - INACTIVE: light pink background, dark text
 ;; DESIGN NOTE: Clearly distinct from the active cyan mode-line.
 ;; #ffbbf3 (light pink) is the transformation of #F0F8FF (alice blue).
 ;; Using main bg as fg for maximum contrast: #2e1100 on #ffbbf3 = sufficient.
 '(mode-line-inactive ((t (:foreground "#2e1100" :background "#ffbbf3")))) ; transformed #F0F8FF

 ;; ========================================
 ;; FLYMAKE FACES
 ;; ========================================
 ;; DESIGN DECISION: Flymake (Emacs built-in syntax checking framework) mode-line
 ;; counter faces render ON the active cyan (#00fffe) mode-line background.
 ;; Default package foregrounds are designed for dark mode-lines and would be
 ;; unreadable here. Using dark brown family (consistent with mode-line text).
 ;;
 ;; See candied-peach-on-purple-theme.el changelog v2.0 for full explanation
 ;; of the mode-line-face property mechanism (flymake.el lines 784, 793, 802).

 ;; Base diagnostic faces - in-buffer wave underlines ONLY.
 ;; No foreground set: underlying syntax-highlighted code text remains visible.
 '(flymake-error   ((t (:underline (:style wave :color "#ff0000")))))  ; red wave
 '(flymake-warning ((t (:underline (:style wave :color "#ff8c42")))))  ; orange wave
 '(flymake-note    ((t (:underline (:style wave :color "#fe62ff")))))  ; magenta wave (transformed #96d3eb)

 ;; Compilation buffer output - must be readable on dark brown bg
 '(compilation-error   ((t (:foreground "#0dff26" :weight bold))))   ; 12.83:1 AAA  transformed #FF8C42
 '(compilation-warning ((t (:foreground "#afff7e" :weight bold))))   ; 14.57:1 AAA  transformed #FFB3BA
 '(compilation-info    ((t (:foreground "#fe62ff"))))                ; 7.03:1 AAA   transformed #96d3eb

 ;; Mode-line counter faces (read via mode-line-face symbol property by flymake)
 ;; These render ON the cyan (#00fffe) mode-line bg - must use dark text.
 '(flymake-error-echo   ((t (:foreground "#2e1100" :weight bold))))  ; main bg = darkest available
 '(flymake-warning-echo ((t (:foreground "#120600" :weight bold))))  ; slightly darker
 '(flymake-note-echo    ((t (:foreground "#2e1100"))))
 '(flymake-mode-line-exception ((t (:foreground "#2e1100" :weight bold))))
 '(flymake-mode-line-running   ((t (:foreground "#120600" :slant italic))))

 ;; ========================================
 ;; EGLOT MODE-LINE FACES
 ;; ========================================
 ;; DESIGN DECISION: Eglot (Emacs LSP (Language Server Protocol) client) default
 ;; mode-line face is bright - unreadable on cyan (#00fffe) mode-line background.
 ;; See candied-peach-on-purple-theme.el v2.0 changelog for full explanation.
 '(eglot-mode-line ((t (:foreground "#120600" :weight bold))))       ; dark brown on cyan

 ;; ========================================
 ;; SEARCH AND MATCHING
 ;; ========================================

 ;; isearch: dark brown text on cyan accent - mirrors mode-line inversion
 '(isearch ((t (:weight bold :foreground "#2e1100" :background "#00fffe"))))
 '(isearch-fail ((((class color) (min-colors 88) (background light)) (:background "RosyBrown1"))
                 (((class color) (min-colors 88) (background dark))  (:background "#8B0000"))
                 (((class color) (min-colors 16)) (:background "red"))
                 (((class color) (min-colors 8))  (:background "red"))
                 (((class color grayscale))        (:foreground "grey"))
                 (t (:inverse-video t))))
 '(lazy-highlight ((t (:background "#802b00"))))                     ; transformed #6A1B9A
 '(match ((((class color) (min-colors 88) (background light)) (:background "khaki1"))
          (((class color) (min-colors 88) (background dark))  (:background "#802b00")) ; transformed
          (((class color) (min-colors 8)  (background light)) (:foreground "black" :background "yellow"))
          (((class color) (min-colors 8)  (background dark))  (:foreground "white" :background "blue"))
          (((type tty) (class mono)) (:inverse-video t))
          (t (:background "gray"))))
 '(next-error    ((t (:inherit region))))
 '(query-replace ((t (:inherit (isearch)))))

 ;; ========================================
 ;; PROGRAMMING MODE ENHANCEMENTS
 ;; ========================================

 '(show-paren-match    ((t (:background "#802b00" :foreground "#00fffe" :weight bold)))) ; transformed
 '(show-paren-mismatch ((t (:background "#8B0000" :foreground "#ffffff" :weight bold))))
 '(rainbow-delimiters-depth-1-face ((t (:foreground "#fe62ff")))) ; transformed #96d3eb (magenta)
 '(rainbow-delimiters-depth-2-face ((t (:foreground "#acff2f")))) ; transformed #e67d9e (green-yellow)
 '(rainbow-delimiters-depth-3-face ((t (:foreground "#ff76a6")))) ; transformed #afb3f0 (coral pink)
 '(rainbow-delimiters-depth-4-face ((t (:foreground "#ff73b9")))) ; transformed #96a8eb (hot pink)
 '(rainbow-delimiters-depth-5-face ((t (:foreground "#ffd32f")))) ; transformed #e67dde (golden yellow)

 ;; ========================================
 ;; VTERM FACES
 ;; ========================================
 ;; DESIGN DECISION: vterm renders ANSI (American National Standards Institute)
 ;; terminal colors using these faces. Terminal black/dark-grey are near-invisible
 ;; on #2e1100, and terminal blue clashes with warm palette. Overrides follow the
 ;; same rationale as candied-peach-on-purple-theme.el v2.0.
 ;;
 ;; Each face carries both :foreground (text) and :background (block fill).
 '(vterm-color-black       ((t (:foreground "#e69393" :background "#e69393"))))  ; muted rose replaces black
 '(vterm-color-blue        ((t (:foreground "#0dff26" :background "#0dff26"))))  ; vivid green replaces dark blue
 '(vterm-color-bright-black ((t (:foreground "#afff7e" :background "#afff7e")))) ; lime-white replaces dark grey

 ;; ========================================
 ;; DEFAULT FACE
 ;; ========================================

 '(default ((t (:inherit nil :extend nil :stipple nil
                :background "#2e1100"        ; dark chocolate brown (original candied-chocolate bg)
                :foreground "#00fffe"         ; bright cyan - transformed from #b7de56 lime - 13.99:1 AAA
                :inverse-video nil :box nil :strike-through nil :overline nil :underline nil
                :slant normal :weight normal :height 120 :width normal
                :foundry "PfEd" :family "FantasqueSansMono Nerd Font")))))

(provide-theme 'candied-chocolate-v2)

;;; ========================================
;;; CONTRAST REFERENCE TABLE
;;; ========================================
;;
;; All values measured against background #2e1100.
;;
;;   Default text  (#00fffe cyan)           13.99:1  AAA
;;   Functions     (#acff2f electric green) 14.29:1  AAA
;;   Strings       (#f0efbf cream)          14.88:1  AAA
;;   Types         (#ffd32f golden yellow)  12.21:1  AAA
;;   Variables     (#ffd500 pure gold)      12.35:1  AAA
;;   Link          (#eab634 goldenrod)       9.39:1  AAA
;;   Docs          (#ffaa5e warm orange)     9.33:1  AAA
;;   Comments      (#e69393 muted rose)      7.49:1  AAA
;;   Builtins      (#ff76a6 coral pink)      7.02:1  AAA
;;   Constants     (#ff73b9 hot pink)        7.03:1  AAA
;;   Keywords      (#fe62ff bright magenta)  7.03:1  AAA
;;   Minibuffer    (#7ba1ff periwinkle)      7.01:1  AAA
;;
;;; ========================================
;;; METHODOLOGY
;;; ========================================
;;
;; Source theme:  candied-peach-on-purple v2.0 (bg #3C1053, HSL 279°/68%/19%)
;; Target bg:     #2e1100 (HSL 22°/100%/9%)
;;
;; For each source color C with HSL (Hc, Sc, Lc):
;;   dH = Hc - 279.4  (shortest path, wrapped to [-180, 180])
;;   dS = Sc - 67.7
;;   dL = Lc - 19.4
;;   new H = (22.2 + dH) mod 360
;;   new S = clamp(100.0 + dS, 0, 100)
;;   new L = clamp(9.0  + dL, 0, 100)
;;   Then binary-search minimum L (from newL upward) achieving 7:1 on #2e1100.
;;
;;; candied-chocolate-v2-theme.el ends here
