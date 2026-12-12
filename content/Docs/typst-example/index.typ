#import "../index.typ": template, tufted
#import "@preview/theorion:0.6.0": *
#import "@preview/tablem:0.3.0": *
#import "@preview/citegeist:0.2.2": load-bibliography
#import "@preview/cmarker:0.1.8"
#import "@preview/mitex:0.2.7": *

#show: template.with(
  title: "Typst 功能速览与样例",
  description: "Typst 功能速览与样例文档，展示了 Typst 的功能以及在当前网页模板下的效果。",
  margin-citations: true,
  fonts: ("LXGW WenKai": "https://cdn.jsdelivr.net/npm/lxgw-wenkai-webfont@1.7.0/lxgwwenkai-regular.css"),
)

= Typst 功能速览与样例

这份文档展示了 Typst 的功能以及在当前网页模板下的效果。上方是实际渲染效果，下方的代码块是对应的源代码。

#note-block[
  本文档不是详细的 Typst 教程。本文档的目的是展示各种 Typst 元素在当前模板下的渲染效果，顺带展示写法。

  如果你之前从未接触过 Typst 和标记语言，建议先阅读 #link("https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/Typst-%E5%BF%AB%E9%80%9F%E5%85%A5%E9%97%A8%E8%B5%84%E6%96%99")[Wiki 页面] 及其中的资料，进行了解和学习后再来阅读本文档。
]

== 1. 字体与文本修饰 <ch1>

这里展示了 *粗体*、_斜体_、#underline[下划线]、#strike[删除线]、#overline[上划线]、上标 E=mc#super[2]、下标 H#sub[2]O。重要内容可以使用 #highlight[高亮标记]。

```typ
这里展示了 *粗体*、_斜体_、#underline[下划线]、#strike[删除线]、#overline[上划线]、上标 E=mc#super[2]、下标 H#sub[2]O。重要内容可以使用 #highlight[高亮标记]。
```

你可以通过空行来实现分段。

这是新的一段。你可以通过在行末添加`\`来实现换行。\
这是新的一行。

```typ
你可以通过空行来实现分段。

这是新的一段。你可以通过在行末添加`\`来实现换行。\
这是新的一行。
```

本模板将 `#line()` 转换为浅灰色 HTML 横向分隔线，也可以直接使用 `#html.hr()`。HTML 输出中不应用 `line()` 的长度、角度和描边参数。

#line()

如果要显示特殊字符，需要转义：\* \_ \# \$ \@

```typ
如果要显示特殊字符，需要转义：\* \_ \# \$ \@
```

可以使用 `#text(fill: ...)` 改变文字颜色，例如 #text(fill: red)[红色]、#text(fill: blue)[蓝色]、#text(fill: rgb("#8e44ad"))[紫色]，公式也可以着色：#text(fill: orange)[$E = m c^2$]。

```typ
#text(fill: red)[红色]、#text(fill: blue)[蓝色]、#text(fill: rgb("#8e44ad"))[紫色]
#text(fill: orange)[$E = m c^2$]
```

可以使用 `#text(size: ...)` 改变文字大小，例如 #text(size: 0.8em)[小号]、#text(size: 1.5em)[大号]，公式也会一同缩放：#text(size: 1.5em)[$E = m c^2$]。推荐使用 `em` 相对单位；`14pt` 这样的绝对大小会按 Typst 默认的 `11pt` 换算为相对大小。

```typ
#text(size: 0.8em)[小号]、#text(size: 1.5em)[大号]
#text(size: 1.5em)[$E = m c^2$]
```

可以使用 `#text(font: ...)` 改变字体，例如 #text(font: "LXGW WenKai")[霞鹜文楷]。网页字体需要通过 `fonts` 参数加载，本页面在 `template.with()` 中设置了霞鹜文楷的 CDN 样式表，详见 #link("../website-config/")[网站配置]。如果字体无法加载，文字会回退到网站的默认字体。

```typ
#text(font: "LXGW WenKai")[霞鹜文楷]
```


== 2. 多级标题

开头的“Typst 功能速览与样例文档”是一级标题，上面的 “2. 多级标题” 是二级标题。

=== 三级标题
==== 四级标题

```typ
=== 三级标题
==== 四级标题
```

== 3. 链接

