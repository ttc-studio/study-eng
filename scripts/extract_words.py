"""
교육부 지정 초등필수 영어단어 800.pdf → assets/words.json 추출 스크립트
사용: pip install pdfplumber && python scripts/extract_words.py
"""
import json
import re
import sys
from pathlib import Path

try:
    import pdfplumber
except ImportError:
    sys.exit("pdfplumber 설치 필요: pip install pdfplumber")

PDF_PATH = Path(__file__).parent.parent / "교육부 지정 초등필수 영어단어 800.pdf"
OUT_PATH = Path(__file__).parent.parent / "vocab_app" / "assets" / "words.json"

CATEGORY_KEYWORDS = {
    "동물": ["animal", "동물"],
    "음식": ["food", "음식", "과일", "채소"],
    "학교": ["school", "학교", "문구"],
    "가족": ["family", "가족"],
    "색깔": ["color", "colour", "색"],
    "숫자": ["number", "숫자"],
    "신체": ["body", "신체"],
    "자연": ["nature", "날씨", "자연"],
    "장소": ["place", "장소"],
    "교통": ["transport", "교통"],
    "집": ["home", "house", "집"],
    "감정": ["emotion", "feeling", "감정"],
    "동작": ["action", "verb", "동작"],
    "시간": ["time", "시간"],
}

def guess_category(context_text: str) -> str:
    lower = context_text.lower()
    for cat, keywords in CATEGORY_KEYWORDS.items():
        if any(kw in lower for kw in keywords):
            return cat
    return "기타"

def extract_words(pdf_path: Path) -> list[dict]:
    words = []
    current_category = "기타"

    with pdfplumber.open(str(pdf_path)) as pdf:
        for page in pdf.pages:
            text = page.extract_text()
            if not text:
                continue
            for line in text.strip().split("\n"):
                line = line.strip()
                if not line:
                    continue
                # 카테고리 헤더 감지 (예: "▶ 동물 Animals")
                if re.match(r"[▶▷■□•\*]|^[A-Z가-힣]{2,10}\s*$", line):
                    current_category = guess_category(line)
                    continue
                # 단어 줄: "apple 사과" 또는 "apple [명사] 사과" 형식
                match = re.match(
                    r"^([a-zA-Z][a-zA-Z\s\-']{0,30}?)\s+(?:\[.+?\]\s+)?([가-힣][가-힣\s,()]+)$",
                    line
                )
                if match:
                    english = match.group(1).strip().lower()
                    korean = match.group(2).strip()
                    words.append({
                        "id": f"{len(words)+1:03d}",
                        "english": english,
                        "korean": korean,
                        "category": current_category,
                    })
    return words

if __name__ == "__main__":
    if not PDF_PATH.exists():
        sys.exit(f"PDF 파일 없음: {PDF_PATH}")
    words = extract_words(PDF_PATH)
    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    OUT_PATH.write_text(
        json.dumps(words, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(f"✅ {len(words)}개 단어 추출 완료 → {OUT_PATH}")
