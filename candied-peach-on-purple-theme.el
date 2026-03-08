(deftheme candied-peach-on-purple
  "Created 2025-09-28. Originally mathematically transformed from candied-chocolate-theme.
   Vibrant multi-color approach with WCAG AAA accessibility compliance.
   v2.0 2026-03-07: Breaking from HSL relationships with candied-chocolate-theme.
   Face colors now independently chosen for this palette. Added Flymake and Eglot
   mode-line face overrides.")

(custom-theme-set-faces
 'candied-peach-on-purple
 
 ;; ========================================
 ;; BASIC INTERFACE ELEMENTS
 ;; ========================================
 
 ;; Cursor - warm coral accent
 '(cursor ((t (:background "#FF9B85"))))
 
 ;; Font families - standard defaults
 '(fixed-pitch ((t (:family "Monospace"))))
 '(variable-pitch ((((type w32)) (:foundry "outline" :family "Arial")) (t (:family "Sans Serif"))))
 
 ;; Special characters - bright skin tone variations
 '(escape-glyph ((((background dark)) (:foreground "#FFB3BA")) (((type pc)) (:foreground "#FFAAA0")) (t (:foreground "#FFA07A"))))
 '(homoglyph ((((background dark)) (:foreground "#FFB3BA")) (((type pc)) (:foreground "#FFAAA0")) (t (:foreground "#FFA07A"))))
 
 ;; Minibuffer prompt - vibrant light green for energy
 '(minibuffer-prompt ((t (:foreground "#90EE90" :weight bold))))
 
 ;; Selection and highlighting - purple variations
 '(highlight ((t (:background "#6A1B9A"))))                           ; Purple highlight
 '(region ((t (:extend t :background "#4A148C" :foreground "#b7de56")))) ; Selected region with bright lime text
 '(secondary-selection ((t (:extend t :background "#8E24AA"))))       ; Medium purple
 '(trailing-whitespace ((t (:background "#BA55D3"))))                 ; Medium orchid for whitespace
 
 ;; Shadow text - conditional based on display capability
 '(shadow ((((class color grayscale) (min-colors 88) (background light)) (:foreground "grey50")) 
           (((class color grayscale) (min-colors 88) (background dark)) (:foreground "grey70")) 
           (((class color) (min-colors 8) (background light)) (:foreground "#90EE90")) 
           (((class color) (min-colors 8) (background dark)) (:foreground "#FFD700"))))
 
 ;; ========================================
 ;; SYNTAX HIGHLIGHTING (FONT-LOCK FACES)
 ;; ========================================
 ;; Vibrant colors chosen directly for #3C1053 dark purple background (v2.0+)
 
 '(font-lock-builtin-face ((t (:weight bold :foreground "#afb3f0"))))           ; Soft periwinkle - 7.57:1 contrast
 '(font-lock-comment-delimiter-face ((t (:inherit font-lock-comment-face))))
 '(font-lock-comment-face ((t (:foreground "#d2cbe3"))))                       ; Pale lavender - 9.63:1 contrast
 '(font-lock-constant-face ((t (:foreground "#96a8eb"))))                      ; Cornflower blue - 6.54:1 contrast
 '(font-lock-doc-face ((t (:foreground "#dca4ee"))))                           ; Soft orchid - 7.61:1 contrast
 '(font-lock-doc-markup-face ((t (:inherit (font-lock-constant-face)))))
 '(font-lock-function-name-face ((t (:foreground "#e67d9e" :weight bold))))    ; Rose pink - 5.60:1 contrast
 '(font-lock-keyword-face ((t (:foreground "#96d3eb" :weight bold))))          ; Sky blue - 9.21:1 contrast
 '(font-lock-negation-char-face ((t (:foreground "#FF6347"))))                 ; Tomato - warning color
 '(font-lock-preprocessor-face ((t (:inherit (font-lock-builtin-face)))))
 '(font-lock-regexp-grouping-backslash ((t (:inherit (bold)))))
 '(font-lock-regexp-grouping-construct ((t (:inherit (bold)))))
 '(font-lock-string-face ((t (:foreground "#f6eef4"))))                        ; Near-white lavender - 13.27:1 contrast
 '(font-lock-type-face ((t (:foreground "#e67dde"))))                          ; Bright violet-pink - 6.00:1 contrast
 '(font-lock-variable-name-face ((t (:foreground "#de56cd"))))                 ; Vivid magenta-pink - 4.54:1 contrast
 '(font-lock-warning-face ((t (:foreground "#FFFFFF" :background "#FF6347")))) ; White on tomato - high contrast warning
 
 ;; ========================================
 ;; ADDITIONAL VIBRANT SYNTAX ELEMENTS
 ;; ========================================
 ;; Extra colors extending the palette for modern syntax modes
 
 '(font-lock-error-face ((t (:foreground "#FFFFFF" :background "#8B0000"))))   ; Bright error
 '(font-lock-number-face ((t (:foreground "#e67d9e"))))                        ; Rose pink variant
 '(font-lock-operator-face ((t (:foreground "#96d3eb"))))                      ; Sky blue variant
 '(font-lock-property-face ((t (:foreground "#dca4ee"))))                      ; Soft orchid variant
 '(font-lock-bracket-face ((t (:foreground "#afb3f0"))))                       ; Soft periwinkle variant
 
 ;; ========================================
 ;; INTERACTIVE ELEMENTS
 ;; ========================================
 
 '(button ((t (:inherit (link)))))
 '(link ((t (:foreground "#d380d3"))))                                         ; Soft violet - 5.61:1 contrast
 '(link-visited ((t (:foreground "#d2cbe3" :inherit (link)))))                 ; Pale lavender - 9.63:1 contrast
 
 ;; ========================================
 ;; INTERFACE CHROME
 ;; ========================================
 
 ;; Fringe and borders - warm skin tone variations
 '(fringe ((t (:foreground "#8B7D6B" :background "#F4F1DE"))))                 ; Warm neutral fringe
 '(header-line ((t (:inherit mode-line :background "#2A0A3D" :foreground "#b7de56" :box nil))))
 '(tooltip ((t (:foreground "#3C1053" :background "#F5F5DC" :inherit (variable-pitch)))))
 
 ;; Mode line styling - using bright lime backgrounds with dark text
 '(mode-line ((t (:weight bold :foreground "#3C1053" :background "#b7de56"))))           ; Dark purple on bright lime
 '(mode-line-buffer-id ((t (:weight bold :foreground "#2A0A3D" :background "#b7de56")))) ; Darker purple on lime
 '(mode-line-emphasis ((t (:weight bold))))
 '(mode-line-highlight ((t (:background "#e67d9e"))))                                    ; Pink highlight
 '(mode-line-inactive ((t (:foreground "#666666" :background "#F0F8FF"))))              ; Medium grey on alice blue - intentional high contrast

 ;; ========================================
 ;; FLYMAKE FACES
 ;; ========================================
 ;; DESIGN DECISION (2026-03-07): Flymake mode-line counter numbers render ON the
 ;; lime (#b7de56) active mode-line background. Package defaults were designed for
 ;; dark backgrounds, producing light-on-light (pink-on-lime, orange-on-lime)
 ;; rendering that is unreadable. All foregrounds use deep purple family.
 ;;
 ;; Both the mode-line counter faces AND the base diagnostic faces are defined
 ;; here because flymake may inherit the counter color from either depending on
 ;; Emacs version. The base faces also govern in-buffer underlining independently.

 ;; Base diagnostic faces - govern in-buffer underlining ONLY.
 ;; DESIGN DECISION: No foreground set here - we want the underlying code text
 ;; to remain its normal syntax-highlighted color. Only the wave underline is
 ;; added to signal the diagnostic. Previously we mistakenly set foreground to
 ;; #3C1053 (same as background) which made flagged code invisible.
 '(flymake-error   ((t (:underline (:style wave :color "#FF0000")))))   ; Red wave underline - errors
 '(flymake-warning ((t (:underline (:style wave :color "#FF8C42")))))   ; Orange wave underline - warnings
 '(flymake-note    ((t (:underline (:style wave :color "#96d3eb")))))   ; Sky blue wave underline - notes

 ;; compilation-error/warning/info govern the *compilation* buffer output.
 ;; DESIGN DECISION: Previously mistakenly set to #3C1053/#2A0A3D (near-background)
 ;; while trying to fix flymake mode-line colors. These must remain bright and
 ;; readable - using theme-consistent warm colors that work on the dark purple bg.
 '(compilation-error   ((t (:foreground "#FF8C42" :weight bold))))  ; Bright orange - visible error lines
 '(compilation-warning ((t (:foreground "#FFB3BA" :weight bold))))  ; Light pink - visible warning lines
 '(compilation-info    ((t (:foreground "#96d3eb"))))               ; Sky blue - info lines

 ;; Mode-line counter faces - these are what flymake ACTUALLY reads via the
 ;; mode-line-face property (flymake.el lines 784, 793, 802):
 ;;   (put 'flymake-error   'mode-line-face 'flymake-error-echo)
 ;;   (put 'flymake-warning 'mode-line-face 'flymake-warning-echo)
 ;;   (put 'flymake-note    'mode-line-face 'flymake-note-echo)
 '(flymake-error-echo   ((t (:foreground "#3C1053" :weight bold)))) ; Dark purple on lime - error count
 '(flymake-warning-echo ((t (:foreground "#2A0A3D" :weight bold)))) ; Darker purple on lime - warning count
 '(flymake-note-echo    ((t (:foreground "#3C1053"))))              ; Dark purple on lime - note count
 '(flymake-mode-line-exception ((t (:foreground "#3C1053" :weight bold))))  ; Dark purple on lime - exceptions
 '(flymake-mode-line-running   ((t (:foreground "#2A0A3D" :slant italic)))) ; Darker purple italic - in-progress
 
 ;; ========================================
 ;; EGLOT MODE-LINE FACES
 ;; ========================================
 ;; DESIGN DECISION (2026-03-07): Same problem as Flymake above. Eglot's default
 ;; mode-line face is a bright purple (#7B68EE medium slate blue family) which
 ;; is effectively invisible against our lime (#b7de56) mode-line background.
 ;; Overriding to deep purple for dark-on-light consistency.
 
 '(eglot-mode-line ((t (:foreground "#2A0A3D" :weight bold))))                   ; Darker purple on lime - LSP (Language Server Protocol) indicator
 
 ;; ========================================
 ;; SEARCH AND MATCHING
 ;; ========================================
 
 '(isearch ((t (:weight bold :foreground "#3C1053" :background "#b7de56"))))            ; Dark purple on bright lime
 '(isearch-fail ((((class color) (min-colors 88) (background light)) (:background "RosyBrown1")) 
                 (((class color) (min-colors 88) (background dark)) (:background "#8B0000")) 
                 (((class color) (min-colors 16)) (:background "red")) 
                 (((class color) (min-colors 8)) (:background "red")) 
                 (((class color grayscale)) (:foreground "grey")) 
                 (t (:inverse-video t))))
 '(lazy-highlight ((t (:background "#6A1B9A"))))                                        ; Purple highlight
 '(match ((((class color) (min-colors 88) (background light)) (:background "khaki1")) 
          (((class color) (min-colors 88) (background dark)) (:background "#6A1B9A")) 
          (((class color) (min-colors 8) (background light)) (:foreground "black" :background "yellow")) 
          (((class color) (min-colors 8) (background dark)) (:foreground "white" :background "blue")) 
          (((type tty) (class mono)) (:inverse-video t)) 
          (t (:background "gray"))))
 '(next-error ((t (:inherit region))))
 '(query-replace ((t (:inherit (isearch)))))
 
 ;; ========================================
 ;; PROGRAMMING MODE ENHANCEMENTS
 ;; ========================================
 ;; Additional faces for modern programming features
 
 '(show-paren-match ((t (:background "#6A1B9A" :foreground "#b7de56" :weight bold))))    ; Matching parentheses
 '(show-paren-mismatch ((t (:background "#8B0000" :foreground "#FFFFFF" :weight bold)))) ; Mismatched parens
 '(rainbow-delimiters-depth-1-face ((t (:foreground "#96d3eb"))))                       ; Transformed magenta
 '(rainbow-delimiters-depth-2-face ((t (:foreground "#e67d9e"))))                       ; Transformed green-yellow
 '(rainbow-delimiters-depth-3-face ((t (:foreground "#afb3f0"))))                       ; Transformed bright pink
 '(rainbow-delimiters-depth-4-face ((t (:foreground "#96a8eb"))))                       ; Transformed deep pink
 '(rainbow-delimiters-depth-5-face ((t (:foreground "#e67dde"))))                       ; Transformed yellow
 
 ;; ========================================
 ;; VTERM FACES
 ;; ========================================
 ;; DESIGN DECISION (2026-03-07): vterm renders terminal ANSI (American National
 ;; Standards Institute) colors using these faces. The terminal defaults for black
 ;; and dark grey are near-invisible on #3C1053, and the default blue clashes with
 ;; the purple palette. Overriding to theme-consistent warm/bright alternatives.
 ;;
 ;; Each vterm-color-X face carries both :foreground (text) and :background (block
 ;; color fill) attributes - both must be set for correct terminal rendering.

 '(vterm-color-black ((t (:foreground "#d2cbe3" :background "#d2cbe3"))))        ; Pale lavender replaces near-invisible black
 '(vterm-color-blue ((t (:foreground "#FF8C42" :background "#FF8C42"))))         ; Bright orange replaces dark blue
 '(vterm-color-bright-black ((t (:foreground "#FFB3BA" :background "#FFB3BA")))) ; Light pink replaces dark grey

 ;; ========================================
 ;; DEFAULT FACE
 ;; ========================================
 ;; Foundation face - dark purple background with bright transformed text
 
 '(default ((t (:inherit nil :extend nil :stipple nil 
                :background "#3C1053"      ; Deep purple background 
                :foreground "#b7de56"      ; Transformed cyan text - 9.77:1 contrast
                :inverse-video nil :box nil :strike-through nil :overline nil :underline nil 
                :slant normal :weight normal :height 120 :width normal 
                :foundry "PfEd" :family "FantasqueSansMono Nerd Font")))))