你可以使用 `#link()` 函数添加链接，例如：
- #link("https://github.com/Yousa-Mirage")[这是一个外部网页的链接]。
- #link("https://yousa-mirage.github.io/", "这也是一个外部链接")。
- 你也可以链接到本网站的其他位置，例如：
  - #link("sample-PDF.pdf")[这是一个指向 PDF 文档的链接]。你可以创建编译为 PDF 的 Typst 文档，例如这个 PDF 由名为 `sample-PDF.typ` 的文件编译而来。你可以链接到编译的 PDF 文件，从而展示带有复杂格式的 PDF 文档，比如 PDF 版简历。
  - #link("/CV/")[而这是一个指向本网站 CV 页的链接。]

```typ
- #link("https://github.com/Yousa-Mirage")[这是一个外部网页的链接]。
- #link("https://yousa-mirage.github.io/", "这也是一个外部链接")。
- 你也可以链接到本网站的其他位置，例如：
  - #link("sample-PDF.pdf")[这是一个指向 PDF 文档的链接]。
  - #link("/CV/")[而这是一个指向本网站 CV 页的链接。]
```


== 4. 列表结构

这是一个混合列表的示例：

- 无序列表项 1
- 无序列表项 2
  - 支持缩进层级
    - 继续缩进
  + 无序列表中可以插入有序列表

    在当前层级添加段落内容

+ 有序列表项 1
+ 有序列表项 2 (自动编号)
  + 子有序列表 A
    - 有序列表中可以插入无序列表
  - 子无序列表 B

/ 术语列表: 带有名称的列表项，适合用于名词解释。
/ Typst: 一个新的基于标记的排版系统。

```typ
- 无序列表项 1
- 无序列表项 2
  - 支持缩进层级
    - 继续缩进
  + 无序列表中可以插入有序列表

    在当前层级添加段落内容

+ 有序列表项 1
+ 有序列表项 2 (自动编号)
  + 子有序列表 A
    - 有序列表中可以插入无序列表
  - 子无序列表 B

/ 术语列表: 带有名称的列表项，适合用于名词解释。
/ Typst: 一个新的基于标记的排版系统。
```


== 5. 边栏、注释和参考文献

#tufted.margin-note[你可以在任何地方添加边栏内容。]

*Tufte 样式*最鲜明的特点就是采用*宽大的侧边栏布局*，将注释、参考文献和图表直接并排展示在正文旁，取代了传统的脚注或尾注，在数字屏幕上复刻了经典学术著作般清晰、沉浸且图文对照的深度阅读体验。#footnote[这是#link("/")[本网站首页]写的话。]

你可以使用 `footnote()` 函数添加注释，会自动添加到与正文齐平的侧边栏中，不需要再翻到网站末尾。#footnote[脚注真的很打断阅读体验！这也是我使用 Tufte 样式制作博客模板的原因。]

```typ
你可以使用 `footnote()` 函数添加注释。#footnote[脚注真的很打断阅读体验！]
```

你可以使用 `tufted.margin-note()` 函数在任何地方添加任意的*不分段的*边栏内容。例如，你可以添加一行文本图片、行内代码、行内公式等#footnote[`box()` 函数可以将内容设置在一段内。]。
#tufted.margin-note[
  #image("../../imgs/tufted-duck-male.webp")
]
#tufted.margin-note[
  ⬆️这是一只鸭，这是 `一个行内代码`，这是一个行内公式 $1 + 1 = 2$。\
  这是换行文本
]

```typ
// 这是设置右侧图片和文本的 Typst 代码。
#tufted.margin-note[
  #image("../../imgs/tufted-duck-male.webp")
]
#tufted.margin-note[
  ⬆️这是一只鸭，这是 `一个行内代码`，这是一个行内公式 $1 + 1 = 2$。\
  这是换行文本
]
```

你可以将参考文献导出为 `.bib` 文件，使用 `bibliography()` 函数将其引用到 Typst中，然后就可以使用 `@` 引用它，就像这样@tufte1973relationship。\
默认会将使用的参考文献显示在调用 `bibliography()` 函数的位置。在模板参数中设置 `margin-citations: true` 后，正文引用对应的完整条目会自动显示在边栏中（本页已开启），移动端点击引用即可展开。这适用于 APA 等 author-date 风格；`chicago-notes` 等 note 风格的引用本身就会生成脚注，无需开启。你也可以手动引用#footnote[Tufte, E. R. (1973). The Relationship between Seats and Votes in Two-Party Systems. _American Political Science Review, 67_(2), 540～554. https://doi.org/10.2307/1958782]。

