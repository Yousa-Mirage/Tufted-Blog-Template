#import "../index.typ": template, tufted
#show: template.with(
  title: "网站配置",
  description: "网站配置文档",
)

= 网站配置

== 模板结构

模板主要由 5 个部分组成：

- `config.typ` - 核心布局配置文件
- `content/` - 存储所有网页内容
- `assets/` - 存储共享的资源，例如全局 CSS、JS 脚本、图标等
- `tufted-lib/` - Typst 样式库和功能模块
- `build.py` - 构建网站的 Python 脚本

== 可用函数

`tufted` 包目前提供了以下三个函数：

- `tufted-web` - 主模板，用于创建网页
- `margin-note` - 在边栏中放置内容
- `full-width` - 将内容放在全宽容器中
- `icon-link` - 创建带单色 SVG 图标的链接

具体使用见 #link("../typst-example/")[Typst 功能速览与样例]。

== 主要配置

在 `config.typ` 中，你可以通过改变导入的 `tufted-web` 模板参数来定义自己的模板，该模板会被后续所有页面继承（即全局默认配置）。

=== 基本参数

`tufted-web()` 函数包含 `title`、`description`、`author`、`date` 等元数据参数。这些参数会被用于生成页面的元数据。当页面设置了 `date` 或 `extra-info` 时，模板也会在第一个一级标题下方显示作者、日期和额外信息。

`header-links` 参数用于定义顶部导航栏的链接和标签。它是一个字典，键是链接的路径，值是链接的标签。

`header-icons` 参数用于在导航栏右侧添加图标链接。使用 `tufted.icon-link` 创建图标链接，SVG 通过 CSS 遮罩显示，因此会跟随主题颜色；图标应为单色 SVG。

```typst
#let template = tufted.tufted-web.with(
  header-icons: (
    tufted.icon-link(
      url: "https://github.com/yourname",
      icon: "/assets/icons/github.svg",
      label: "GitHub",
    ),
    tufted.icon-link(
      url: "mailto:you@example.com",
      icon: "/assets/icons/mail.svg",
      label: "邮箱",
    ),
  ),
)
```

`icon` 接受以 `/` 开头的网站路径或 HTTPS URL。`label` 同时用作悬停提示和无障碍名称。用户自定义的 SVG 文件放在自己的 `assets/icons/` 中即可。

`lang` 参数用于定义网站的语言，这将被用于设置 HTML 的 `lang` 属性，默认为 `zh` （中文）。不同的语言设置可能会导致字体的不同。

```typst
#import "tufted-lib/tufted.typ"

#let template = tufted.tufted-web.with(
  // 顶部导航栏的链接和标签
  header-links: (
    "/": "首页",
    "/Blog/": "博客",
    "/CV/": "简历",
    "/Docs/": "文档",
  ),
  title: "我的个人网站",
  description: "我的个人网站描述",
  author: "我的名字",
  lang: "zh",
)
```

=== 文章标签与聚合页面

在文章的模板参数中填写 `tags`：

```typst
#show: template.with(
  title: "正态分布",
  date: datetime(year: 2025, month: 10, day: 30),
  tags: ("数学", "统计学"),
)
```

在博客索引页（例如 `content/Blog/index.typ`）开启标签聚合：

```typst
#show: template.with(
  title: "Blog",
  tag-index: "/Blog/",
)
```

构建完成后，索引页右侧将显示标签及文章数；移动端则显示在文章列表上方。文章标题下的标签可以跳转到对应聚合页。

- `tags` 是字符串数组。首尾空白会移除，空标签会忽略，大小写不同的标签会合并。
- `tag-index` 是以 `/` 开头和结尾的网站目录，收集该目录下所有带标签的文章。
- 设置 `tag-index` 的页面不能同时设置 `tags`。

=== SEO 参数

SEO (Search Engine Optimization，搜索引擎优化) 参数用于优化网站在搜索引擎中的可见性。模板提供以下参数（均为可选）：

- `website-url` - 网站的根 URL，用于生成绝对链接
- `image-path` - 网站的默认图片路径，用于生成 Open Graph 图片（相对路径或网络资源均可）

一旦设置了 `website-url`，构建脚本会自动为每个页面生成准确的绝对链接，确保 SEO 友好。

```typst
#let template = tufted.tufted-web.with(
  // 顶部导航栏的链接和标签
  ...,
  website-url: "https://example.com",
  image-path: "/assets/image.png",
  ...,
)
```

默认的 `sitemap.xml` 文件会被生成在网站根目录下，你可以通过 `https://example.com/sitemap.xml` 访问该文件。

=== RSS 订阅参数

你可以通过 `feed-dir` 参数开启 RSS 订阅功能（同时必须提供 `website-url` 参数）。该参数接受一个字符串数组，数组中的每个字符串代表一个需要被收录进 RSS 订阅源的目录路径（相对于 `content/` 目录）。

此外，你还可以通过 `website-title` 参数设置 RSS 订阅源的标题，若未设置则会默认使用 `title` 参数。

```typst
#let template = tufted.tufted-web.with(
  ...,
  // 开启 RSS 订阅，收录 Blog 目录下的文章
  feed-dir: ("Blog/",),

  // RSS 订阅源标题
  website-title: "我的博客订阅",
  ...,
)
```

如果针对 `Blog/` 目录下的文章开启了 RSS 订阅功能，那么该路径下的所有文章页面都必须填写 `title`、`description`、`date` 等元数据。

