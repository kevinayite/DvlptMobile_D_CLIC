---
name: Structural Blueprint
colors:
  surface: '#f9f9f9'
  surface-dim: '#dadada'
  surface-bright: '#f9f9f9'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f3f3f4'
  surface-container: '#eeeeee'
  surface-container-high: '#e8e8e8'
  surface-container-highest: '#e2e2e2'
  on-surface: '#1a1c1c'
  on-surface-variant: '#4c4546'
  inverse-surface: '#2f3131'
  inverse-on-surface: '#f0f1f1'
  outline: '#7e7576'
  outline-variant: '#cfc4c5'
  surface-tint: '#5e5e5e'
  primary: '#000000'
  on-primary: '#ffffff'
  primary-container: '#1b1b1b'
  on-primary-container: '#848484'
  inverse-primary: '#c6c6c6'
  secondary: '#5e5e5e'
  on-secondary: '#ffffff'
  secondary-container: '#e1dfdf'
  on-secondary-container: '#626262'
  tertiary: '#000000'
  on-tertiary: '#ffffff'
  tertiary-container: '#1a1c1c'
  on-tertiary-container: '#838484'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e2e2e2'
  primary-fixed-dim: '#c6c6c6'
  on-primary-fixed: '#1b1b1b'
  on-primary-fixed-variant: '#474747'
  secondary-fixed: '#e4e2e2'
  secondary-fixed-dim: '#c7c6c6'
  on-secondary-fixed: '#1b1c1c'
  on-secondary-fixed-variant: '#464747'
  tertiary-fixed: '#e2e2e2'
  tertiary-fixed-dim: '#c6c6c6'
  on-tertiary-fixed: '#1a1c1c'
  on-tertiary-fixed-variant: '#454747'
  background: '#f9f9f9'
  on-background: '#1a1c1c'
  surface-variant: '#e2e2e2'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
    letterSpacing: -0.01em
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '500'
    lineHeight: 14px
spacing:
  base: 4px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  margin-mobile: 16px
  gutter-mobile: 12px
---

## Brand & Style
The design system focuses on pure utility and structural clarity, adopting a **Low-Fidelity / Wireframe** aesthetic. The goal is to eliminate visual noise and cognitive load, allowing the user to focus entirely on task hierarchy and information architecture.

The brand personality is sober, objective, and analytical. It targets users who prioritize speed and functional density over aesthetic decoration. By using a "blueprint" style, the UI suggests a work-in-progress flexibility, making the management of tasks feel architectural and organized. The emotional response should be one of professional focus and calm efficiency.

## Colors
The palette is strictly monochromatic to ensure high contrast and maximum readability. 

- **Primary (#000000):** Used for primary text, heavy borders, and active states of interactive elements.
- **Secondary (#666666):** Used for secondary text, metadata, and deactivated states.
- **Tertiary (#E5E5E5):** Used for background fills, dividers, and disabled button states.
- **Surface (#FFFFFF):** The base color for all cards and the main application background.

Avoid all decorative use of color. Status indicators (e.g., "High Priority") should be represented through typography (Bold/Italic) or structural markers (Borders) rather than hue.

## Typography
This design system utilizes **Inter** for its neutral, systematic, and utilitarian qualities. The typographic scale is optimized for high-density information displays.

- **Headlines:** Use Bold weights to create clear entry points in the task list.
- **Labels:** Small caps or heavy weights are used for form labels and category tags to differentiate them from user-generated content.
- **Readability:** Maintain strict adherence to line heights to ensure that even dense lists remain scannable. No decorative font styles are permitted.

## Layout & Spacing
The layout follows a strict **4px baseline grid** to maintain a disciplined, structural feel.

- **Grid:** A 4-column fluid grid for mobile (390px). 
- **Margins:** Standard side margins are 16px to maximize horizontal space for task descriptions.
- **Vertical Rhythm:** Elements are separated by 8px or 16px increments to denote grouping. Related items (like a checkbox and its label) should use 8px; unrelated sections should use 24px.
- **Safe Areas:** Ensure bottom navigation and action buttons respect the mobile home indicator area.

## Elevation & Depth
In keeping with the wireframe aesthetic, this design system rejects shadows and blurs. Depth is conveyed exclusively through **Bold Borders** and **Tonal Layering**.

- **Level 0 (Background):** #FFFFFF.
- **Level 1 (Cards/Containers):** White background with a 1px solid #000000 border.
- **Level 2 (Active/Pressed):** #E5E5E5 fill to indicate a physical "push" or selection.
- **Separation:** Use horizontal rules (1px, #E5E5E5) for internal list items and thicker rules (1px, #000000) for distinct section breaks.

## Shapes
The shape language is strictly **Sharp (0px)**. All containers, buttons, and input fields must have square corners. This reinforces the "architectural" and "blueprint" nature of the design system, emphasizing precision over friendliness.

## Components
- **Buttons:** Rectangular with 1.5px black borders. Primary buttons use black fill with white text; secondary buttons use white fill with black text.
- **Cards:** White background, 1px black border, 0px corner radius. Used to wrap individual tasks or project groups.
- **Input Fields:** 1px #000000 border. Labels sit outside the field in `label-md` style. Placeholder text uses #666666.
- **Bottom Navigation:** A fixed bar at the bottom with 1px top border. Use simple, stroke-based icons (2px stroke weight) with text labels. The active state is indicated by a black fill or a heavy underline.
- **Checkboxes:** 16x16px squares with 1px borders. When checked, they contain a simple "X" or a solid black fill.
- **Chips/Tags:** Small rectangular boxes with a #E5E5E5 fill and no border, or a white fill with a thin 1px border for low-priority metadata.
- **Lists:** Clean rows separated by 1px #E5E5E5 dividers. Large tap targets (minimum 44px height).