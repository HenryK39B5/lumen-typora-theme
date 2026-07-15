# Lumen Series：清晰、安静的 Typora 写作主题

Lumen Series 是一套面向长文写作、技术文档和 PDF 导出的 Typora 主题。它保留衬线正文与现代应用界面的组合，用更克制的圆角、边框和强调色建立层级，让内容始终处于视觉中心。

| 配色 | Light | Dark | 气质 |
| --- | --- | --- | --- |
| Azure | Lumen Azure Light | Lumen Azure Dark | 清透、理性、现代 |
| Forest | Lumen Forest Light | Lumen Forest Dark | 沉静、自然、舒适 |

> Lumen 的新版四主题海报将在后续单独制作。仓库中的 legacy 海报仅用于保留改版前的历史展示，不代表当前最终效果。

## 设计原则

- **内容优先**：正文和标题承担主要层级，颜色用于导航、强调和交互状态。
- **统一组件语言**：Azure 与 Forest 共用相同的排版、间距、圆角和交互规则。
- **克制的现代感**：引用、目录、元信息和代码块以细边框与轻表面色分层，减少装饰光晕和持续阴影。
- **明确的配色身份**：Azure 使用蓝色表达清晰与理性；Forest 使用深林翡翠表达稳定，以松针青绿提示交互。
- **可靠导出**：针对 A4 PDF 的边距、分页、表格、代码块和图片进行专门处理。

## 主要特性

### 长文排版

正文宽度、段落行高和 H1-H6 层级适合桌面阅读。标题继续使用衬线字体，并以短强调线和紧凑的 `//` 标记建立现代辨识度。

### 安静的结构化组件

引用块采用细边框和左侧强调线，不再使用大引号水印。文内目录与 YAML 元信息保留清晰层级，同时减少大圆角、强渐变和浮起阴影。

### 代码与技术内容

代码块保留 macOS 窗口控制点，使用多色语义高亮。Azure 与 Forest 的品牌色不会覆盖字符串、关键字、数字等代码语义。Mermaid 在明暗模式下分别处理文字、网格和任务块。

### Windows 与高 DPI

主题针对 Windows 字体显示、滚动条命中区域、1080p 和高 DPI 阅读进行优化。侧边栏、大纲和编辑区使用各自适合的字体角色。

### PDF 导出

打印样式使用白色页面和紧凑的 A4 排版，即使从 Dark 主题导出，正文也会转换为低耗墨的浅色纸张版式。Azure 与 Forest 会分别保留蓝色和绿色的标题线、状态与图表强调色；行内代码继续使用对应的浅蓝或浅绿标签样式；表格、代码块、引用和分页使用更适合纸面阅读的独立规则。

Typora 生成的 PDF 页眉页脚位于主题 CSS 无法稳定控制的导出模板中。从 Dark 主题导出时，它们可能继续使用深色背景；请在 PDF 导出选项中关闭页眉页脚（Header and Footer），以保持整页白底。进行实体打印时，推荐先切换到对应的 Lumen Azure Light 或 Lumen Forest Light，再执行导出或打印。

## 字体

Lumen 不打包字体，而是使用本机已安装字体和完整回退链：

- 阅读与标题：`Times New Roman`、`Georgia`、楷体系列、`Microsoft YaHei`、`serif`
- 界面与标签：`Segoe UI`、`Microsoft YaHei`、`sans-serif`
- 代码：`JetBrains Mono`、`Cascadia Code`、`Fira Code`、`SFMono-Regular`、`Consolas`

Windows 默认字体已经可以完整使用主题，不要求额外安装。推荐安装 **JetBrains Mono** 以获得预期的代码显示效果；Cascadia Code 和 Fira Code 是合适的替代项。中文正文会根据系统情况回退到楷体或微软雅黑。

缺少可选字体不会破坏布局，但会改变局部气质。PDF 导出使用导出设备可用的本机字体；需要跨设备交付时，请检查字体替换后的分页和字宽。

## 安装

1. 下载或克隆本仓库。
2. 在 Typora 中打开 `文件` -> `偏好设置` -> `外观`。
3. 点击 `打开主题文件夹`。
4. 将 `src` 中四个入口文件和 `lumen-series` 文件夹复制到主题文件夹。
5. 重启 Typora，在 `主题` 菜单中选择需要的 Lumen 主题。

```text
themes/
  lumen-azure-light.css
  lumen-azure-dark.css
  lumen-forest-light.css
  lumen-forest-dark.css
  lumen-series/
    _base.css
```

## 文件结构

```text
src/
  lumen-azure-light.css       Azure 浅色语义令牌
  lumen-azure-dark.css        Azure 深色语义令牌与代码高亮
  lumen-forest-light.css      Forest 浅色语义令牌
  lumen-forest-dark.css       Forest 深色语义令牌与代码高亮
  lumen-series/
    _base.css                 共享排版、组件、Typora UI 与打印样式

scripts/
  validate-theme.ps1          主题结构与令牌静态验证

assets/preview/
  legacy-azure-series-poster.png  改版前的历史海报
```

## 开发与验证

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
```

没有 `pwsh` 时，可在 Windows PowerShell 中运行 `.\scripts\validate-theme.ps1`。

- 使用 `Theme_Test_Kitchen_Sink.md` 分别预览四款主题。
- 检查 1080p、高 DPI 和窄窗口布局。
- 检查链接、选区、光标、悬停、焦点和侧边栏选中态。
- 检查表格、长链接、长代码、公式和 Mermaid。
- 分别导出 A4 PDF，检查分页、字体替换、表格换行和代码块拆分。

## 后续方向

Azure 与 Forest 稳定后，Lumen Graphite 将用于验证语义令牌能否低成本扩展到近乎无彩色的专业主题。Lumen Burgundy 是更偏编辑与文学气质的远期候选，不属于当前版本范围。

## License

[MIT](LICENSE)
