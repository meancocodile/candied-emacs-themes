(deftheme candied-forest-green
  "Created 2025-12-10. Regenerated 2026-03-07 using Candied Theme Transform Script v2.0.
   Source palette: candied-peach-on-purple v2.0 (background #3C1053).
   Target background: #043f1c (deep forest green).

   Transformation method: HSL (Hue Saturation Lightness) delta from source
   background applied to target background. WCAG AAA (Web Content Accessibility
   Guidelines, Level AAA) compliance enforced via binary-search lightness
   adjustment (minimum 7:1 contrast ratio) for all FOREGROUND colors.
   Background-only colors (region, highlight) are NOT contrast-enforced;
   see FG/BG SEPARATION note below.

   v2.0 improvements over v1.0:
   - Binary search direction corrected: now finds MINIMUM sufficient lightness
     rather than converging to maximum (white). This preserves color diversity.
   - FG/BG color separation: background fills (region, highlight, lazy-highlight)
     are transformed without contrast enforcement; they sit UNDER text whose
     readability is provided by the default foreground, not by the fill color.
   - Full face coverage added: Flymake, Eglot, vterm, compilation faces.
   - Flymake wave underline colors hand-tuned: the hue shift from purple (279°)
     to green (144°) would push #FF0000 → #b0c4ff (periwinkle), which violates
     conventional diagnostic semantics. Kept as warm red/orange per methodology
     note in Candied_Theme_Methodology_and_Transform_Script_v2.js.
   - 11+ visually distinct colors; anti-bland philosophy preserved.")

(custom-theme-set-faces
 'candied-forest-green

 ;; ========================================
 ;; BASIC INTERFACE ELEMENTS
 ;; ========================================

 ;; Cursor - periwinkle blue accent (transformed from coral #FF9B85)
 '(cursor ((t (:background "#bcc1ff"))))

 ;; Font families - standard defaults
 '(fixed-pitch ((t (:family "Monospace"))))
 '(variable-pitch ((((type w32)) (:foundry "outline" :family "Arial")) (t (:family "Sans Serif"))))

 ;; Special characters - transformed from peach skin-tone variants
 ;; Source: #FFB3BA / #FFAAA0 / #FFA07A → periwinkle family on green bg
 '(escape-glyph ((((background dark)) (:foreground "#a8c6ff"))   ; transformed #FFB3BA
                 (((type pc))         (:foreground "#b7c2ff"))   ; transformed #FFAAA0
                 (t                   (:foreground "#c1bfff")))) ; transformed #FFA07A
 '(homoglyph ((((background dark)) (:foreground "#a8c6ff"))
              (((type pc))         (:foreground "#b7c2ff"))
              (t                   (:foreground "#c1bfff"))))

 ;; Minibuffer prompt - soft coral-pink (transformed from light green #90EE90)
 ;; 7.00:1 AAA against #043f1c
 '(minibuffer-prompt ((t (:foreground "#fcb0c3" :weight bold))))

 ;; Selection and highlighting - green family background variants
 ;; DESIGN NOTE: These sit OVER main bg (#043f1c) and do NOT need to contrast
 ;; against it. The default foreground (#faaaf6, 7.01:1) is what provides
 ;; text readability on these backgrounds. See FG/BG SEPARATION methodology.
 '(highlight          ((t (:background "#078e39"))))                          ; transformed #6A1B9A
 '(region             ((t (:extend t :background "#037d1b" :foreground "#faaaf6")))) ; bg: transformed #4A148C; fg = defaultText
 '(secondary-selection ((t (:extend t :background "#0da15d"))))              ; transformed #8E24AA
 '(trailing-whitespace ((t (:background "#23e58e"))))                        ; transformed #BA55D3 (7.31:1 vs mainbg)

 ;; Shadow text - standard conditional set, unchanged from candied-chocolate family
 '(shadow ((((class color grayscale) (min-colors 88) (background light)) (:foreground "grey50"))
           (((class color grayscale) (min-colors 88) (background dark))  (:foreground "grey70"))
           (((class color) (min-colors 8) (background light))            (:foreground "green"))
           (((class color) (min-colors 8) (background dark))             (:foreground "yellow"))))

 ;; ========================================
 ;; SYNTAX HIGHLIGHTING (FONT-LOCK FACES)
 ;; ========================================
 ;; All colors transformed from candied-peach-on-purple v2.0 via HSL delta.
 ;; All meet WCAG AAA 7:1 minimum contrast against #043f1c.
 ;; Source background: #3C1053 HSL(279.4°, 67.7%, 19.4%)
 ;; Target background: #043f1c HSL(144.4°, 88.1%, 13.1%)

 '(font-lock-builtin-face      ((t (:weight bold :foreground "#aaf887"))))   ; lime green   9.51:1 AAA  transformed #afb3f0
 '(font-lock-comment-delimiter-face ((t (:inherit font-lock-comment-face))))
 '(font-lock-comment-face      ((t (:foreground "#abe3ad"))))                ; soft green   8.26:1 AAA  transformed #d2cbe3
 '(font-lock-constant-face     ((t (:foreground "#abf66b"))))                ; yellow-green 9.31:1 AAA  transformed #96a8eb
 '(font-lock-doc-face          ((t (:foreground "#7bf7ba"))))                ; mint         9.15:1 AAA  transformed #dca4ee
 '(font-lock-doc-markup-face   ((t (:inherit (font-lock-constant-face)))))
 '(font-lock-function-name-face ((t (:foreground "#92ccf8" :weight bold))))  ; sky blue     7.05:1 AAA  transformed #e67d9e
 '(font-lock-keyword-face      ((t (:foreground "#f1f66b" :weight bold))))   ; bright yel.  10.46:1 AAA transformed #96d3eb
 '(font-lock-negation-char-face ((t (:foreground "#bac1ff"))))               ; periwinkle   7.02:1 AAA  transformed #FF6347
 '(font-lock-preprocessor-face ((t (:inherit (font-lock-builtin-face)))))
 '(font-lock-regexp-grouping-backslash ((t (:inherit (bold)))))
 '(font-lock-regexp-grouping-construct ((t (:inherit (bold)))))
 '(font-lock-string-face       ((t (:foreground "#d3f1f1"))))                ; pale cyan    10.17:1 AAA transformed #f6eef4
 '(font-lock-type-face         ((t (:foreground "#4ff4d7"))))                ; teal         8.80:1 AAA  transformed #e67dde
 '(font-lock-variable-name-face ((t (:foreground "#23f1d7"))))               ; bright teal  8.45:1 AAA  transformed #de56cd
 '(font-lock-warning-face      ((t (:foreground "#ffffff" :background "#ff6347")))) ; white on tomato - semantic preservation

 ;; ========================================
 ;; ADDITIONAL SYNTAX ELEMENTS
 ;; ========================================

 '(font-lock-error-face    ((t (:foreground "#ffffff" :background "#8B0000"))))  ; white on dark red
 '(font-lock-number-face   ((t (:foreground "#92ccf8"))))   ; = functions  transformed #e67d9e
 '(font-lock-operator-face ((t (:foreground "#f1f66b"))))   ; = keywords   transformed #96d3eb
 '(font-lock-property-face ((t (:foreground "#7bf7ba"))))   ; = docs       transformed #dca4ee
 '(font-lock-bracket-face  ((t (:foreground "#aaf887"))))   ; = builtins   transformed #afb3f0

 ;; ========================================
 ;; INTERACTIVE ELEMENTS
 ;; ========================================

 '(button ((t (:inherit (link)))))
 '(link         ((t (:foreground "#54dfbc"))))              ; teal         7.30:1 AAA  transformed #d380d3
 '(link-visited ((t (:foreground "#abe3ad" :inherit (link))))) ; soft green 8.26:1 AAA transformed #d2cbe3

 ;; ========================================
 ;; INTERFACE CHROME
 ;; ========================================

 ;; Fringe - lavender background, muted purple symbols (transformed from warm parchment/sage)
 '(fringe ((t (:foreground "#5e478f" :background "#dfbef4"))))                ; transformed #8B7D6B / #F4F1DE

 ;; Header-line: near-black green (transformed from #2A0A3D very dark purple)
 ;; DESIGN NOTE: #02250f is darker than the main bg, visually recessing the
 ;; header line - consistent with the source theme's dark header treatment.
 '(header-line ((t (:inherit mode-line :background "#02250f" :foreground "#faaaf6" :box nil))))

 ;; Tooltip - lavender background, dark green text
 '(tooltip ((t (:foreground "#043f1c" :background "#e7bbf6" :inherit (variable-pitch)))))

 ;; Mode line - ACTIVE: light-pink (#faaaf6) background with dark green text (#043f1c)
 ;; DESIGN NOTE: The mode-line accent color IS the transformed defaultText (#faaaf6).
 ;; On green this creates the same fg/bg inversion as peach-on-purple's lime mode-line.
 ;; Contrast: #043f1c on #faaaf6 = 7.01:1 AAA.
 '(mode-line          ((t (:weight bold :foreground "#043f1c" :background "#faaaf6"))))
 '(mode-line-buffer-id ((t (:weight bold :foreground "#02250f" :background "#faaaf6")))) ; slightly darker fg
 '(mode-line-emphasis  ((t (:weight bold))))
 '(mode-line-highlight ((t (:background "#92ccf8"))))       ; sky blue accent (transformed #e67d9e)

 ;; Mode line - INACTIVE: very light yellow-green (#f5ffd0), dark text
 ;; Contrast: #043f1c on #f5ffd0 = 11.60:1 AAA
 '(mode-line-inactive ((t (:foreground "#043f1c" :background "#f5ffd0"))))   ; transformed #F0F8FF

 ;; ========================================
 ;; FLYMAKE FACES
 ;; ========================================
 ;; DESIGN DECISION: Flymake (Emacs built-in syntax checking framework) mode-line
 ;; counter faces render ON the active light-pink (#faaaf6) mode-line background.
 ;; Default package foregrounds are designed for dark mode-lines and would be
 ;; unreadable here. Using dark green family (consistent with mode-line text).
 ;;
 ;; See candied-peach-on-purple-theme.el changelog v2.0 for full explanation
 ;; of the mode-line-face property mechanism (flymake.el lines 784, 793, 802):
 ;;   (put 'flymake-error   'mode-line-face 'flymake-error-echo)
 ;;   (put 'flymake-warning 'mode-line-face 'flymake-warning-echo)
 ;;   (put 'flymake-note    'mode-line-face 'flymake-note-echo)

 ;; Base diagnostic faces - in-buffer wave underlines ONLY.
 ;; DESIGN DECISION: No foreground set - underlying syntax-highlighted code text
 ;; remains its normal color. Only the wave underline signals the diagnostic.
 ;;
 ;; HAND-TUNED OVERRIDE: Wave colors NOT taken from the transform output.
 ;; The hue shift (purple 279° → green 144°) pushed #FF0000 → #b0c4ff (periwinkle)
 ;; and #FF8C42 → #c7bdff (lavender). Blue/lavender waves for errors/warnings
 ;; violate conventional diagnostic semantics. Kept as warm red/orange family
 ;; which contrasts clearly against #043f1c and preserves diagnostic intent.
 '(flymake-error   ((t (:underline (:style wave :color "#ff5555")))))  ; red wave    - errors
 '(flymake-warning ((t (:underline (:style wave :color "#ff9944")))))  ; orange wave - warnings
 '(flymake-note    ((t (:underline (:style wave :color "#f1f66b")))))  ; yellow wave - notes (= keywords, transformed)

 ;; Compilation buffer output - must be readable on dark green bg (#043f1c)
 ;; DESIGN DECISION: Same semantic preservation as wave colors above.
 ;; Pure transform output (#c7bdff, #a8c6ff) is legible but warm colors
 ;; are more meaningful for error severity communication.
 '(compilation-error   ((t (:foreground "#ff5555" :weight bold))))    ; red          readable on dark green
 '(compilation-warning ((t (:foreground "#ff9944" :weight bold))))    ; orange       readable on dark green
 '(compilation-info    ((t (:foreground "#f1f66b"))))                 ; yellow       10.46:1 AAA (= keywords, transformed)

 ;; Mode-line counter faces (read via mode-line-face symbol property by flymake).
 ;; These render ON the light-pink (#faaaf6) mode-line bg - must use dark text.
 '(flymake-error-echo   ((t (:foreground "#043f1c" :weight bold))))  ; main bg = darkest available on pink
 '(flymake-warning-echo ((t (:foreground "#02250f" :weight bold))))  ; slightly darker than main bg
 '(flymake-note-echo    ((t (:foreground "#043f1c"))))
 '(flymake-mode-line-exception ((t (:foreground "#043f1c" :weight bold))))
 '(flymake-mode-line-running   ((t (:foreground "#02250f" :slant italic))))

 ;; ========================================
 ;; EGLOT MODE-LINE FACES
 ;; ========================================
 ;; DESIGN DECISION: Eglot (Emacs LSP (Language Server Protocol) client) default
 ;; mode-line face is bright - unreadable on light-pink (#faaaf6) mode-line.
 ;; See candied-peach-on-purple-theme.el v2.0 changelog for full explanation.
 '(eglot-mode-line ((t (:foreground "#02250f" :weight bold))))       ; dark green on pink

 ;; ========================================
 ;; SEARCH AND MATCHING
 ;; ========================================

 ;; isearch: dark green text on light-pink accent - mirrors mode-line inversion
 '(isearch ((t (:weight bold :foreground "#043f1c" :background "#faaaf6"))))
 '(isearch-fail ((((class color) (min-colors 88) (background light)) (:background "RosyBrown1"))
                 (((class color) (min-colors 88) (background dark))  (:background "#8B0000"))
                 (((class color) (min-colors 16)) (:background "red"))
                 (((class color) (min-colors 8))  (:background "red"))
                 (((class color grayscale))        (:foreground "grey"))
                 (t (:inverse-video t))))
 '(lazy-highlight ((t (:background "#078e39"))))                     ; transformed #6A1B9A
 '(match ((((class color) (min-colors 88) (background light)) (:background "khaki1"))
          (((class color) (min-colors 88) (background dark))  (:background "#078e39")) ; transformed
          (((class color) (min-colors 8)  (background light)) (:foreground "black" :background "yellow"))
          (((class color) (min-colors 8)  (background dark))  (:foreground "white" :background "blue"))
          (((type tty) (class mono)) (:inverse-video t))
          (t (:background "gray"))))
 '(next-error    ((t (:inherit region))))
 '(query-replace ((t (:inherit (isearch)))))

 ;; ========================================
 ;; PROGRAMMING MODE ENHANCEMENTS
 ;; ========================================

 '(show-paren-match    ((t (:background "#078e39" :foreground "#faaaf6" :weight bold)))) ; transformed
 '(show-paren-mismatch ((t (:background "#8B0000" :foreground "#ffffff" :weight bold))))
 '(rainbow-delimiters-depth-1-face ((t (:foreground "#f1f66b")))) ; = keywords   transformed #96d3eb
 '(rainbow-delimiters-depth-2-face ((t (:foreground "#92ccf8")))) ; = functions  transformed #e67d9e
 '(rainbow-delimiters-depth-3-face ((t (:foreground "#aaf887")))) ; = builtins   transformed #afb3f0
 '(rainbow-delimiters-depth-4-face ((t (:foreground "#abf66b")))) ; = constants  transformed #96a8eb
 '(rainbow-delimiters-depth-5-face ((t (:foreground "#4ff4d7")))) ; = types      transformed #e67dde

 ;; ========================================
 ;; VTERM FACES
 ;; ========================================
 ;; DESIGN DECISION: vterm renders ANSI (American National Standards Institute)
 ;; terminal colors using these faces. Terminal black/dark-grey are near-invisible
 ;; on #043f1c, and terminal blue clashes with this palette's cool-green family.
 ;; Override rationale mirrors candied-peach-on-purple-theme.el v2.0.
 ;;
 ;; Each face carries both :foreground (text) and :background (block color fill).
 '(vterm-color-black       ((t (:foreground "#abe3ad" :background "#abe3ad")))) ; soft green replaces near-invisible black (= comments, 8.26:1)
 '(vterm-color-blue        ((t (:foreground "#92ccf8" :background "#92ccf8")))) ; sky blue replaces dark blue (= functions, 7.05:1)
 '(vterm-color-bright-black ((t (:foreground "#a8c6ff" :background "#a8c6ff")))) ; periwinkle replaces dark grey (7.03:1)

 ;; ========================================
 ;; DEFAULT FACE
 ;; ========================================

 '(default ((t (:inherit nil :extend nil :stipple nil
                :background "#043f1c"        ; deep forest green background
                :foreground "#faaaf6"         ; light pink - transformed from #b7de56 lime - 7.01:1 AAA
                :inverse-video nil :box nil :strike-through nil :overline nil :underline nil
                :slant normal :weight normal :height 120 :width normal
                :foundry "PfEd" :family "FantasqueSansMono Nerd Font")))))

(provide-theme 'candied-forest-green)

;;; ========================================
;;; CONTRAST REFERENCE TABLE
;;; ========================================
;;
;; All values measured against background #043f1c (HSL 144.4°, 88.1%, 13.1%).
;;
;;   Default text  (#faaaf6 light pink)       7.01:1  AAA
;;   Keywords      (#f1f66b bright yellow)   10.46:1  AAA
;;   Strings       (#d3f1f1 pale cyan)        10.17:1  AAA
;;   Builtins      (#aaf887 lime green)        9.51:1  AAA
;;   Comments      (#abe3ad soft green)        8.26:1  AAA
;;   Docs          (#7bf7ba mint)              9.15:1  AAA
;;   Constants     (#abf66b yellow-green)      9.31:1  AAA
;;   Types         (#4ff4d7 teal)              8.80:1  AAA
;;   Variables     (#23f1d7 bright teal)       8.45:1  AAA
;;   Functions     (#92ccf8 sky blue)          7.05:1  AAA
;;   Negation      (#bac1ff periwinkle)        7.02:1  AAA
;;   Link          (#54dfbc teal-green)        7.30:1  AAA
;;   Minibuffer    (#fcb0c3 coral-pink)        7.00:1  AAA
;;
;;   Mode-line active:   #043f1c on #faaaf6    7.01:1  AAA
;;   Mode-line inactive: #043f1c on #f5ffd0   11.60:1  AAA

;;; ========================================
;;; METHODOLOGY
;;; ========================================
;;
;; Source theme:  candied-peach-on-purple v2.0 (bg #3C1053, HSL 279.4°/67.7%/19.4%)
;; Target bg:     #043f1c (HSL 144.4°, 88.1%, 13.1%)
;;
;; For each source foreground color C with HSL (Hc, Sc, Lc):
;;   dH = Hc - 279.4  (shortest path, wrapped to [-180, 180])
;;   dS = Sc - 67.7
;;   dL = Lc - 19.4
;;   new H = (144.4 + dH) mod 360
;;   new S = clamp(88.1 + dS, 0, 100)
;;   new L = clamp(13.1 + dL, 0, 100)
;;   Then binary-search MINIMUM L (upward from newL) achieving 7:1 on #043f1c.
;;
;; Background-only colors transformed without contrast enforcement.
;; See Candied_Theme_Methodology_and_Transform_Script_v2.js for full algorithm.
;;
;;; ========================================
;;; CHANGELOG
;;; ========================================
;;
;; v2.0 - 2026-03-07
;; -----------------
;; Complete regeneration from candied-peach-on-purple v2.0 using the corrected
;; v2.0 transform algorithm. Replaces the v1.0 hand-crafted color set.
;;
;; Key v2.0 algorithm corrections applied:
;;   1. Binary search direction: now finds minimum sufficient lightness (not max).
;;      v1.0 would converge multiple colors toward #ffffff, collapsing diversity.
;;   2. FG/BG color separation: highlight/region/lazy-highlight backgrounds are
;;      not contrast-enforced against the main bg (they sit under text).
;;
;; New face coverage vs v1.0:
;;   - flymake-error / warning / note (wave underlines)
;;   - flymake-error-echo / warning-echo / note-echo (mode-line counters)
;;   - flymake-mode-line-exception / running
;;   - eglot-mode-line
;;   - compilation-error / warning / info
;;   - vterm-color-black / blue / bright-black
;;   - font-lock-error / number / operator / property / bracket faces
;;
;; Hand-tuned overrides:
;;   - flymake wave underlines kept as warm red/orange (not transform output)
;;     because hue shift purple→green moves #FF0000 to #b0c4ff (periwinkle),
;;     which violates diagnostic color semantics.
;;   - compilation-error/warning same rationale as above.
;;
;; v1.0 - 2025-12-10
;; -----------------
;; Initial release. Hand-crafted colors for forest green background using
;; v1.0 methodology (candied-chocolate as reference, flawed binary search).
;;
;;; candied-forest-green-theme.el ends here