#bibliography("papers.bib", title: none, style: "american-psychological-association")

```typ
然后就可以使用 `@` 引用它，就像这样@tufte1973relationship。
你可以手动引用#footnote[Tufte, E. R. (1973). The Relationship between Seats and Votes in Two-Party Systems. _American Political Science Review, 67_(2), 540～554. https://doi.org/10.2307/1958782]。

#bibliography("papers.bib", title: none, style: "american-psychological-association")
```

你甚至可以编写一个 `for` 循环来手动展示 `.bib` 中的文献内容并进行排版：

#{
  let bib = load-bibliography(read("papers.bib"))
  for item in bib.values().rev() [
    #let data = item.fields
    - #data.author, "#data.title," #emph(data.journal), #data.year. DOI: #link(data.url)[#data.doi]
  ]
}

```typ
#import "@preview/citegeist:0.2.2": load-bibliography

#{
  let bib = load-bibliography(read("papers.bib"))
  for item in bib.values().rev() [
    #let data = item.fields
    - #data.author, "#data.title," #emph(data.journal), #data.year. DOI: #link(data.url)[#data.doi]
  ]
}
```

你可以使用 `tufted.full-width()` 将内容以全宽度展现出来，例如这是一张超长的 MIKU：

#tufted.full-width[#image("miku.png")]

```typ
#tufted.full-width[#image("miku.png")]
```

== 6. 图片

你可以使用 `figure()` 函数来为任意的内容添加标题信息，特别是图片和表格，这也会显示在侧边栏中。

使用 `image()` 函数可以添加图片，使用 `width`、`height` 参数可以控制大小，例如 `figure + image`：

#figure(caption: "这也是鸭鸭。")[
  #image("../../imgs/tufted-duck-female-with-duckling.webp", width: 250pt)
]<鸭鸭>

#image("../../imgs/gorilla.webp", height: 250pt)

```typ
#figure(caption: "这也是鸭鸭。")[
  #image("../../imgs/tufted-duck-female-with-duckling.webp", width: 250pt)
]

#image("../../imgs/gorilla.webp", height: 250pt)
```


== 7. 表格<tbl1>

你可以使用 `table()` 函数创建简单的表格：

#figure(caption: [`table()` 函数生成的表格])[
  #table(
    columns: (1fr, 2fr, auto),
    [*姓名*], [*简介*], [*状态*],
    [Alice], [前端开发者，喜欢 Rust], [在线],
    [Bob], [后端工程师，喜欢 Python], [离线],
  )
]

```typ
#figure(caption: [`table()` 函数生成的表格])[
  #table(
    columns:(1fr, 2fr, auto),
    [*姓名*], [*简介*], [*状态*],
    [Alice], [前端开发者，喜欢 Rust], [在线],
    [Bob], [后端工程师，喜欢 Python], [离线],
  )
]
```

更推荐使用 #link("https://blog.orangex4.workers.dev/")[\@OrangeX4] 大佬写的 #link("https://typst.app/universe/package/tablem")[`tablem`] 包，根据 markdown 表格格式生成表格：

#tablem[
  | *Name* | *Location* | *Height* | *Score* |
  | :----: | :--------: | :------: | :-----: |
  | John   | Second St. | 180 cm   | 5       |
  | Wally  | Third Av.  | 160 cm   | 10      |
]

```typ
#import "@preview/tablem:0.3.0": *

#tablem[
  | *Name* | *Location* | *Height* | *Score* |
  | :----: | :--------: | :------: | :-----: |
  | John   | Second St. | 180 cm   | 5       |
  | Wally  | Third Av.  | 160 cm   | 10      |
]
```

目前还不支持复杂的自定义表格设计。当然，你也可以直接 #link("sample-PDF.pdf")[添加 PDF] 或表格图片。

== 8. 代码块