一切配置正确后，构建脚本会自动生成 RSS 订阅源文件 `feed.xml`，你可以通过 `https://example.com/feed.xml` 访问该订阅源。

=== 边栏参考文献

`margin-citations` 参数默认为 `false`。设为 `true` 后，正文中每个引用对应的完整参考文献条目会显示在边栏中，同一来源只在第一次引用时显示；移动端默认折叠，点击引用展开。该功能适用于 APA 等 author-date 风格，页面中需要调用 `bibliography()`。边栏条目复制自文末的文献列表，因此建议通过 `bibliography()` 的 `style` 设置格式（正文引用默认跟随它）；若只设置 `cite` 的 `style`，文末列表和边栏条目仍会使用默认格式。

```typst
#let template = tufted.tufted-web.with(
  margin-citations: true,
)
```

=== 网页字体

在页面中可以直接使用 `#text(font: "字体名")[...]` 设置字体。访客的设备上不一定装有该字体，因此需要通过 `fonts` 参数告诉网站从哪里加载。`fonts` 是一个字典，键是字体名（需与 `text(font: ...)` 中的名称一致，不区分大小写），值是字体地址：

- 字体文件（`.woff2`、`.woff`、`.ttf`、`.otf`）：模板会为其生成 `@font-face` 规则。可以把字体文件放在 `assets/fonts/` 中，并使用以 `/` 开头的路径。
- 其他地址会作为样式表加载，例如 Google Fonts 或 CDN 提供的字体样式表。

```typst
#let template = tufted.tufted-web.with(
  fonts: (
    // 自托管的字体文件
    "Inter": "/assets/fonts/Inter-Regular.woff2",
    // CDN 提供的字体样式表
    "LXGW WenKai": "https://cdn.jsdelivr.net/npm/lxgw-wenkai-webfont@1.7.0/lxgwwenkai-regular.css",
  ),
)
```

中文字体文件通常体积较大，建议使用按字符范围切片的字体样式表（如 Google Fonts 或 `lxgw-wenkai-webfont` 等 CDN 包），浏览器只会下载页面实际用到的部分。如果字体加载失败，文字会回退到网站的默认字体。

浏览器只在页面用到某个字体时才下载字体文件，但字体样式表会在每个页面加载。如果只有个别页面使用某个字体，可以只在该页面的 `template.with(fonts: ...)` 中设置。注意页面中的 `fonts` 会整体替换全局设置。

=== 自定义样式和脚本

见 #link("../custom-styling/")[自定义样式与脚本]。

=== 自定义 Header 和 Footer

你可以通过 `header-elements` 和 `footer-elements` 参数来自定义页面顶部和底部元素，两个参数均接受内容数组，内容之间以换行分隔：

```typst
#let template = tufted.tufted-web.with(
  header-links: (
    "/": "首页",
    "/Blog/": "博客",
  ),
  title: "我的网站",

  // 自定义 header 元素（显示在导航栏上方）
  header-elements: (
    [你好 Ciallo～(∠・ω< )⌒☆],
    [欢迎访问我的博客],
  ),

  // 自定义 footer 元素（显示在页面底部）
  footer-elements: (
    [© 2026 我的名字. ],
    [#link("mailto:example@example.com")[联系我]],
  ),
)
```

== 层级结构与继承

该网站模板的配置采用层级结构，基于 Typst 的导入/重导出机制实现。

首先，我们在项目根目录的 `config.typ` 中定义了一个 `template` 函数。该函数包含了网站的全局默认配置，包括网站标题、网站链接等。

网站的所有内容（包括首页、栏目页、具体文章等）全部位于 `content/` 目录中。`content/index.typ` 是网站首页，该文件顶部通过

```typ
#import "../config.typ": template, tufted
#show: template
```

导入了我们在 `config.typ` 中定义好的 `template` 函数，从而继承了所有的默认配置。

`content/` 目录中所有的 `**/index.typ` 文件都会成为可访问的页面，其路径对应文件夹的路径（例如 `content/Blog/index.typ` → `example.github.io/Blog`）。所有子页面均从其父目录的 `../index.typ` 中导入 `template` 和 `tufted`，从而实现层层继承，无需重复定义模板。

你可以在任何页面中使用 `.with()` 修改当前页面的参数。例如，要修改当前页面的标题、描述并添加文章日期，可以这样：

```typst
#import "../index.typ": template, tufted
#show: template.with(
  title: "新标题",
  description: "新描述",
  date: datetime(year: 2026, month: 1, day: 29),
  extra-info: [写于北京市东城区，雪来临时。],
)
```

`#show: template.with(...)` 只作用于当前页面，子页面导入的仍是父目录中原来的 `template`。如果希望某个栏目下的所有子页面都使用新的设置，需要先用 `#let` 重新定义 `template`，子页面导入时就会得到修改后的版本：

```typst
// content/Blog/index.typ
#import "../index.typ": template, tufted
#let template = template.with(lang: "en") // Blog 及其所有子页面都会继承
#show: template.with(title: "Blog") // 只作用于当前页面
```

== 自定义网站图标

默认使用 `assets/favicon.ico`。也可以在 `config.typ` 中设置 `favicon: "/assets/my-icon.ico"`，将图标放在对应位置。图标必须是 `ico` 文件；使用以 `/` 开头的文件路径，确保子页面也能正确加载。
