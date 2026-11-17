// =====================================================================
// JSON EXPORT — the same content as the PDFs, as data for ledent.dev.
// Build: `make json`  ->  cv.json
//
// content/content.typ stays the single source of truth. This file only
// converts Typst markup ([...] blocks) to Markdown-flavoured strings:
//   *bold* -> **bold**    _emph_ -> _emph_    #link(url)[x] -> [x](url)
// =====================================================================
#import "content/content.typ": cv

#let to-md(it) = {
  if it == none { none }
  else if type(it) == str { it }
  else if type(it) == array { it.map(to-md) }
  else if type(it) == dictionary {
    let out = (:)
    for (k, v) in it { out.insert(k, to-md(v)) }
    out
  }
  else if type(it) == content {
    let f = it.func()
    if f == text { it.text }
    else if f == strong { "**" + to-md(it.body) + "**" }
    else if f == emph { "_" + to-md(it.body) + "_" }
    else if f == link { "[" + to-md(it.body) + "](" + it.dest + ")" }
    else if f == smartquote { if it.double { "\"" } else { "’" } }
    else if f == linebreak { "\n" }
    else if it.has("children") { it.children.map(to-md).join("") }
    else if it.has("body") { to-md(it.body) }
    else if it.has("text") { it.text }
    else { " " } // space and other spacing elements
  }
  else { str(it) }
}

#metadata(to-md(cv)) <cv>