使用 ```` ``` ```` 包裹代码来添加代码块，支持语法高亮，也可以和图片、表格一样使用 `figure()` 添加标题。我修改了代码块样式，并添加了行号和复制按钮。

#figure(caption: "我会 Python。")[
  ```python
  # Python 中的斐波那契函数
  def fib(n):
      if n <= 1: return n
      return fib(n-1) + fib(n-2)
  ```
]<code1>

#figure(caption: "我最近在学习 Rust。")[
  ```rs
  fn main() {
      println!("Typst 正是 Rust 编写的。");
  }
  ```
]

上述 Rust 代码块对应的 Typst 源代码如下：

````typ
#figure(caption: "我最近在学习 Rust。")[
  ```rs
  fn main() {
      println!("Hello, Typst!");
  }
  ```
]
````


== 9. 对齐、分栏与段落块

目前 Typst 编译 HTML 还不支持段落对齐方式和分栏，但你可以#link("sample-PDF.pdf")[在 PDF 中实现]。这在简历、分栏论文、演示文稿中非常有用。

你可以使用同样是 #link("https://blog.orangex4.workers.dev/")[\@OrangeX4] 大佬写的定理包 #link("https://typst.app/universe/package/theorion")[`theorion`] 来实现各种特殊的段落样式，例如：

#quote-block[
  这是一个引用块。你可以在这里引用相当长的内容。你可以在这里引用相当长的内容。你可以在这里引用相当长的内容。你可以在这里引用相当长的内容。支持换行、分段，甚至可以在其中添加新的引用块。
  #quote-block[这是引用块内部的引用块。]
  - 列表
  `This is a code block.`
]
#tip-block[这是一个提示块。]
#note-block[这是一个注意块。]
#important-block[这是一个强调块。]
#warning-block[这是一个警告块。]
#caution-block[这也是一个警告块。]

```typ
#import "@preview/theorion:0.6.0": *

#quote-block[
  这是一个引用块。你可以在这里引用相当长的内容。你可以在这里引用相当长的内容。你可以在这里引用相当长的内容。你可以在这里引用相当长的内容。支持换行、分段，甚至可以在其中添加新的引用块。
  #quote-block[这是引用块内部的引用块。]
  - 列表
  `This is a code block.`
]
#tip-block[这是一个提示块。]
#note-block[这是一个注意块。]
#important-block[这是一个强调块。]
#warning-block[这是一个警告块。]
#caution-block[这也是一个警告块。]
```

== 10. 数学公式

Typst 使用 `$ $`包裹公式。行内公式嵌入在文字中，写法是 `$ $` 内紧跟公式内容，例如 $f(x) = x^2$。

```typ
例如 $f(x) = x^2$。
```

而块级公式独占一行，写法是 `$ $` 与公式内容之间存在空格，例如 $ A = pi r^2 $

```typ
$ A = pi r^2 $
```

包含分式、根号、求和与积分：
$ integral_0^infinity e^(-x^2) d x = sqrt(pi) / 2 $
$ sum_(k=0)^n k = 1 + ... + n = (n(n+1)) / 2 $
$
  P(A | B) = (P(B | A) P(A)) / P(B) = (P(B | A) P(A)) / (sum_(i=1)^n P(B | A_i) P(A_i))
$

```typ
$ integral_0^infinity e^(-x^2) d x = sqrt(pi) / 2 $
$ sum_(k=0)^n k = 1 + ... + n = (n(n+1)) / 2 $
```

矩阵与行列式：
$
  mat(
    1, 2;
    3, 4
  ) dot vec(x, y) = vec(5, 6)
$

```typ
$
  mat(
    1, 2;
    3, 4
  ) dot vec(x, y) = vec(5, 6)