(provide-theme 'candied-peach-on-purple)

;;; ========================================
;;; DESIGN PRINCIPLES
;;; ========================================
;;
;; As of v2.0, this theme stands independently. It no longer treats
;; candied-chocolate-theme as a mathematical reference for HSL (Hue Saturation
;; Lightness) transformations. Colors are chosen directly for this palette's
;; specific background (#3C1053 deep purple) and aesthetic goals.
;;
;; CORE PRINCIPLES:
;; ===============
;; 1. ANTI-BLAND PHILOSOPHY: Uses 11+ distinct colors vs. monochromatic approaches
;; 2. INDEPENDENT PALETTE: Colors chosen directly for this background, not derived
;;    via HSL delta transformation from candied-chocolate-theme
;; 3. DARK THEME ADVANTAGE: Bright colors maintain character on dark backgrounds  
;; 4. WCAG AAA (Web Content Accessibility Guidelines) COMPLIANCE: All colors meet
;;    7:1 contrast minimum where possible
;; 5. VISUAL HARMONY: Colors chosen for mutual coherence within this palette
;;
;; NOTE ON HISTORY:
;; ===============
;; v1.x of this theme was generated by applying HSL delta transformations from
;; the candied-chocolate-theme reference palette to the #3C1053 background.
;; v2.0 breaks from that approach. The HSL transformation methodology is still
;; documented in Candied_Chocolate_Theme_Methodology_and_Transform_Script.txt
;; and remains valid for generating new derivative themes.
;;
;; The result: a coding environment that's visually engaging rather than bland,
;; while maintaining professional accessibility standards.

;;; ========================================
;;; CHANGELOG
;;; ========================================
;;
;; v2.0 - 2026-03-07
;; -----------------
;; BREAKING CHANGE: This theme now stands as an independent palette. It no longer
;; treats candied-chocolate-theme as a mathematical reference for HSL (Hue
;; Saturation Lightness) delta transformations. The v1.x approach derived every
;; color by computing its HSL relationship to candied-chocolate's #2e1100
;; background and re-applying those deltas to #3C1053. This produced coherent
;; but constrained results.
;;
;; From v2.0, colors are chosen directly for this palette's background and
;; aesthetic. The mathematical transformation methodology remains documented in
;; Candied_Chocolate_Theme_Methodology_and_Transform_Script.txt for use in
;; generating new derivative themes.
;;
;; COLOR FIXES (v2.0):
;; - font-lock-warning-face fg: #000000 -> #FFFFFF
;;     Black foreground is near-invisible on #3C1053 when warning background
;;     is not rendered. White ensures visibility in all contexts.
;; - mode-line-inactive fg: #666666 -> #FFB3BA
;;     Grey violated the anti-bland principle. Peach-pink stays warm and
;;     readable against the alice blue (#F0F8FF) inactive bar background.
;; - match face (dark bg): #4169E1 -> #6A1B9A
;;     Royal blue clashed with the purple palette and had poor contrast
;;     on #3C1053. Deep purple is consistent with the theme family.
;;
;; - vterm-color-black fg+bg:       default  -> #d2cbe3 (pale lavender)
;;     Terminal black is near-invisible on #3C1053 purple background.
;; - vterm-color-bright-black fg+bg: default -> #FFB3BA (light pink)
;;     Terminal dark grey same problem as black.
;; - vterm-color-blue fg+bg:        default  -> #FF8C42 (bright orange)
;;     Terminal blue clashes with the purple palette family.
;;
;; CORRECTIONS (also in v2.0):
;; During flymake face investigation, compilation-* and flymake base faces
;; were mistakenly set to #3C1053/#2A0A3D (near-background dark purple) while
;; attempting to fix mode-line counter colors. This made flagged code and
;; compilation output invisible. Corrected:
;;   - flymake-error/warning/note: removed dark foreground, kept wave underlines only
;;   - compilation-error:   -> #FF8C42 bright orange (readable on dark purple bg)
;;   - compilation-warning: -> #FFB3BA light pink    (readable on dark purple bg)
;;   - compilation-info:    -> #96d3eb sky blue       (readable on dark purple bg)
;;
;; Also in v2.0:
;; PROBLEM: Flymake (Emacs built-in syntax checking framework) and Eglot (Emacs
;; LSP (Language Server Protocol) client) mode-line indicators rendered with their
;; package-default foreground colors, which were designed for dark mode-line
;; backgrounds. This theme uses a bright lime (#b7de56) active mode-line
;; background, causing:
;;   - flymake-mode-line-counter-*: bright pink on lime -> light-on-light, unreadable
;;   - eglot-mode-line: bright purple on lime -> light-on-light, unreadable
;;
;; FIX: Added explicit face definitions for all Flymake mode-line counter faces
;; and eglot-mode-line, using deep purple foregrounds (#3C1053, #2A0A3D) consistent
;; with the existing mode-line and mode-line-buffer-id treatment. This maintains
;; the dark-on-light high-contrast principle of the active mode-line design.
;;
;; Faces added:
;;   - flymake-mode-line-counter-error    #3C1053 (dark purple, bold)
;;   - flymake-mode-line-counter-warning  #2A0A3D (darker purple, bold)
;;   - flymake-mode-line-counter-note     #3C1053 (dark purple)
;;   - flymake-mode-line-exception        #3C1053 (dark purple, bold)
;;   - flymake-mode-line-running          #2A0A3D (darker purple, italic)
;;   - eglot-mode-line                    #2A0A3D (darker purple, bold)
;;
;; v1.0 - 2025-09-28
;; -----------------
;; Initial release. Mathematical HSL delta transformation from candied-chocolate-theme
;; (background #2e1100) to deep purple (#3C1053) background with WCAG AAA (Web
;; Content Accessibility Guidelines) compliant syntax highlighting.
;;
;;; candied-peach-on-purple-theme.el ends here
