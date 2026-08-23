# Lumen Series：清晰、安静的 Typora 写作主题

[English](README.md) | **简体中文**

![Lumen Series Typora 写作主题](assets/preview/lumen-series-poster-zh-cn.png)

当前版本：`v1.1.0`（2026-08-23）。版本变化见 [CHANGELOG.md](CHANGELOG.md)。

Lumen Series 是一套面向长文写作、技术文档和可靠 PDF 导出的 Typora 主题。它保留衬线正文与现代应用界面的组合，用克制的圆角、边框和强调色建立层级，让内容始终处于视觉中心。

| 配色 | Light | Dark | 气质 |
| --- | --- | --- | --- |
| Azure | Lumen Azure Light | Lumen Azure Dark | 清透、理性、现代 |
| Forest | Lumen Forest Light | Lumen Forest Dark | 沉静、自然、舒适 |

## 设计原则

- **内容优先**：正文和标题承担主要层级，颜色用于导航、强调和交互状态。
- **统一组件语言**：Azure 与 Forest 共用相同的排版、间距、圆角和交互规则。
- **克制的现代感**：引用、目录、元信息和代码块以细边框与轻表面色分层，减少装饰光晕和持续阴影。
- **明确的配色身份**：Azure 使用蓝色表达清晰与理性；Forest 使用深林翡翠表达沉静，以松针青绿提示交互。
- **可靠导出**：针对 A4 PDF 的边距、分页、表格、代码块和图片进行专门处理。

## 主要特性

### 长文排版

正文宽度、段落行高和 H1-H6 层级适合桌面阅读。标题继续使用衬线字体，并以短强调线和紧凑的 `//` 标记建立现代辨识度。

### 安静的结构化组件

引用块采用细边框和左侧强调线。文内目录与 YAML 元信息保留清晰层级，同时减少大圆角、强渐变和浮起阴影。

### 代码与技术内容

代码块保留红、黄、绿窗口控制点，使用多色语义高亮。Azure 与 Forest 的品牌色不会覆盖字符串、关键字、数字等代码语义，同一套语义配色现在也覆盖 Typora 源代码模式。Mermaid 在明暗模式下分别处理文字、网格和任务块。

紧凑表格会贴合内容宽度，宽数据表格则在窄窗口中局部横向滚动，避免整篇文档横向溢出或强行压碎列宽。行悬停与单元格焦点便于横向追踪，Typora 表格工具栏和尺寸网格也使用与正文隔离的界面样式。

### Windows 友好设计

主题优先使用 Segoe UI、Microsoft YaHei、Cascadia Code 和 Consolas 等 Windows 常见字体，并为侧边栏、大纲、编辑区和代码区域设置独立字体角色。滚动条采用更宽的指针命中区域，编辑区在较窄窗口下会自动收紧边距。

## PDF 导出

打印样式使用白色页面和紧凑的 A4 版式。Azure 与 Forest 会分别保留蓝色或绿色的标题线、状态、图表和行内代码标签；表格、代码块、引用和分页使用更适合纸面阅读的独立规则。

Typora 的原生 PDF 页眉页脚位于主题 CSS 之外。从 Dark 主题以 `Current Theme` 导出时，正文可以转换为纸张配色，但原生页眉页脚仍可能沿用暗色页面背景。根据 [Typora 官方导出说明](https://support.typoraio.cn/Export/#pdf)，Windows 和 Linux 的 PDF 导出应使用 Light 主题。推荐为 Lumen 创建一次以下独立预设，之后无需切换编辑主题，直接从导出菜单选择即可：

| PDF 预设名称 | Theme | 适用主题 |
| --- | --- | --- |
| `PDF - Lumen Azure` | `Lumen Azure Light` | Lumen Azure Light / Dark |
| `PDF - Lumen Forest` | `Lumen Forest Light` | Lumen Forest Light / Dark |

一次性配置方法：

1. 按 `Ctrl + ,` 打开偏好设置，进入 `导出`。
2. 点击左侧列表底部的 `+`，选择 `PDF (Typora / WebKit)`。
3. 使用铅笔按钮将新项目重命名为 `PDF - Lumen Azure` 或 `PDF - Lumen Forest`。
4. 在右侧 `Theme` 中选择同色系的 Lumen Light 主题。
5. 按需设置 A4、边距、标题页眉和页码页脚；这些选项在每个预设中独立保存。
6. 此后从 `文件` -> `导出` 直接选择对应的 Lumen PDF 预设。

Typora 目前不能根据正在使用的编辑主题自动选择导出预设。使用其他主题时，请继续使用内置 `PDF` 项并保留 `Current Theme`；只使用一种 Lumen 配色的用户也只需创建对应的一个预设。

## 字体

Lumen 不打包字体，而是使用本机已安装字体和完整回退链：

- 阅读与标题：`Times New Roman`、`Georgia`、楷体系列、`Microsoft YaHei`、`serif`
- 界面与标签：`Segoe UI`、`Microsoft YaHei`、`sans-serif`
- 代码：`JetBrains Mono`、`Cascadia Code`、`Fira Code`、`SFMono-Regular`、`Consolas`

Windows 默认字体已经可以完整使用主题。推荐安装 **JetBrains Mono** 以获得预期的代码显示效果；Cascadia Code 和 Fira Code 是合适的替代项。中文正文会根据系统情况回退到楷体或微软雅黑。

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
src/                              主题入口与共享基础样式
scripts/validate-theme.ps1        主题与发布契约验证
assets/preview/                   中英文 4K 海报
tools/poster/                     可重复生成的双语海报源文件与渲染器
```

重新生成两张海报：

```powershell
node tools/poster/render.mjs
```

渲染器会启动临时本地服务器，通过 Playwright 验证 `3840 x 1920` 画布和页面边界，写入两张 PNG 后自动关闭服务器。

## 开发与验证

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
```

没有 `pwsh` 时，可在 Windows PowerShell 中运行 `powershell -NoProfile -ExecutionPolicy Bypass -File scripts\validate-theme.ps1`。

- 使用 `Theme_Test_Kitchen_Sink.md` 分别预览四款主题。
- 检查 Windows 常见缩放比例和窄窗口布局。
- 检查链接、选区、光标、键盘焦点、源代码模式和侧边栏选中态。
- 检查紧凑与宽表格、局部横向滚动、单元格焦点，以及 Typora 表格工具栏和尺寸网格。
- 检查长链接、长代码、公式和 Mermaid。
- 分别导出 A4 PDF，检查分页、字体替换、表格换行和代码块拆分。

## 后续方向

Azure 与 Forest 稳定后，Lumen Graphite 将用于验证语义令牌能否低成本扩展到近乎无彩色的专业主题。Lumen Burgundy 是更偏编辑与文学气质的远期候选，不属于当前版本范围。

## License

[MIT](LICENSE)
