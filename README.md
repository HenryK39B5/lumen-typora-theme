# Azure Series：Typora 现代写作主题

Azure Series 是一套为 Typora 设计的现代化写作主题，包含 **Azure Light** 与 **Azure Dark** 两个版本。它的目标不是简单换一组颜色，而是把 Markdown 写作界面打磨成更接近现代桌面 App 的阅读体验：清爽、立体、克制，同时保留足够高的信息密度。

如果你喜欢 Apple 风格的圆角、阴影、半透明层次，也希望 Typora 在 Windows 屏幕阅读和 PDF 导出时都保持稳定、漂亮、可读，那么这套主题会很适合你。

![Azure Series 主题预览海报](assets/preview/azure-series-poster.png)

> 海报基于 Azure Series 的实际主题效果制作，用于展示浅色、深色、代码块、引用块、表格、目录等核心视觉特性。

## 为什么做 Azure Series

Typora 本身足够轻量，但默认主题往往更接近传统文档样式。Azure Series 希望补上两个体验缺口：

- **屏幕阅读更像现代应用**：代码块、引用块、图片、目录、文档元信息都具有明确的视觉层级，不再只是平面文本。
- **导出 PDF 更适合真实使用**：A4 页面、标题间距、表格密度、代码块高度和分页稳定性都做了专门处理，避免导出后空白过多或页顶页底被裁切。

主题整体围绕蓝色与青色系统展开。浅色模式偏清爽、通透，适合长文和学习笔记；深色模式偏 One Dark Pro 气质，更适合夜间写作、技术文档和代码阅读。

## 主题特性

### 现代 App 级视觉组件

Azure Series 对 Typora 常见元素做了完整的 UI 化处理：

- **Mac 终端风代码块**：带红黄绿窗口控制点、圆角边框和轻微阴影，代码区域更像独立的阅读卡片。
- **杂志风引用块**：移除传统粗竖线，用大引号水印、圆角背景和柔和阴影强化引用辨识度。
- **电影感图片呈现**：图片自动获得圆角、阴影与悬浮反馈，适合放置截图、插图和视觉资料。
- **卡片式文档元信息**：YAML 元信息以徽章化卡片展示，保留信息结构但减少原始配置感。
- **精致的文内目录**：目录块具有渐变背景、层级缩进、圆点导引和悬停反馈，适合长文导航。

### 统一的 Azure 视觉系统

主题采用统一的蓝色 / 青色体系，而不是零散堆叠强调色：

- 正文强调、链接、列表符号、表头、侧边栏选中态保持一致的 Azure 气质。
- 浅色模式使用经典科技蓝，清爽、明亮，适合白天阅读和学术笔记。
- 深色模式使用深空背景与冷色高亮，搭配 One Dark Pro 风格代码高亮，长时间写代码和读技术文档更舒适。

### 为 Windows 屏幕阅读优化

Azure Series 特别关注 Windows 下 Typora 的实际显示效果：

- 正文阅读宽度控制在更适合桌面屏幕的范围，避免 24 寸以上显示器一行过长。
- 针对 1080P 与高 DPI 屏幕使用不同字体平滑策略，兼顾锐利度和细腻感。
- 字体栈以 Times New Roman、Georgia、楷体、微软雅黑为核心，形成复古但不老旧的文档气质。
- 滚动条加宽并优化命中区域，更适合鼠标拖拽。

### 更适合长文的大纲与侧边栏

侧边栏和大纲参考现代文档站点的导航方式：

- 文件树选中项使用圆角卡片、渐变背景和左侧指示条。
- 大纲按 H1-H6 分级缩进，当前阅读位置清晰可见。
- 悬停和选中态保持克制，不用过度动画干扰写作。

### PDF 导出专门优化

Azure Series 不只关注 Typora 编辑界面，也针对导出做了独立的打印样式：

- A4 页面边距与字号更紧凑，减少无效留白。
- 标题、段落、列表、引用块、代码块、表格在 PDF 中重新压缩间距。
- 导出时弱化阴影与动效，保留结构和可读性。
- 重置 Typora / Chromium 导出容器，降低页顶、页底内容被裁切的概率。
- 表格兼顾中文连续性与长英文、链接换行，避免一字一行或撑破版面。

## 适合谁使用

Azure Series 尤其适合这些使用场景：

- 使用 Typora 写学习笔记、课程资料、知识库和读书笔记。
- 写技术文档、代码说明、项目设计文档。
- 需要经常把 Markdown 导出为 PDF。
- 喜欢清爽、现代、有层次感的蓝色系界面。
- 在 Windows 上使用 Typora，并且在意字体显示、滚动条、表格和 PDF 细节。

## 安装方法

1. 下载或克隆本仓库。
2. 打开 Typora，进入 `文件` -> `偏好设置` -> `外观`。
3. 点击 `打开主题文件夹`。
4. 将 `src` 目录下的以下内容复制到 Typora 主题文件夹：
   - `azure-light.css`
   - `azure-dark.css`
   - `azure-series/`
5. 重启 Typora。
6. 在 Typora 顶部菜单 `主题` 中选择 `Azure Light` 或 `Azure Dark`。

安装后的 Typora 主题文件夹结构应类似：

```text
themes/
  azure-light.css
  azure-dark.css
  azure-series/
    _base.css
```

说明：Typora 需要在主题文件夹根目录识别主题入口 CSS，因此 `azure-light.css` 和 `azure-dark.css` 仍放在根目录；共享基础样式统一收纳在 `azure-series/` 文件夹中，便于和其他主题文件区分管理。

## 文件说明

```text
src/
  azure-light.css          Azure Light 主题入口与浅色模式变量
  azure-dark.css           Azure Dark 主题入口、深色模式变量与代码高亮
  azure-series/
    _base.css              通用布局、排版、组件、侧边栏、表格、PDF 导出样式

assets/
  preview/
    azure-series-poster.png  README 顶部主题海报

docs/
  Typora 自定义主题详尽整理清单.md
  Typora_Theme_Development_Guide.md

Theme_Showcase.md
  用于导出主题展示素材，便于制作 README 海报或发布页配图

Theme_Test_Kitchen_Sink.md
  用于测试标题、列表、引用、代码、表格、公式、Mermaid、图片等主题效果
```

## 展示与测试文档

仓库提供两份 Markdown 文档用于不同目的：

- `Theme_Showcase.md`：精简展示文档，集中呈现文档元信息、标题、目录、引用块、代码块、任务列表、表格、图片和 Mermaid 图，适合导出后制作主题海报。
- `Theme_Test_Kitchen_Sink.md`：完整测试文档，覆盖更多 Markdown 元素，用于检查主题在不同内容类型下的稳定性。

## 开发与验证

修改主题后建议进行以下检查：

- 确认 `azure-light.css` 和 `azure-dark.css` 首行仍为 `@import "azure-series/_base.css";`。
- 使用 `Theme_Test_Kitchen_Sink.md` 检查常见 Markdown 元素。
- 在 Typora 中分别预览 Azure Light 与 Azure Dark。
- 导出 PDF，重点检查 A4 页边距、表格密度、代码块高度、引用块留白和分页断裂。

## 许可证

如果你计划公开发布或让其他人复用，建议在仓库中补充明确的开源许可证，例如 MIT 许可证。

---

为希望 Typora 不只是纯文本编辑器，而更像精致写作空间的人设计。
