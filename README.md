# Tufted Blog Template

<div align="center">

[![GitHub stars](https://img.shields.io/github/stars/Yousa-Mirage/Tufted-Blog-Template?style=social)](https://github.com/Yousa-Mirage/Tufted-Blog-Template/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Ask DeepWiki](https://deepwiki.com/badge.svg)](https://deepwiki.com/Yousa-Mirage/Tufted-Blog-Template)
[![Typst](https://img.shields.io/badge/typst-239DAD.svg?&logo=typst&logoColor=white)](https://typst.app/)

[简体中文](README.md) | [English](README_en.md)

</div>

这是一个基于 [Typst](https://typst.app/) 和 [Tufted](https://github.com/vsheg/tufted) 的静态网站构建模板，手把手教你搭建简洁、美观的个人网站、博客和简历设计。

如果你想快速体验网站样式效果，可以访问 [示例网站](https://tufted-blog.pages.dev/) 。
更新记录可见 [Changelog](CHANGELOG.md) 。

![Tufted website](content/imgs/devices.webp)

> 如果你是纯萌新，很可能会遇到一些新概念，可能会第一次使用终端和命令行，别害怕，本项目不需要你有任何前置知识，十分友好。  
> 遇到不懂的概念或不会的操作，多看文档、多问 AI、多搜索。  
> 如果遇到任何问题，你可以：查看 [Wiki 文档](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki)、询问 [DeepWiki](https://deepwiki.com/Yousa-Mirage/Tufted-Blog-Template)、在 [Discussions](https://github.com/Yousa-Mirage/Tufted-Blog-Template/discussions) 中提问和讨论、在 [Issue](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues) 中提交反馈。

## ✨ 特点

- 🚀 使用 Typst 编写内容，简洁强大，编译极快
- 🎨 基于 Tufte CSS 设计，极简主义、内容至上，提供清晰、沉浸的阅读体验
- 📦 内置基于 Python 的跨平台构建脚本，支持增量编译
- 📝 支持生成 HTML 网页和 PDF 文档，支持链接到 PDF
- 🌐 内置 GitHub Actions 工作流，一键部署网站
- 🌙 支持浅色/深色模式自动选择和一键切换
- 📄 丰富的示例和文档，无需任何前置知识，[简单学习 Typst](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/Typst-%E5%BF%AB%E9%80%9F%E5%85%A5%E9%97%A8%E8%B5%84%E6%96%99) 后即可开始编写

## 📦 环境准备（仅需一次）

本项目只依赖 Typst 和 Python（推荐使用 uv 配置 Python），Typst 用于编译网页，Python 脚本用于自动化构建流程。

### 0. 事前准备

为了进行版本管理、自动构建和拥有更好的编写体验，建议准备好这些项目：

- 拥有一个 GitHub 账号
- 了解什么是终端，能够在终端中运行命令（可参考 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/%E7%BB%88%E7%AB%AF%E4%B8%8E%E5%B7%A5%E4%BD%9C%E8%B7%AF%E5%BE%84)）
- 安装 Git 以进行代码管理和远程推送（可参考 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/Git-%E5%85%A5%E9%97%A8%E6%8C%87%E5%8D%97)）
- 使用 [VS Code](https://code.visualstudio.com/) 或其他你喜欢的代码编辑器，并安装 [Tinymist](https://github.com/Myriad-Dreamin/tinymist) 插件以获得 Typst 语言支持（可参考 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/Typst-%E5%BF%AB%E9%80%9F%E5%85%A5%E9%97%A8%E8%B5%84%E6%96%99)）

### 1. 安装 Typst

> 如果你的系统已经安装 Typst CLI，可以跳过这一步。建议使用 Typst 0.15 或更新版本，以启用原生 MathML 公式导出；旧版本使用 SVG 公式回退。

[Typst](https://typst.app/) 是一个新兴的、现代化的标记语言排版系统，旨在成为 LaTeX 的现代化替代品，同时比 LaTeX 更简单易学、编译更快、使用更友好。本项目利用 Typst 实验性的 HTML 导出功能将 `.typ` 纯文本源文件编译为网页。

- **方法 1：从 [Typst 下载页面](https://typst.app/open-source/#download)直接下载可执行程序。** 你需要下载压缩包，并将其解压到一个位于 `PATH` 环境变量中的文件夹中。
  - Windows 用户 (**推荐**) 可将其解压你喜欢的路径，然后将该路径添加到 `PATH` 环境变量中，具体操作可见 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/PATH-%E7%8E%AF%E5%A2%83%E5%8F%98%E9%87%8F)。
  - macOS / Linux 用户可将其解压到 `/usr/local/bin` 或其他已添加到 `PATH` 的目录中，具体操作可见 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/PATH-%E7%8E%AF%E5%A2%83%E5%8F%98%E9%87%8F)。
- **方法 2：使用包管理器安装。**
  - Windows：
    - 使用 winget：`winget install typst`
    - 使用 Scoop：`scoop install typst`
    - 使用 Chocolatey：`choco install typst`
  - macOS (**推荐**)：
    - 使用 Homebrew：`brew install typst`
  - Linux 使用你常用的包管理器安装 (**推荐**)。

完成后打开终端，输入并运行 `typst --version`，如果显示版本号则表示安装成功。

### 2. 安装 Python

> 如果你的系统已经安装 Python >= 3.10，也可以跳过这一步。

本项目使用一个 Python 脚本 `build.py` 来自动化构建流程。构建脚本只使用 Python 标准库，需要 Python >= 3.10。为了简化 Python 环境配置，推荐使用 [**uv**](https://docs.astral.sh/uv/) 来运行脚本。uv 是一个速度极快的 Python 包和项目管理器，可以简化 Python 安装、环境依赖管理和脚本运行。

你可以按照下面的说明安装 uv：

- Windows：打开终端，运行以下命令：

  ```bash
  powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
  ```

- macOS/Linux：打开终端，运行以下命令：

  ```bash
  curl -LsSf https://astral.sh/uv/install.sh | sh
  ```

- 或使用[官方文档](https://docs.astral.sh/uv/getting-started/installation)提到的其他方法。

安装完成后，你可以在终端中运行 `uv --version` 来验证安装是否成功。一旦 uv 安装成功，你不再需要手动安装 Python、操心环境问题，uv 会搞定一切。

## 🚀 快速开始

整个模板工作流程如下所示：

```plaintext
使用本模板创建你的 GitHub 仓库
  ↓
将你的仓库克隆到本地
  ↓
修改 .typ 文件
  ↓
运行 build.py
  ↓
本地预览（preview）
  ↓
满意后 git push 到你的 GitHub 仓库
  ↓
GitHub Actions 自动部署
  ↓
访问 username.github.io
```

### 1. 克隆项目

1. 点击本页面右上角的绿色按钮 [Use this template] -> Create a new repository，将这个模板复制到你自己的仓库中，**（非常重要）并将仓库命名为 `<your-github-username>.github.io`**。
2. 将你自己的仓库代码克隆到你的电脑上。首先你需要选择一个文件夹作为你的工作目录，然后**在该路径下**打开终端，运行以下命令（将 `<your-github-username>` 替换为你的 GitHub 用户名）：

```bash
git clone https://github.com/<your-github-username>/<your-github-username>.github.io.git
```

例如，如果我想要在 `D:\My-Website\` 目录下存放网站项目，则首先进入 `D:\`，在该路径下打开终端，然后运行：

```bash
git clone https://github.com/Yousa-Mirage/Yousa-Mirage.github.io.git
```

这会创建 `D:\Yousa-Mirage.github.io\` 文件夹，并将项目文件下载到该目录下。接下来你可以重命名该文件夹为你喜欢的名字，例如 `D:\My-Website\`。这就是我们以后的本地网站项目目录，我们将在其中编辑文档、运行构建脚本、与 GitHub 远程仓库相联系。

### 2. 构建网站

进入你的网站项目目录，**在当前路径下**打开终端并运行以下命令：

```bash
uv run build.py build
```

如果你没有安装 uv，也可以直接使用 Python 运行脚本（先运行 `python --version`，确认该命令对应 Python >= 3.10）：

```bash
python build.py build
```

此命令会将 `content/` 下的 `.typ` 文件对应编译为 HTML 或 PDF 文件，并将静态资源复制到 `_site/` 目录。文件名中包含 `pdf`（不区分大小写）的文件只编译为 PDF，其余文件编译为 HTML。`_site/` 目录就是你的网站在本地的样子。在你修改文件后，重新运行该命令即可**增量编译**。

如需清理旧产物并完整重建，可运行 `uv run build.py build --force`。配置 `website-url` 后，完整构建流程还会生成 `sitemap.xml` 和 `robots.txt`；配置 `feed-dir` 且有符合条件的文章时，还会生成 `feed.xml`。

### 3. 本地预览

日常写作时，推荐使用 `watch` 命令一键启动增量构建与实时预览：

```bash
uv run build.py watch

# 或者直接使用 Python 运行
python build.py watch
```

命令启动后会先执行一次完整构建，随后自动在浏览器中打开 `http://localhost:8000`。当你修改并保存 `content/`、`assets/`、`tufted-lib/` 或 `config.typ` 中的内容时，会自动触发增量构建并刷新页面。按 `Ctrl+C` 可停止服务。

默认网页（对应 `content/` 目录下的源文件）中包含了详细的文档说明与排版示例，你可以直接修改这些文件来体验实时预览效果。

如果你只想查看已构建好的网站（不监听文件修改），可以单独运行 `preview` 命令：

```bash
uv run build.py preview

# 或者直接使用 Python 运行
python build.py preview
```

<details>
<summary>预览机制与参数说明</summary>

* **自动刷新机制**：预览服务会优先尝试运行 `uvx livereload _site -p 8000`，将 `_site/` 作为网站根目录并在修改后自动刷新浏览器；若环境中未找到 `uvx`，则会回退至 Python 内置的 `http.server`（此时修改文件后需手动刷新浏览器）。
* **自定义端口与浏览器行为**：默认使用 `8000` 端口并自动打开浏览器。`watch` 和 `preview` 均支持通过 `-p/--port` 指定端口，或添加 `--no-open` 禁用自动打开浏览器：
  ```bash
  uv run build.py watch -p 12345 --no-open
  ```
* **旧产物清理**：在 `watch` 监听期间删除或重命名页面源文件，会自动清理对应的旧构建产物。若在启动监听前就已删除了源文件，可运行 `uv run build.py build --force` 强制重新构建并清理本地残留文件。

</details>

默认模板的在线效果可参考 [示例网站](https://tufted-blog.pages.dev/)。如果你刚开始接触 Typst，可以参考项目 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/Typst-%E5%BF%AB%E9%80%9F%E5%85%A5%E9%97%A8%E8%B5%84%E6%96%99) 的资料快速入门。

### 4. 使用 Typst 编写网页与部署网站

在了解网页结构和如何编写后，你就可以将 `content/` 中的内容替换为你自己的内容，从而搭建你自己的网站。

1. **修改配置**：编辑 `config.typ` 设置网站标题和导航栏，还可以在 `assets/` 下放置一个 `favicon.ico` 文件作为你网站的标签页图标。
2. **添加文章**：在 `content/` 下创建新的 `.typ` 文件，可以参考目前的 `content/` 获得示例。博客文章通常放在 `content/Blog/文章目录/index.typ`，并在 `content/Blog/index.typ` 中手动添加 `tufted.blog-entry()` 条目。
3. **生成 PDF**：如果文件名中包含 `pdf`（不区分大小写，如 `CV-PDF.typ`），构建脚本会将其编译为 PDF，而不是 HTML。你可以在网页中添加链接指向该 PDF。
4. **部署网站**：在你的 GitHub 仓库中**将 Pages 的 `Build and deployment > Source` 设置为 `GitHub Actions`**，然后将修改后的内容推送到 GitHub，GitHub Actions 会自动构建、部署、更新网站。具体内容可参考 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/GitHub-Pages-%E9%83%A8%E7%BD%B2%E7%BD%91%E7%AB%99)。

### 5. 项目更新

本模板提供一个 `Update` GitHub Actions 工作流，用于从上游模板仓库（也就是本仓库）导入功能更新，具体内容请参考 [Wiki 页](https://github.com/Yousa-Mirage/Tufted-Blog-Template/wiki/更新项目)。

## 📂 项目结构

```plaintext
Tufted-Blog-Template/
├── .github/workflows      # GitHub Actions 自动构建、部署
├── _site/                 # 构建输出目录 (自动生成)
├── assets/                # 静态资源 (CSS、JS、字体、图标等)
│   ├── tufted.css             # 主样式表
│   ├── theme.css              # 浅色/深色主题样式
│   ├── custom.css             # 自定义样式表（用户可编辑）
│   └── scripts/              # 内置 JavaScript 脚本
│       ├── code-blocks.js         # 代码块复制与行号
│       ├── format-headings.js     # 标题格式化
│       ├── theme-toggle.js        # 主题切换
│       ├── marginnote-toggle.js   # 移动端侧注展开与收起
│       ├── cite-margin.js         # 文献引用侧注
│       ├── sidenote-layout.js     # 桌面端侧注布局
│       ├── toc.js                 # 浮动目录
│       ├── back-to-top.js         # 返回顶部
│       └── math-copy.js           # 复制 MathML 公式
├── content/               # 网站内容源文件 (.typ)
│   ├── index.typ               # 网站首页
│   ├── Blog/                   # 博客页
│   ├── CV/                     # 简历页
│   ├── Docs/                   # 编写文档页
│   └── .../                    # 可自行修改或添加其他页面
├── tufted-lib/            # Typst 样式库和功能模块
│   ├── custom-syntaxes/       # Just、Mermaid、JSON5、JSONC 语法高亮
│   ├── tufted.typ             # 主模板和配置
│   ├── tags.typ               # 标签收集、导航与聚合页
│   ├── layout.typ             # 页面布局定义
│   ├── metadata.typ           # SEO 元数据与 RSS 链接
│   ├── byline.typ             # 文章作者、日期与额外信息
│   ├── text-style.typ         # 文字样式（颜色）转换
│   ├── blog-entry.typ         # 博客索引条目
│   ├── links.typ              # 链接行为
│   ├── math.typ               # 数学公式处理
│   ├── figures.typ            # 图片和图表处理
│   ├── refs.typ               # 参考文献处理
│   └── notes.typ              # 脚注和侧边注处理
├── build.py               # Python 构建脚本
└── config.typ             # 网站全局配置
```

## 🔗 说明

本模板基于 [Vsevolod Shegolev](http://vsheg.com/) 开发的 Typst 包 [Tufted](https://github.com/vsheg/tufted)，并进行了一些样式和功能修改以更好的支持中文内容，主要包括：

- 修改部分文本样式以适应中文排版习惯
- 微调了大量样式细节，增强了深色模式，优化了各种元素的显示效果
- 目录跳转支持
- 优化代码块样式，增加行号和复制功能
- 增加 Python 构建脚本，从而支持跨平台构建
- 增加 PDF 构建支持，允许编译 PDF 文档并链接到网页
- 增加了网站标签页图标支持
- 添加了详细的使用说明和代码注释，帮助用户快速开发
- ......

本模板项目基于 [MIT License](https://github.com/Yousa-Mirage/Tufted-Blog-Template/blob/main/LICENSE) 开源。

相关链接：

- [Tufted Typst on GitHub](https://github.com/vsheg/tufted)
- [Typst Universe](https://typst.app/universe/package/tufted)
- [Tufte CSS](https://edwardtufte.github.io/tufte-css/)
- [tufted.vsheg.com](https://tufted.vsheg.com) — Tufted 包作者提供的在线演示网站和简单文档
