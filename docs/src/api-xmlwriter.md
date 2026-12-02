---
title: XMLWriter
lead: Build XML documents: elements, attributes, text, comments, CDATA, namespaces and output.
---

## XMLWriter Class

Build XML documents with optional pretty-printing. Output is collected in memory until you call `output()` or `save()`.

### Configuration

| Method | Description |
|--------|-------------|
| `setIndent(cNewIndent)` | Set indentation string (default: two spaces) |
| `setPrettyPrint(lFlag)` | Enable/disable indentation and line breaks (default: true); affects content added after the call |
| `setVersion(cVer)` | Set XML version used by the declaration (default: "1.0") |
| `setEncoding(cEnc)` | Set encoding used by the declaration (default: "UTF-8") |
| `setStandalone(lFlag)` | Add `standalone="yes"` to the declaration created by `addDeclaration()` |

### Declaration and Processing Instructions

| Method | Description |
|--------|-------------|
| `addDeclaration()` | Add `<?xml version="..." encoding="..."?>` declaration |
| `addPI(cTarget, cPIData)` | Add processing instruction `<?target data?>` |

### Elements

Attribute lists are lists of `[name, value]` pairs. Text and attribute values are escaped.

| Method | Description |
|--------|-------------|
| `startElement(cTag)` | Open element (must close with `endElement()`) |
| `startElementAttrs(cTag, aAttrs)` | Open element with attributes |
| `endElement()` | Close most recent open element (prints a warning if none is open) |
| `addElement(cTag, cText)` | Add complete element with text |
| `addElementAttrs(cTag, cText, aAttrs)` | Add element with attributes and text |
| `addEmptyElement(cTag)` | Add self-closing element `<tag/>` |
| `addEmptyElementAttrs(cTag, aAttrs)` | Add self-closing element with attributes |
| `addRawElement(cTag, cRawContent)` | Add element with unescaped content |

### Text, Comments, CDATA

| Method | Description |
|--------|-------------|
| `addText(cText)` | Add escaped text content on its own line |
| `addRawText(cText)` | Add unescaped text as is (no indentation or line break) |
| `addComment(cText)` | Add `<!-- comment -->` |
| `addCDATA(cText)` | Add `<![CDATA[...]]>` |

### Namespaces

| Method | Description |
|--------|-------------|
| `startElementNS(cPrefix, cLocalName, cNSURI)` | Open `<prefix:localName xmlns:prefix="uri">` (close with `endElement()`) |
| `addElementNS(cPrefix, cLocalName, cText)` | Add `<prefix:localName>text</prefix:localName>` (no `xmlns` declaration) |

### Convenience

| Method | Description |
|--------|-------------|
| `addElements(aList)` | Add one element per `[tag, text]` pair |
| `addFromList(cTag, aList)` | Add element `cTag` with children from `[tag, value]` pairs: a string value adds an element, a list value adds a nested structure (other values are skipped) |
| `addListAsElements(cTag, aItems)` | Add one `cTag` element for each item (items are converted to strings) |

### Output and State

| Method | Description |
|--------|-------------|
| `output()` | Return the XML as a string |
| `toString()` | Alias for `output()` |
| `save(cFileName)` | Save to file, adding a declaration if `addDeclaration()` was not called; returns true if the file exists |
| `count()` | Return the number of open elements |
| `closeAll()` | Close all open elements |
| `reset()` | Clear the content and open elements (settings are kept) |

The configuration and building methods (including `closeAll()` and `reset()`) return `self`, so they can be chained. `output()`, `toString()`, `save()` and `count()` return values.


