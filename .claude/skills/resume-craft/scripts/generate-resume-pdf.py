#!/usr/bin/env python3
"""
Generate professional PDF resume from markdown file.
Usage: python generate-resume-pdf.py <resume.md> <output.pdf>
Requires: pip install reportlab
"""

import sys
import re
from reportlab.lib.pagesizes import letter
from reportlab.lib.units import inch
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_CENTER
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, HRFlowable
from reportlab.lib.colors import HexColor

# Styles
sName = ParagraphStyle('sName', fontSize=18, fontName='Helvetica-Bold', alignment=TA_CENTER, spaceAfter=8)
sSubtitle = ParagraphStyle('sSubtitle', fontSize=12, fontName='Helvetica-Bold', alignment=TA_CENTER, textColor=HexColor('#333333'), spaceAfter=4)
sContact = ParagraphStyle('sContact', fontSize=9, fontName='Helvetica', alignment=TA_CENTER, textColor=HexColor('#555555'), spaceAfter=8)
sSection = ParagraphStyle('sSection', fontSize=11, fontName='Helvetica-Bold', spaceBefore=8, spaceAfter=6)
sCompany = ParagraphStyle('sCompany', fontSize=10.5, fontName='Helvetica-Bold', spaceBefore=4, spaceAfter=1)
sRole = ParagraphStyle('sRole', fontSize=10, fontName='Helvetica-Bold', spaceAfter=3)
sBody = ParagraphStyle('sBody', fontSize=10, fontName='Helvetica', spaceAfter=3, leading=12)
sBullet = ParagraphStyle('sBullet', fontSize=10, fontName='Helvetica', leftIndent=15, spaceAfter=2, leading=12)
sSkill = ParagraphStyle('sSkill', fontSize=10, fontName='Helvetica', spaceAfter=2, leading=12)


def parse_markdown_to_pdf(md_content, output_path):
    """Parse markdown resume and generate PDF."""

    doc = SimpleDocTemplate(
        output_path,
        pagesize=letter,
        leftMargin=0.5*inch, rightMargin=0.5*inch,
        topMargin=0.5*inch, bottomMargin=0.5*inch
    )

    story = []
    lines = md_content.strip().split('\n')

    header_done = False

    for i, line in enumerate(lines):
        line = line.strip()
        if not line:
            continue

        # Skip markdown table separators
        if re.match(r'^\|[-\s|]+\|$', line):
            continue

        # Skip empty markdown table headers
        if re.match(r'^\|\s*\|\s*\|$', line):
            continue

        # Convert markdown bold to reportlab bold
        line = re.sub(r'\*\*(.+?)\*\*', r'<b>\1</b>', line)

        # H1 - Name
        if line.startswith('# '):
            story.append(Paragraph(line[2:], sName))
            header_done = False
            continue

        # Subtitle (bold line right after name)
        if line.startswith('<b>') and line.endswith('</b>') and not header_done and len(story) == 1:
            story.append(Paragraph(line, sSubtitle))
            continue

        # Contact line (contains pipes, not a table row)
        if ' | ' in line and not line.startswith('|') and not line.startswith('#') and not line.startswith('-') and not line.startswith('<b>'):
            story.append(Paragraph(line, sContact))
            header_done = True
            continue

        # Horizontal rule - add section divider
        if line == '---':
            story.append(HRFlowable(width="100%", thickness=1, color=HexColor('#333333'), spaceBefore=8, spaceAfter=6))
            continue

        # H2 - Section header
        if line.startswith('## '):
            section_name = line[3:].upper()
            story.append(Paragraph(f"<b>{section_name}</b>", sSection))
            continue

        # H3 - Company/subsection
        if line.startswith('### '):
            story.append(Paragraph(f"<b>{line[4:]}</b>", sCompany))
            continue

        # Markdown table row (skills table) - convert to skill line
        if line.startswith('|') and line.endswith('|'):
            cells = [c.strip() for c in line.split('|')[1:-1]]
            if len(cells) >= 2 and cells[0]:
                skill_line = f"{cells[0]}: {cells[1]}"
                story.append(Paragraph(skill_line, sSkill))
            continue

        # Bullet point
        if line.startswith('- '):
            bullet_text = line[2:]
            story.append(Paragraph(f"\u2022 {bullet_text}", sBullet))
            continue

        # Bold standalone line (like role + date)
        if line.startswith('<b>') and line.endswith('</b>'):
            story.append(Paragraph(line, sRole))
            continue

        # Skill-like line: "**Category:** items" - use sSkill style
        if line.startswith('<b>') and ':</b>' in line:
            story.append(Paragraph(line, sSkill))
            continue

        # Regular text (may contain inline bold)
        story.append(Paragraph(line, sBody))

    doc.build(story)
    print(f"\u2705 {output_path}")


def main():
    if len(sys.argv) < 3:
        print("Usage: python generate-resume-pdf.py <resume.md> <output.pdf>")
        sys.exit(1)

    md_path = sys.argv[1]
    output_path = sys.argv[2]

    with open(md_path, 'r') as f:
        md_content = f.read()

    parse_markdown_to_pdf(md_content, output_path)


if __name__ == '__main__':
    main()
