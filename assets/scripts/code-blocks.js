/**
 * Enhances rendered code blocks with line numbers and a copy button.
 */
document.addEventListener("DOMContentLoaded", () => {
  const codeBlocks = document.querySelectorAll("pre > code");
  const RESET_DELAY = 2000;
  const isChinese = document.documentElement.lang
    ?.toLowerCase()
    .startsWith("zh");
  const labels = isChinese
    ? { copy: "复制", copied: "已复制", error: "复制失败" }
    : { copy: "Copy", copied: "Copied!", error: "Error" };

  // The Clipboard API only exists on secure pages (HTTPS or localhost). On
  // other pages, such as a preview opened by LAN IP, fall back to execCommand.
  function writeClipboard(text) {
    if (navigator.clipboard?.writeText) {
      return navigator.clipboard.writeText(text);
    }

    const textarea = document.createElement("textarea");
    textarea.value = text;
    textarea.setAttribute("readonly", "");
    textarea.style.position = "fixed";
    textarea.style.opacity = "0";
    document.body.appendChild(textarea);
    textarea.select();

    try {
      return document.execCommand("copy")
        ? Promise.resolve()
        : Promise.reject(new Error("execCommand copy failed"));
    } catch (error) {
      return Promise.reject(error);
    } finally {
      textarea.remove();
    }
  }

  codeBlocks.forEach((codeBlock) => {
    const pre = codeBlock.parentElement;

    // ========== Add line numbers ==========
    // Check if already processed
    if (!pre.querySelector(".line-numbers-rows")) {
      // Clone to count lines correctly handling <br>
      const clone = codeBlock.cloneNode(true);
      const brs = clone.querySelectorAll("br");
      brs.forEach((br) => {
        br.replaceWith("\n");
      });

      const text = clone.textContent;
      // Remove trailing newline if it exists to avoid extra line number
      const cleanText = text.replace(/\n$/, "");
      const lineCount = cleanText.split(/\r\n|\r|\n/).length;

      // Create line numbers container
      const rows = document.createElement("span");
      rows.className = "line-numbers-rows";

      for (let i = 1; i <= lineCount; i++) {
        const span = document.createElement("span");
        span.textContent = i;
        rows.appendChild(span);
      }

      // Insert before code block
      pre.insertBefore(rows, codeBlock);
      pre.classList.add("has-line-numbers");
    }

    // ========== Add copy button ==========
    // Check if copy button already exists
    if (pre.querySelector(".copy-button")) return;

    // Create the copy button
    const copyButton = document.createElement("button");
    copyButton.className = "copy-button";
    copyButton.type = "button";
    copyButton.textContent = labels.copy;
    let resetTimer;

    // Show feedback briefly, then restore the label. Clicking again restarts
    // the timer instead of remembering the feedback text as the label.
    const showFeedback = (text, className) => {
      clearTimeout(resetTimer);
      copyButton.textContent = text;
      copyButton.classList.toggle("copied", className === "copied");
      resetTimer = setTimeout(() => {
        copyButton.textContent = labels.copy;
        copyButton.classList.remove("copied");
      }, RESET_DELAY);
    };

    // Add click event listener
    copyButton.addEventListener("click", () => {
      // Clone the code block to handle <br> tags correctly
      const clone = codeBlock.cloneNode(true);

      // Replace <br> tags with newlines
      const brs = clone.querySelectorAll("br");
      brs.forEach((br) => {
        br.replaceWith("\n");
      });

      // Get text content (now with newlines)
      const codeText = clone.textContent;

      writeClipboard(codeText)
        .then(() => {
          showFeedback(labels.copied, "copied");
        })
        .catch((err) => {
          console.error("Failed to copy text: ", err);
          showFeedback(labels.error);
        });
    });

    // Make sure pre is positioned relatively so we can absolute position the button
    pre.style.position = "relative";

    // Append button to pre
    pre.appendChild(copyButton);
  });
});
