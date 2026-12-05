#!/usr/bin/env python3
"""
generate_pptx_template.py
=========================
Programmatically generates visually stunning 16:9 PowerPoint presentations (.pptx)
adhering strictly to the Presentation Designer design system tokens and layout blueprints.

Requirements:
    pip install python-pptx
"""

import sys
from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_ALIGN
from pptx.dml.color import RGBColor
from pptx.enum.shapes import MSO_SHAPE

# ==============================================================================
# DESIGN SYSTEM TOKENS: OBSIDIAN DARK THEME
# ==============================================================================
COLOR_BG_PRIMARY       = RGBColor(10, 14, 23)     # #0A0E17 Deep Midnight
COLOR_BG_SURFACE       = RGBColor(20, 27, 45)     # #141B2D Elevated Card
COLOR_BORDER_SUBTLE    = RGBColor(36, 48, 74)     # #24304A Subtle Border
COLOR_TEXT_PRIMARY     = RGBColor(248, 250, 252) # #F8FAFC White-Slate
COLOR_TEXT_MUTED       = RGBColor(148, 163, 184) # #94A3B8 Slate 400
COLOR_ACCENT_INDIGO    = RGBColor(99, 102, 241)  # #6366F1 Electric Indigo
COLOR_ACCENT_EMERALD   = RGBColor(16, 185, 129)  # #10B981 Emerald
COLOR_ACCENT_AMBER     = RGBColor(245, 158, 11)  # #F59E0B Amber
COLOR_ACCENT_CRIMSON   = RGBColor(239, 68, 68)   # #EF4444 Crimson

FONT_DISPLAY = "Segoe UI"
FONT_BODY    = "Segoe UI"
FONT_MONO    = "Consolas"


def set_slide_background(slide, prs, color):
    """Fills the entire slide with a solid background color."""
    bg_shape = slide.shapes.add_shape(
        MSO_SHAPE.RECTANGLE, 0, 0, prs.slide_width, prs.slide_height
    )
    bg_shape.fill.solid()
    bg_shape.fill.fore_color.rgb = color
    bg_shape.line.fill.background()
    return bg_shape


def add_pill_tag(slide, text, left, top, text_color=COLOR_ACCENT_INDIGO, bg_color=RGBColor(26, 32, 58)):
    """Creates a small uppercase badge pill above slide titles."""
    width = Inches(2.8)
    height = Inches(0.4)
    pill = slide.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, left, top, width, height)
    pill.fill.solid()
    pill.fill.fore_color.rgb = bg_color
    pill.line.color.rgb = text_color
    pill.line.width = Pt(1)

    tf = pill.text_frame
    tf.word_wrap = False
    tf.margin_top = Pt(2)
    tf.margin_bottom = Pt(2)
    tf.margin_left = Pt(8)
    tf.margin_right = Pt(8)

    p = tf.paragraphs[0]
    p.text = text.upper()
    p.alignment = PP_ALIGN.CENTER
    p.font.name = FONT_DISPLAY
    p.font.size = Pt(10)
    p.font.bold = True
    p.font.color.rgb = text_color
    return pill


def add_slide_header(slide, tag_text, title_text, subtitle_text=""):
    """Adds standardized slide header zone with pill tag, title, and subtitle."""
    left = Inches(0.8)
    top = Inches(0.6)

    if tag_text:
        add_pill_tag(slide, tag_text, left, top)
        title_top = top + Inches(0.5)
    else:
        title_top = top

    # Title & Subtitle text box
    tb = slide.shapes.add_textbox(left, title_top, Inches(11.5), Inches(1.4))
    tf = tb.text_frame
    tf.word_wrap = True
    tf.margin_left = 0
    tf.margin_top = 0

    p_title = tf.paragraphs[0]
    p_title.text = title_text
    p_title.font.name = FONT_DISPLAY
    p_title.font.size = Pt(32)
    p_title.font.bold = True
    p_title.font.color.rgb = COLOR_TEXT_PRIMARY

    if subtitle_text:
        p_sub = tf.add_paragraph()
        p_sub.text = subtitle_text
        p_sub.font.name = FONT_BODY
        p_sub.font.size = Pt(15)
        p_sub.font.color.rgb = COLOR_TEXT_MUTED
        p_sub.space_before = Pt(6)


