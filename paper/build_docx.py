"""Build final_paper.docx from final_paper.md using the ENR 251 coding-report template.

Usage (from this folder):  python3 build_docx.py [source.md output.docx]
With no arguments it builds final_paper.docx from final_paper.md.
Needs pandoc. Pandoc copies the template's styles, header and footer; this script then
fills in the header/footer text, gives tables fixed widths and borders (the template has
no table style), and uses the template's "Captions" style for figure and table captions.
"""
import re, shutil, subprocess, sys, tempfile, zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
TEMPLATE = HERE.parents[1] / "coding-projects/templates/0_Coding Report Template 2024 - Copy.docx"
SRC, OUT = HERE / "final_paper.md", HERE / "final_paper.docx"
if len(sys.argv) == 3:
    SRC, OUT = (Path(a).resolve() for a in sys.argv[1:])

AUTHORS = "Steve Sheffer, Prince Tuyisingize, Kendil Bain"
HEADER_TITLE = ("Final Paper", ": Cantilever Truss Bridge")
FOOTER_TEXT = "ENR 251 Final Paper"
TEXT_WIDTH = 9360            # twips: 8.5 in page minus 1 in margins
# relative column widths per table, in order of appearance
COL_WEIGHTS = [[4, 1.6, 3.8], [3.2, 1.3, 1.3, 1.1, 1.3, 1.1]]

BORDERS = ('<w:tblBorders><w:top w:val="single" w:sz="8" w:space="0" w:color="444444"/>'
           '<w:bottom w:val="single" w:sz="8" w:space="0" w:color="444444"/>'
           '<w:insideH w:val="single" w:sz="4" w:space="0" w:color="BBBBBB"/></w:tblBorders>'
           '<w:tblLayout w:type="fixed"/>'
           '<w:tblCellMar><w:left w:w="80" w:type="dxa"/><w:right w:w="80" w:type="dxa"/></w:tblCellMar>')
# note: OOXML order inside tblPr is tblW, ..., tblBorders, tblLayout, tblCellMar


def fix_tables(doc):
    tables = re.findall(r"<w:tbl>.*?</w:tbl>", doc, re.S)
    for i, t in enumerate(tables):
        ncol = t.count("<w:gridCol ")
        w = COL_WEIGHTS[i] if i < len(COL_WEIGHTS) and len(COL_WEIGHTS[i]) == ncol else [1] * ncol
        cols = [int(TEXT_WIDTH * x / sum(w)) for x in w]
        new = re.sub(r'<w:tblW [^>]*/>',
                     f'<w:tblW w:type="dxa" w:w="{TEXT_WIDTH}"/>{BORDERS}', t, count=1)
        new = re.sub(r"<w:tblGrid>.*?</w:tblGrid>",
                     "<w:tblGrid>" + "".join(f'<w:gridCol w:w="{c}"/>' for c in cols) + "</w:tblGrid>", new, count=1, flags=re.S)
        # give every cell its width
        def cells(row):
            k = iter(cols)
            return re.sub(r"<w:tcPr ?/>|<w:tcPr>", lambda m: f'<w:tcPr><w:tcW w:type="dxa" w:w="{next(k, cols[-1])}"/>'
                          + ("</w:tcPr>" if m.group(0).endswith("/>") else ""), row)
        new = re.sub(r"<w:tr>.*?</w:tr>", lambda m: cells(m.group(0)), new, flags=re.S)
        doc = doc.replace(t, new, 1)
    return doc


ABSTRACT_BOX = ('<w:tbl><w:tblPr><w:tblStyle w:val="TableGrid"/><w:tblW w:w="0" w:type="auto"/>'
                '<w:tblLook w:val="04A0" w:firstRow="1" w:lastRow="0" w:firstColumn="1" w:lastColumn="0" w:noHBand="0" w:noVBand="1"/>'
                '</w:tblPr><w:tblGrid><w:gridCol w:w="9350"/></w:tblGrid><w:tr><w:trPr><w:trHeight w:val="1440"/></w:trPr>'
                '<w:tc><w:tcPr><w:tcW w:w="9350" w:type="dxa"/></w:tcPr>%s</w:tc></w:tr></w:tbl><w:p/>')


