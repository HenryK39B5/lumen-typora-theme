const COPY = {
  en: {
    eyebrow: "A Typora theme family",
    tagline: "Quiet structure for focused Markdown writing and reliable PDF export.",
    azureLight: {
      kicker: "Writing system", title: "Clear hierarchy",
      lede: "Thoughtful scale and generous space keep complex notes calm, legible, and easy to navigate.",
      section: "Why it works", item1: "Confident headings guide the eye", item2: "Balanced spacing gives ideas room", item3: "Accents stay useful, never loud",
      detailBefore: "Small details such as", detailAfter: "remain distinct without interrupting the reading rhythm.",
      quote: "Simplicity is the ultimate sophistication."
    },
    azureDark: {
      kicker: "Technical writing", title: "Modern focus",
      lede: "A charcoal surface reduces glare while precise blue accents keep structure visible.",
      section: "Code with clarity", quote: "Tools should recede so thought can remain in view."
    },
    forestLight: {
      kicker: "Long-form notes", title: "Natural calm",
      lede: "Deep emerald structure brings a measured, comfortable rhythm to planning and prose.",
      section: "Today’s plan", task1: "Outline the key ideas", task2: "Draft the first section", task3: "Review and refine",
      quote: "In every walk with nature, one receives far more than one seeks.",
      col1: "Element", col2: "Purpose", row1a: "Heading", row1b: "Guide attention", row2a: "Quote", row2b: "Add perspective"
    },
    forestDark: {
      kicker: "Reading mode", title: "Deep reading",
      lede: "Soft contrast and spacious typography make a quiet place for sustained attention.",
      section1: "Readable structure", body1: "Clear headings create a calm path through the page. Each level remains distinct yet harmonious.",
      section2: "Thoughtful details", detailBefore: "Use", detailAfter: "for terms and references that should stay close to the prose.",
      quote: "Good writing is rewriting. Let structure guide the mind."
    }
  },
  "zh-CN": {
    eyebrow: "一套 Typora 写作主题",
    tagline: "清晰、安静，专注 Markdown 写作与可靠的 PDF 导出。",
    azureLight: {
      kicker: "写作系统", title: "清晰层级",
      lede: "周到的字号层级与充足留白，让复杂笔记保持安静、清晰，便于浏览。",
      section: "为何有效", item1: "明确的标题引导视线", item2: "均衡的间距容纳思考", item3: "强调色清楚而不喧闹",
      detailBefore: "诸如", detailAfter: "这样的细节清晰可辨，又不会打断阅读节奏。",
      quote: "简洁是终极的精巧。"
    },
    azureDark: {
      kicker: "技术写作", title: "现代专注",
      lede: "炭黑表面减轻眩光，精准的蓝色强调则让结构始终清晰。",
      section: "清晰呈现代码", quote: "工具应当退居幕后，让思考始终留在视野之中。"
    },
    forestLight: {
      kicker: "长文笔记", title: "自然沉静",
      lede: "深林翡翠的结构，为计划与长文带来从容、舒适的阅读节奏。",
      section: "今日计划", task1: "梳理核心想法", task2: "完成第一版草稿", task3: "检查并精炼",
      quote: "走进自然，总会收获远超所求。",
      col1: "元素", col2: "用途", row1a: "标题", row1b: "引导注意", row2a: "引用", row2b: "补充视角"
    },
    forestDark: {
      kicker: "阅读模式", title: "深度阅读",
      lede: "柔和对比与舒展排版，营造适合持续专注的安静空间。",
      section1: "清晰结构", body1: "明确的标题为页面建立从容路径，各层级彼此分明，又保持和谐。",
      section2: "精致细节", detailBefore: "使用", detailAfter: "标记术语与引用，让它们自然融入正文。",
      quote: "好文章源于反复修改，让结构引导思考。"
    }
  }
};

const requestedLanguage = new URLSearchParams(location.search).get("lang");
const language = requestedLanguage === "zh-CN" ? "zh-CN" : "en";
document.documentElement.lang = language;

function getCopy(path) {
  return path.split(".").reduce((value, key) => value[key], COPY[language]);
}

for (const element of document.querySelectorAll("[data-copy]")) {
  element.textContent = getCopy(element.dataset.copy);
}

window.posterDiagnostics = () => {
  const poster = document.querySelector("#poster").getBoundingClientRect();
  const sheets = [...document.querySelectorAll(".sheet")].map((sheet) => {
    const rect = sheet.getBoundingClientRect();
    const label = sheet.querySelector(".sheet-bar strong").getBoundingClientRect();
    const heading = sheet.querySelector("h2").getBoundingClientRect();
    return {
      theme: sheet.querySelector(".sheet-bar strong").textContent.trim(),
      insidePoster: rect.left >= poster.left && rect.top >= poster.top && rect.right <= poster.right && rect.bottom <= poster.bottom,
      labelInsideSheet: label.left >= rect.left && label.top >= rect.top && label.right <= rect.right && label.bottom <= rect.bottom,
      headingInsideSheet: heading.left >= rect.left && heading.top >= rect.top && heading.right <= rect.right && heading.bottom <= rect.bottom,
      scrollFits: sheet.scrollWidth <= sheet.clientWidth && sheet.scrollHeight <= sheet.clientHeight
    };
  });
  return {language, viewport: {width: innerWidth, height: innerHeight}, poster: {width: poster.width, height: poster.height}, sheets};
};
