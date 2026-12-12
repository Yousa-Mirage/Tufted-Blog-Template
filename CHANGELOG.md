# 更新日志

[English version](CHANGELOG_en.md)

## 开发阶段

开发中的更新内容将在此记录。

- 功能：支持在网页中使用 `#text(font: ...)` 设置字体，新增 `fonts` 参数加载网页字体文件或字体样式表，字体缺失时回退到网站默认字体
- 功能：支持在网页中使用 `#text(size: ...)` 设置文字大小，转换为相对周围文字的 `em` 大小
- 功能：支持在网页中使用 `#text(fill: ...)` 设置文字颜色，深色模式下自动提亮偏暗的颜色
- 功能：新增文章 `tags` 和索引页 `tag-index`，自动生成标签聚合页，提供标签侧栏、文章标签链接和移动端布局 (#53)
- 功能：新增 `build.py watch` 命令，一键启动本地预览，保存后自动增量构建 (#56)
- 功能：RSS 新增全文输出 (#50)
- 功能：新增 `favicon` 参数，支持自定义 ICO 标签页图标，默认仍为 `/assets/favicon.ico`
- 功能：配置 RSS 后，在导航栏显示 RSS 订阅图标 (#51)
- 功能：新增 `header-icons` 参数和 `tufted.icon-link()` 函数，支持在导航栏添加自定义 SVG 图标链接
- 修复：带编号公式的“复制 MathML”提示改为显示在左侧，不再遮挡公式编号
- 修复：在非 HTTPS 页面中，代码块复制按钮在剪贴板 API 不可用时改用备用方式复制
- 修复：`.DS_Store`、`Thumbs.db` 等系统文件不再被复制到网站中，也不再触发自动构建
- 修复：`build.py assets` 也会复制 `content/` 中的图片等资源文件
- 修复：本地预览服务器只监听 `127.0.0.1`，不再对局域网开放
- 修复：删除 `website-url` 后，同时移除之前生成的 `sitemap.xml` 和 `robots.txt`（保留 `content/` 中手动放置的同名文件）
- 修复：RSS 生成失败时显示实际的错误原因，不再提及已移除的 feedgen 库
- 修复：sitemap 的 `lastmod` 改用页面的 `date`，未设置日期的页面不再写入无意义的构建时间
- 修复：`css` 和 `js-scripts` 参数也接受单个路径字符串；修正文档中缺少末尾逗号、实际为字符串的单元素数组示例
- 修复：目录项不再包含标题中的脚注编号和旁注文字；向上滚动时，目录高亮会及时切换回上一节
- 修复：标题中的公式、代码、脚注编号和旁注不再被套用英文标题样式，也不再向 MathML 中插入 HTML 元素
- 修复：代码复制按钮、返回顶部按钮、主题切换按钮和公式复制提示按页面语言显示中文或英文；`zh-CN` 等语言代码也会显示中文的 RSS 标签
- 修复：快速连续点击代码块的复制按钮后，按钮不再一直显示“Copied!”；复制失败后也会恢复原状
- 修复：`blog-entry` 不再给 `CV.pdf` 等文件和 `#intro` 等锚点追加斜杠，带锚点或查询参数的路径会在正确位置补上斜杠
- 修复：`mailto:`、`tel:` 等链接不再在新标签页打开，以 `http` 开头的站内相对路径不再被当作外部链接
- 修复：构建时显示 Typst 警告（忽略 HTML 导出的实验特性提示和网页字体缺失提示），同一错误在多个页面中只显示一次
- 修复：带编号的块级公式在网页中显示编号，与引用中的编号一致
- 修复：图表标题遵循 `numbering` 和 `supplement` 设置，`numbering: none` 时不再显示“图 0”
- 修复：页面 `title`、`author` 和 `description` 使用富文本内容时不再编译失败，元数据中转换为纯文本；未设置标题时 `og:title` 回退到网站标题
- 修复：使用 `#footnote(<label>)` 重复引用同一脚注时不再编译失败，并链接到已有的旁注
- 修复：增量构建改用 Typst 记录的实际依赖，修改父目录 `index.typ`、子目录中的图片或其他被读取的文件后会正确重新编译；删除的页面和资源会从 `_site/`、sitemap 和 RSS 中移除
- 修复：独立页面（如 `content/about.typ`）的 canonical、`og:url` 和 sitemap 网址改为实际的 `/about.html`，非 ASCII 路径的网址会进行百分号编码
- 修复：`../` 开头的站内相对链接和带 `#` 锚点的 `.html` 链接不再在新标签页打开
- 性能：静态资源改为增量同步，只复制新增或修改过的文件，不再每次删除并重新复制 `_site/assets/`
- 性能：除主题脚本外，内置脚本和自定义脚本改为 `defer` 加载，不再阻塞页面渲染
- 性能：页面并行编译，示例站点的完整构建时间缩短一半以上
- 样式：优化原生 `#quote()` 的 HTML 输出样式，默认显示为左对齐的无引号引用块，署名单独右对齐
- 重构：将导航图标和内置脚本分别整理到 `assets/icons/` 和 `assets/scripts/`，保留自定义脚本路径兼容性
- 文档：更正层级继承的说明：`#show: template.with()` 只作用于当前页面，需要用 `#let template = template.with()` 才能让子页面继承
- 杂项：部署流程固定使用 Typst 0.15.x，并避免多次部署同时进行
- 杂项：添加 VS Code 项目配置，将 Tinymist 目标设为 HTML，并关闭保存时自动导出 PDF

## v1.4.0

- 功能：目录默认收起为左侧短横线，点击展开，支持当前章节高亮、窄屏显示和明暗主题
- 功能：将 `#line()` 渲染为 HTML 横向分隔线，PDF 保留原生行为
- 功能：新增 `margin-citations` 参数，将 APA 等 author-date 风格引用的完整条目显示在边栏中 (#24, @lukezed)
- 功能：通过自定义 Sublime 语法定义为代码块新增 Justfile、Mermaid、JSON5 和 JSONC 语法高亮支持
- 修复：修复了段落块中的数学公式样式 (#43, @karuboniru)
- 修复：修复了移动端的博客索引宽度 (#45, @karuboniru)
- 修复：限制宽表格不超出正文栏，并在超宽时提供横向滚动
- 修复：消除桌面端独立 `margin-note` 在正文中的占行，避免标题下方出现多余空行
- 修复：改进边注定位和嵌套布局，避免嵌套边注重叠 (#44, @karuboniru)
- 修复：保留边栏引用前的中文标点

## v1.3.0

- 功能：支持 Typst 0.15 及之后版本的 HTML MathML 公式导出，并兼容旧版本的 SVG 公式样式（[#40](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/40)）
- 功能：为行内和块级公式添加点击复制 MathML 功能
- 修复：修复了 `tufted.full-width()` 的居中和宽度显示

## v1.2.0

- 功能：在文章第一个一级标题下方显示作者、日期和可选的额外信息（[#35](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/35), [@tortrixx](https://github.com/tortrixx)）
- 功能：新增导出的 `tufted.blog-entry()` 函数，用于生成带日期栏的博客索引条目，效果预览见 [Blog 页面](https://tufted-blog.pages.dev/Blog/)
- 功能：优化了图片加载逻辑，图片转为静态资源并默认懒加载（[#31](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/31), [@CST-Cat](https://github.com/CST-Cat)）
- 修复：优化了目录显示效果（[#39](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/39), [@CST-Cat](https://github.com/CST-Cat))
- 修复：调整返回顶部按钮的 DOM 标识，避免被误拦截
- 修复：在 template-sync 中排除了 `CHANGELOG.md` 和 `CHANGELOG_en.md`

## v1.1.0

- 功能：引入了基于 [actions-template-sync](https://github.com/marketplace/actions/actions-template-sync) 的自动更新工作流（[#28](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/28), [@HerveyB3B4](https://github.com/HerveyB3B4)）
- 功能：添加了返回顶部按钮（[#32](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/32)）
- 功能：增加了 Blog 的 Entry 函数，用于在博客索引页面显示博客条目（感谢 [@etiennebacher](https://github.com/etiennebacher)）
- 功能：为 ≥3 个二级标题的页面自动生成目录
- 修复：修复主题切换问题，重新打开网页时会自动跟随系统主题，而不是使用上次手动选择的主题
- 重构：将主题切换按钮元素从 JS 脚本中插入移动到 Typst 生成（感谢 [@etiennebacher](https://github.com/etiennebacher)）
- 杂项：使用 biome 进行了代码检查和格式化。

## v1.0.0

- 功能：在新标签页中打开外部链接和 PDF 链接（[#15](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/15), [@yanwenwang24](https://github.com/yanwenwang24)）
- 功能：增加了丰富的 SEO 元数据支持，具体内容见[网站配置](https://tufted-blog.pages.dev/Docs/website-config/)（[#16](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/16), [#17](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/17), [@yanwenwang24](https://github.com/yanwenwang24)）
- 功能：增加了 RSS 订阅支持，具体内容见[网站配置](https://tufted-blog.pages.dev/Docs/website-config/)（[#19](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/19), [@ghost-him](https://github.com/ghost-him)）
- **BREAKING**：现在应该在 `config.typ` 中使用 `website-title` 参数来设置网站标题，对于每个页面的标题，仍然使用 `title` 参数
- 样式：统一了 `table` 和 `figure>table` 的显示效果，实现了居中和自动列宽
- 修复：强制构建时未清理旧文件的问题
- 重构：将最低支持的 Python 版本更新至 3.10
- 重构：调整了 `tufted-lib/tufted.typ` 中的 `tufted-web` 模板函数
  - 将默认 CSS 与 JS 硬编码在函数内部，参数只用来接收自定义文件
  - 在函数内部将`icon` 硬编码为 `/assets/favicon.ico`
  - **BERAKING**：移除了 `icon`、`page-path` 参数，`lang` 默认值改为 `zh`

## v0.5.0

- 优化了移动端的边栏显示效果（[#14](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/14)），为边栏内容添加了灰色背景，同时：
  - `footnote` 在移动端默认折叠，点击序号可以展开
  - `marginnote`、`figure-caption` 在移动端默认展开
- 略微缩小了 `article` 元素的上下边距
- 修复了行内公式会受 `p { text-indent: 2em; }` 影响的问题（[#12](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/12)）
- 修复了内容不足时仍然显示滚动条的问题（[#13](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/13)）
- 修复了公式在移动端显示位置不正确的问题
- 修复了图片在移动端会被拉伸且不居中的问题

## v0.4.0

- 优化了切换按钮的位置，增加了距右侧边缘的距离
- 调整了图片、表格的显示效果，在正文栏内默认居中
- 修复了链接下划线可能粗细不一致的问题
- 修复了 `#quote-box()` 超出正文宽度的问题
- 将 GitHub Actions 工作流由 Makefile 迁移至 uv

## v0.3.0

- 深色模式升级：添加了美观的浅色/深色模式切换按钮，并彻底优化了深色模式下的显示效果
- 为超长公式块添加了横向滚动条，支持滑动查看完整公式
- 优化了代码块的横向滚动条体验
- 脚本合并：合并了 `assets/copy-code.js` 和 `assets/line-numbers.js`，统一为单个脚本 `assets/code-blocks.js`
- 样式整合：清理了 CSS 文件结构，将 `assets/custom.css` 中的自定义样式完全整合至 `assets/tufted.css` 中，保持 `assets/custom.css` 空白

## v0.2.0

- 支持了自定义网站 header 和 footer 元素，可访问 [示例网站](https://tufted-blog.pages.dev/) 查看效果 ([@batkiz](https://github.com/batkiz))
- 添加了交叉引用跳转功能
- 优化了表格边框样式，现在会生成美观的 HTML 表格，可访问 [示例网站](https://tufted-blog.pages.dev/Docs/typst-example/#tbl1) 查看效果
- 优化了块级公式的显示效果
- 修复了 FireFox 下公式显示异常的问题
- 使 footer 始终位于页面底部
- 将 [`tufted`](https://github.com/vsheg/tufted) 的源代码直接集成进项目
- 使用 `#html.script()` 嵌入 js 脚本，从而支持方便的脚本扩展 ([@batkiz](https://github.com/batkiz))

## v0.1.1

- 优化了深色模式效果

## v0.1.0

- 初次发布
