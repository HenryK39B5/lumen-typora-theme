# Henry Theme Test Kitchen Sink
[TOC]

---

## 1. 基础排版 (Typography)

### 标题测试
# Heading 1
## Heading 2
### Heading 3
#### Heading 4
##### Heading 5
###### Heading 6

### 文本样式
这是一段普通文本，包含 **粗体 (Bold)**，*斜体 (Italic)*，***粗斜体 (Bold Italic)***。
还有 ~~删除线 (Strikethrough)~~ 和 <u>下划线 (Underline)</u>。
这里是 ==高亮文本 (Highlight)==，你应该能看到荧光笔效果。
这里包含一个 [超链接 (Link)](https://typora.io)，鼠标悬停查看动态下划线效果。
键盘提示：按 <kbd>Ctrl</kbd> + <kbd>/</kbd> 切换源代码模式，并检查焦点与语法颜色。

---

## 2. 列表 (Lists)

### 无序列表
*   Item 1
*   Item 2
    *   Sub-item 2.1
    *   Sub-item 2.2
        *   Sub-sub-item 2.2.1

### 有序列表
1.  Step One
2.  Step Two
    1.  Sub-step A
    2.  Sub-step B
3.  Step Three

### 任务列表 (Checkbox)
- [ ] 待办事项 A (未完成)
- [x] 待办事项 B (已完成)
- [ ] 待办事项 C
    - [ ] 子任务 C-1
    - [ ] 子任务 C-2

---

## 3. 引用 (Blockquotes)

> 这是一个标准引用块。
> 楷体在这里应该显示为斜体，非常有质感。
>
> > 这是一个嵌套引用块。
> > 它可以无限嵌套。

---

## 4. 代码 (Code)

### 行内代码
在文本中插入 `console.log("Hello World")` 或 `pip install typora-theme`。

### 代码块 (Code Fences)

**JavaScript:**
```javascript
function hello(name) {
    const greeting = "Hello";
    console.log(`${greeting}, ${name}!`);
}
hello("Henry");
```

**Python:**
```python
import os

def list_files(path):
    # This is a comment
    return [f for f in os.listdir(path) if os.path.isfile(f)]

print(list_files('.'))
```

**CSS (查看当前主题):**
```css
#write {
    max-width: 900px;
    font-family: "Times New Roman", "KaiTi", serif;
}
```

**Markdown（检查标题语法对比度）:**
```markdown
# 一级标题
## 二级标题
### 三级标题

正文包含 **强调**、[链接](https://example.com) 和 `行内代码`。
```

---

## 5. 表格 (Tables)

| Name | Age | Role | Status |
| :--- | :--: | :--- | :---: |
| Henry | 28 | Developer | Active |
| Alice | 24 | Designer | Pending |
| Bob | 32 | Manager | Inactive |

### 紧凑双列表格

| Key | Value |
| --- | ---: |
| Retry | 3 |
| Timeout | 1500 ms |

> 表格编辑检查：把光标放入单元格，依次检查工具栏、对齐、增删行列、尺寸网格、Tab 换格和拖动排序。

---

## 6. 数学公式 (Math & LaTeX)

**行内公式**：质能方程是 $E=mc^2$。

**块级公式**：
$$
f(x) = \int_{-\infty}^\infty \hat f(\xi)\,e^{2\pi i \xi x} \,d\xi
$$

矩阵：
$$
\begin{pmatrix}
1 & a_1 & a_1^2 & \cdots & a_1^n \\
1 & a_2 & a_2^2 & \cdots & a_2^n \\
\vdots & \vdots & \vdots & \ddots & \vdots \\
1 & a_m & a_m^2 & \cdots & a_m^n
\end{pmatrix}
$$

---

## 7. 图表 (Mermaid)

### 流程图 (Flowchart)
```mermaid
graph LR
    A[Start] --> B{Is it Fancy?}
    B -- Yes --> C[Keep it]
    B -- No --> D[Optimize CSS]
    D --> B
    C --> E[Done]
```

### 时序图 (Sequence Diagram)
```mermaid
sequenceDiagram
    participant User
    participant Typora
    participant Theme

    User->>Typora: Type Markdown
    Typora->>Theme: Request Styling
    Theme-->>Typora: Return CSS Rules
    Typora-->>User: Render Beautiful Page
```

### 甘特图 (Gantt)
```mermaid
gantt
    title 主题开发进度
    dateFormat  YYYY-MM-DD
    section 基础
    架构设计           :done,    des1, 2026-01-20, 1d
    基础样式 (_base)   :active,  des2, 2026-01-21, 2d
    section 皮肤
    Light Theme       :active,  des3, 2026-01-22, 1d
    Dark Theme        :         des4, after des3, 1d
```

---

## 8. 图片 (Images)

![Placeholder Image](https://via.placeholder.com/600x300?text=Henry+Theme+Test+Image)
*图片说明：这是一个占位图，用于测试图片的阴影和圆角效果。*

---

## 9. 其他 (Misc)

### 混合语言与超长内容

这是一段包含 **中文重点 mixed with English emphasis** 的正文，用于检查字重、基线与字体回退是否自然。

长链接：[Lumen theme overflow verification](https://example.com/lumen/theme/verification/a-very-long-path-with-multiple-segments-and-query?palette=forest&mode=dark&purpose=typora-layout-testing)

连续字符：`LumenThemeUnbrokenTokenABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnop`

### 深层任务列表

- [ ] 一级任务
  - [x] 二级已完成任务
    - [ ] 三级任务用于检查缩进、复选框与长文本换行是否保持稳定

### 宽表格

| Theme | Identity | Interaction | Long description for wrapping verification |
| --- | --- | --- | --- |
| Lumen Azure | Clear blue | Bright blue | A long English sentence verifies that cells wrap without forcing the page beyond the editor width. |
| Lumen Forest | Deep emerald | Pine teal | 中英文混排用于确认表格在窄窗口和 PDF 中仍保持合理字宽与行高。 |

### 极宽打印表格

| 事件 | 基准 | 窗口 | 样本 | 收益 | 波动 | 成交 | 诊断 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 调入 | 932047.CSI | [-20,+20] | 47 | CAR | BHAR | TurnoverRatio | `LumenThemeUnbrokenTokenABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789` |
| 调出 | REITsIndex | [-5,+5] | 8 | AbnormalReturn | VolatilityChange | LiquidityImpact | https://example.com/a/very/long/path/without/a/convenient/break |

### 长表格与编辑态

| 序号 | 日期 | 类型 | 数量 | 状态 | 说明 |
| ---: | :--- | :--- | ---: | :---: | :--- |
| 01 | 2026-08-01 | Import | 18 | Done | 普通中文说明 |
| 02 | 2026-08-02 | Export | 7 | Pending | `inline-code-with-a-long-value` |
| 03 | 2026-08-03 | Review | 12 | Done | [可聚焦链接](https://example.com/table-focus-03) |
| 04 | 2026-08-04 | Import | 103 | Failed | 中英文 mixed content |
| 05 | 2026-08-05 | Export | 9 | Done | 空值在下一行验证 |
| 06 | 2026-08-06 | Review | 0 | Pending |  |
| 07 | 2026-08-07 | Import | 31 | Done | 横向追踪测试 |
| 08 | 2026-08-08 | Export | 24 | Pending | Hover row tracking |
| 09 | 2026-08-09 | Review | 5 | Done | Tab 键换格测试 |
| 10 | 2026-08-10 | Import | 67 | Failed | 单元格焦点边框测试 |
| 11 | 2026-08-11 | Export | 42 | Done | 多页 PDF 表头重复测试 |
| 12 | 2026-08-12 | Review | 16 | Pending | 避免打印时拆分本行 |
| 13 | 2026-08-13 | Import | 88 | Done | Resize table grid |
| 14 | 2026-08-14 | Export | 19 | Pending | Move row and column |
| 15 | 2026-08-15 | Review | 6 | Done | 最后一行边框检查 |

### 可聚焦链接

[使用键盘聚焦此链接以检查 focus 样式](https://example.com/lumen-focus-test)

### 双语 Mermaid 标签

```mermaid
flowchart LR
    A[Markdown 文档] --> B{Choose palette 选择配色}
    B --> C[Lumen Azure]
    B --> D[Lumen Forest]
    C --> E[PDF export 导出]
    D --> E
```

这是一个脚注[^1]。

[^1]: 这里是脚注的内容，通常显示在文档最底部。

***

(End of Test Document)