$
```

多行对齐公式：

#figure(caption: "多行对齐公式")[
  $
    f(x) & = (x + 1)^2 \
         & = x^2 + 2x + 1
  $
]

```typ
#figure(caption: "多行对齐公式")[
  $
    f(x) & = (x + 1)^2 \
         & = x^2 + 2x + 1
  $
]
```

超长的块级公式（突破屏幕宽度）：

$
  Psi(x, t) = sum_(n=1)^infinity c_n phi_n(x) e^(-i E_n t / planck) = integral_(-infinity)^(+infinity) tilde(Psi)(k) e^(i k x - i omega(k) t) d k = e^(i (k x - omega t)) + sum_(l=1)^infinity a_l e^(i (k_l x + phi_l - omega_l t))
$

$
  cal(L)_(S M) = underbrace(- 1/4 B_(mu nu) B^(mu nu) - 1/8 tr(bold(W)_(mu nu) bold(W)^(mu nu)) - 1/2 tr(bold(G)_(mu nu) bold(G)^(mu nu)), "Gauge Bosons")
  + underbrace(sum_(j=1)^3 (bar(Q)_(L j) i D slash Q_(L j) + bar(u)_(R j) i D slash u_(R j) + bar(d)_(R j) i D slash d_(R j) + bar(L)_(L j) i D slash L_(L j) + bar(e)_(R j) i D slash e_(R j)), "Fermions Kinetic Terms")
  + underbrace((D_mu phi)^dagger (D^mu phi) - mu^2 phi^dagger phi - lambda (phi^dagger phi)^2, "Higgs Sector")
  - underbrace(sum_(i, j=1)^3 (y_(i j)^u bar(Q)_(L i) tilde(phi) u_(R j) + y_(i j)^d bar(Q)_(L i) phi d_(R j) + y_(i j)^e bar(L)_(L i) phi e_(R j) + h.c.), "Yukawa Couplings")
$

使用 `tufted.full-width()` 可以让公式占用整个页面宽度并居中显示：

#tufted.full-width[
  $
    Psi(x, t) = sum_(n=1)^infinity c_n phi_n(x) e^(-i E_n t / planck) = integral_(-infinity)^(+infinity) tilde(Psi)(k) e^(i k x - i omega(k) t) d k = e^(i (k x - omega t)) + sum_(l=1)^infinity a_l e^(i (k_l x + phi_l - omega_l t))
  $
]

更加复杂的公式和符号写法可参考#link("https://typst-doc-cn.github.io/docs/reference/math/")[官方文档]。


== 11. 交叉引用

Typst 支持交叉引用功能。你可以为标题、图片、代码块等元素添加标签，然后在文档的其他位置引用它们。

这里链接到 @ch1 部分。\
这里链接到 @code1 部分。\
这里链接到 @鸭鸭 部分。\
这里链接到 @tbl1 部分。

```typ
这里链接到 @ch1 部分。\
这里链接到 @code1 部分。\
这里链接到 @鸭鸭 部分。\
这里链接到 @tbl1 部分。
```

对应的标签写法如下：

```typ
== 1. 字体与文本修饰 <ch1>

#figure(caption: "我会 Python。")[
  ... code block ...
]<code1>

#figure(caption: "这也是鸭鸭。")[
  ... image ...
]<鸭鸭>

#figure(caption: [`table()` 函数生成的表格])[
  ... table ...
]<tbl1>
```

== 12. 编程特性

Typst 不但是一个标记排版语言，还是一门编程排版语言：

```typ
#let name = "Typst"
#if name == "Typst" [
  #for i in range(3) [
    这是 Typst #i！
  ]
] else [
  这不是 Typst。
]
```

#let name = "Typst"
#if name == "Typst" [
  #for i in range(3) [
    这是 Typst #i！
  ]
] else [
  这不是 Typst。
]

```typ
#show "Latex": "Typst"
我爱 Latex!
```

#show "Latex": "Typst"
我爱 Latex!

```typ
// 支持自定义函数
#let greet(name) = [Hello, #name!]
#greet("World")\
#greet("Yousa Mirage")
```

#let greet(name) = [Hello, #name!]
#greet("World")\
#greet("Yousa Mirage")


== 13. 嵌入 Markdown

你可以使用 `cmarker` 将 Markdown 内容嵌入到 Typst 文档中。这在将现有 Markdown 文件集成到基于 Typst 的网站时尤其有用。要渲染数学表达式，请使用 `mitex`。例如这段代码：

```
#import "@preview/cmarker:0.1.8"
#import "@preview/mitex:0.2.7": *

// 这个 scope 是必要的
// 参见 https://typst.app/universe/package/cmarker#resolving-paths-correctly
#let scope = (image: (source, alt: none, format: auto) => figure(image(source, alt: alt, format: format)))
#let md-content = read("tufted-titmouse.md")
#cmarker.render(md-content, math: mitex, scope: scope)
```

会将 `"tufted-titmouse.md"` 渲染为以下内容：

#html.hr()

#let scope = (
  image: (source, alt: none, format: auto) => figure(image(source, alt: alt, format: format)),
)
#let md-content = read("tufted-titmouse.md")
#cmarker.render(md-content, math: mitex, scope: scope)

#html.hr()

`"tufted-titmouse.md"` 渲染完毕。