def box_abstract(doc):
    """Put the text under the Abstract heading in a one-cell bordered box, as the template does.
    Only applies when the first heading in the body is Abstract (no title block)."""
    body = doc.index("<w:body>")
    h = re.search(r'<w:p>\s*<w:pPr>\s*<w:pStyle w:val="(\w+)"\s*/>.*?</w:p>', doc[body:], re.S)
    if not h or h.group(1) != "Heading1" or ">Abstract<" not in h.group(0):
        return doc
    a = body + h.end()
    stop = re.compile(r'<w:bookmarkEnd|<w:bookmarkStart|<w:p>\s*<w:pPr>\s*<w:pStyle w:val="Heading1"')
    b = stop.search(doc, a).start()
    return doc[:a] + ABSTRACT_BOX % doc[a:b].strip() + doc[b:]


def add_missing_styles(styles_xml, document_xml):
    """Copy styles the document uses but the template lacks (e.g. "Table", "Compact")
    from pandoc's default reference.docx. Without "Table", table cells collapse into one column."""
    default = subprocess.run(["pandoc", "--print-default-data-file", "reference.docx"],
                             check=True, capture_output=True).stdout
    import io
    dstyles = zipfile.ZipFile(io.BytesIO(default)).read("word/styles.xml").decode("utf-8")
    used = set(re.findall(r'w:(?:pStyle|rStyle|tblStyle) w:val="([^"]+)"', document_xml))
    have = set(re.findall(r'w:styleId="([^"]+)"', styles_xml))
    add = []
    for sid in sorted(used - have):
        m = re.search(r'<w:style [^>]*w:styleId="%s".*?</w:style>' % re.escape(sid), dstyles, re.S)
        if m:
            add.append(m.group(0))
    return styles_xml.replace("</w:styles>", "".join(add) + "</w:styles>"), [*sorted(used - have)]


def main():
    tmp = Path(tempfile.mkdtemp())
    raw = tmp / "raw.docx"
    subprocess.run(["pandoc", str(SRC), "-o", str(raw), f"--reference-doc={TEMPLATE}",
                    f"--resource-path={HERE}"], check=True, cwd=HERE)
    with zipfile.ZipFile(raw) as zin, zipfile.ZipFile(OUT, "w", zipfile.ZIP_DEFLATED) as zout:
        styles, added = add_missing_styles(zin.read("word/styles.xml").decode("utf-8"),
                                           zin.read("word/document.xml").decode("utf-8"))
        print("styles added from pandoc default:", ", ".join(added) or "none")
        for item in zin.infolist():
            data = zin.read(item.filename)
            if item.filename == "word/styles.xml":
                data = styles.encode("utf-8")
            elif item.filename == "word/document.xml":
                s = data.decode("utf-8")
                s = re.sub(r'w:pStyle w:val="(ImageCaption|TableCaption)"', 'w:pStyle w:val="Captions"', s)
                data = box_abstract(fix_tables(s)).encode("utf-8")
            elif item.filename.startswith("word/header"):
                s = data.decode("utf-8")
                s = s.replace("<w:t>Name: ____________________________</w:t>", f"<w:t>{AUTHORS}</w:t>")
                s = s.replace("<w:t>Coding Project #</w:t>", f"<w:t>{HEADER_TITLE[0]}</w:t>")
                s = s.replace("<w:t>: Title</w:t>", f'<w:t xml:space="preserve">{HEADER_TITLE[1]}</w:t>')
                data = s.encode("utf-8")
            elif item.filename.startswith("word/footer"):
                s = data.decode("utf-8")
                s = s.replace("<w:t>Project</w:t>", f"<w:t>{FOOTER_TEXT}</w:t>")
                s = s.replace('<w:t xml:space="preserve"> Report Template</w:t>', "<w:t></w:t>")
                data = s.encode("utf-8")
            zout.writestr(item, data)
    shutil.rmtree(tmp)
    print("wrote", OUT)


if __name__ == "__main__":
    main()
