from pathlib import Path

from pypdf import PdfReader


def main() -> None:
    pdf_path = Path.cwd() / "Проект Муравьи Дима.pdf"
    output_path = Path.cwd() / "tools" / "pdf_extracted_text.txt"

    reader = PdfReader(str(pdf_path))
    parts: list[str] = []
    parts.append(f"PAGES: {len(reader.pages)}")

    for index, page in enumerate(reader.pages, start=1):
        text = page.extract_text() or ""
        parts.append(f"\n===== PAGE {index} =====\n")
        parts.append(text.strip())
        parts.append("\n")

    output_path.write_text("\n".join(parts), encoding="utf-8")
    print(output_path)


if __name__ == "__main__":
    main()