def create_presentation():
    # Initialize 16:9 widescreen presentation
    prs = Presentation()
    prs.slide_width = Inches(13.333)
    prs.slide_height = Inches(7.5)
    blank_layout = prs.slide_layouts[6]

    # -------------------------------------------------------------------------
    # SLIDE 1: COVER / TITLE
    # -------------------------------------------------------------------------
    slide1 = prs.slides.add_slide(blank_layout)
    set_slide_background(slide1, prs, COLOR_BG_PRIMARY)

    add_pill_tag(slide1, "MASTERCLASS // WORKSHOP", Inches(1.0), Inches(1.8))

    title_box = slide1.shapes.add_textbox(Inches(1.0), Inches(2.4), Inches(11.0), Inches(2.2))
    tf1 = title_box.text_frame
    tf1.word_wrap = True
    tf1.margin_left = 0

    p1 = tf1.paragraphs[0]
    p1.text = "Designing High-Impact Presentations"
    p1.font.name = FONT_DISPLAY
    p1.font.size = Pt(44)
    p1.font.bold = True
    p1.font.color.rgb = COLOR_TEXT_PRIMARY

    p1_sub = tf1.add_paragraph()
    p1_sub.text = "A systematic architectural framework for webinars, interactive workshops, and course lectures."
    p1_sub.font.name = FONT_BODY
    p1_sub.font.size = Pt(18)
    p1_sub.font.color.rgb = COLOR_TEXT_MUTED
    p1_sub.space_before = Pt(12)

    # -------------------------------------------------------------------------
    # SLIDE 2: 3-CARD BENTO GRID
    # -------------------------------------------------------------------------
    slide2 = prs.slides.add_slide(blank_layout)
    set_slide_background(slide2, prs, COLOR_BG_PRIMARY)
    add_slide_header(slide2, "CORE PILLARS", "The 3 Foundational Laws of Presentation Architecture",
                     "Eliminate cognitive friction and retain 90%+ audience attention throughout your deck.")

    card_width = Inches(3.64)
    card_height = Inches(4.0)
    card_top = Inches(2.4)
    gap = Inches(0.4)
    start_left = Inches(0.8)

    cards_data = [
        ("01", "The Single-Idea Law",
         "Dedicate each slide to exactly one core concept or milestone. If a slide requires multiple takeaways, split it across multiple slides.",
         COLOR_ACCENT_INDIGO),
        ("02", "Bento Grid Containers",
         "Banish plain bullet lists. Enclose distinct points inside structured card surfaces with clear visual boundaries and micro-metrics.",
         COLOR_ACCENT_EMERALD),
        ("03", "Extreme Contrast",
         "Maintain strong hierarchy. Keep display titles at 32pt+ and ensure body copy stays at 16pt+ with a 7:1 contrast ratio.",
         COLOR_ACCENT_AMBER)
    ]

    for i, (num, header, desc, accent) in enumerate(cards_data):
        c_left = start_left + i * (card_width + gap)

        # Card container
        card = slide2.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, c_left, card_top, card_width, card_height)
        card.fill.solid()
        card.fill.fore_color.rgb = COLOR_BG_SURFACE
        card.line.color.rgb = COLOR_BORDER_SUBTLE
        card.line.width = Pt(1)

        # Card text content
        tb = slide2.shapes.add_textbox(c_left + Inches(0.25), card_top + Inches(0.25), card_width - Inches(0.5), card_height - Inches(0.5))
        tf = tb.text_frame
        tf.word_wrap = True

        p_num = tf.paragraphs[0]
        p_num.text = num
        p_num.font.name = FONT_MONO
        p_num.font.size = Pt(16)
        p_num.font.bold = True
        p_num.font.color.rgb = accent

        p_head = tf.add_paragraph()
        p_head.text = header
        p_head.font.name = FONT_DISPLAY
        p_head.font.size = Pt(18)
        p_head.font.bold = True
        p_head.font.color.rgb = COLOR_TEXT_PRIMARY
        p_head.space_before = Pt(8)

        p_desc = tf.add_paragraph()
        p_desc.text = desc
        p_desc.font.name = FONT_BODY
        p_desc.font.size = Pt(14)
        p_desc.font.color.rgb = COLOR_TEXT_MUTED
        p_desc.space_before = Pt(12)

    # -------------------------------------------------------------------------
    # SLIDE 3: HERO METRIC / STATISTIC
    # -------------------------------------------------------------------------
    slide3 = prs.slides.add_slide(blank_layout)
    set_slide_background(slide3, prs, COLOR_BG_PRIMARY)
    add_slide_header(slide3, "AUDIENCE IMPACT", "Measured Engagement Across 120+ Masterclasses")

    metric_box = slide3.shapes.add_textbox(Inches(0.8), Inches(2.6), Inches(11.733), Inches(3.8))
    tf3 = metric_box.text_frame
    tf3.word_wrap = True

    p_val = tf3.paragraphs[0]
    p_val.text = "+78%"
    p_val.alignment = PP_ALIGN.CENTER
    p_val.font.name = FONT_MONO
    p_val.font.size = Pt(80)
    p_val.font.bold = True
    p_val.font.color.rgb = COLOR_ACCENT_EMERALD

    p_lbl = tf3.add_paragraph()
    p_lbl.text = "AVERAGE RETENTION RATE THROUGH 60-MINUTE SESSIONS"
    p_lbl.alignment = PP_ALIGN.CENTER
    p_lbl.font.name = FONT_DISPLAY
    p_lbl.font.size = Pt(14)
    p_lbl.font.bold = True
    p_lbl.font.color.rgb = COLOR_TEXT_MUTED
    p_lbl.space_before = Pt(4)

    p_quote = tf3.add_paragraph()
    p_quote.text = '"Replacing wall-of-text slides with modular Bento cards tripled participant chat engagement and halved drop-off rates during live webinars."'
    p_quote.alignment = PP_ALIGN.CENTER
    p_quote.font.name = FONT_BODY
    p_quote.font.size = Pt(18)
    p_quote.font.italic = True
    p_quote.font.color.rgb = COLOR_TEXT_PRIMARY
    p_quote.space_before = Pt(24)

    # Output file
    output_filename = "presentation_masterclass_output.pptx"
    prs.save(output_filename)
    print(f"✓ Successfully generated presentation deck: {output_filename}")


if __name__ == "__main__":
    create_presentation()
