---
title: XMLNode
lead: The nodes of a parsed document: properties, navigation, searching, queries and modification.
---

## XMLNode Class

Represents a node in the parsed XML tree. `xmlParse()` returns the root element as an `XMLNode`.

### Node Types

| Constant | Value | Description |
|----------|-------|-------------|
| `XML_ELEMENT` | 1 | Element node |
| `XML_TEXT` | 2 | Text node |
| `XML_COMMENT` | 3 | Comment node |
| `XML_CDATA` | 4 | CDATA section |
| `XML_PI` | 5 | Processing instruction (`cTag` holds the target, `cText` the data) |
| `XML_DOCUMENT` | 6 | Defined for completeness; not created by the parser |

### Properties

| Property | Description |
|----------|-------------|
| `nType` | Node type constant |
| `cTag` | Tag name (elements) or target (processing instructions) |
| `cText` | Text content (text, comment, CDATA, processing instruction) |
| `aAttrs` | Attributes list of `[name, value]` pairs |
| `aChildren` | Child nodes list |
| `oParent` | Parent node (not set by the parser or `addChild()`, so it is `NULL` unless you assign it) |

Text nodes are part of `aChildren`, including whitespace between elements. Methods that work by index (`childCount()`, `childAt()`, `firstChild()`, `lastChild()`, `removeChild()`) count these text nodes too; use `elements()` or `elementCount()` to work with elements only.

### Text and Attributes

| Method | Description |
|--------|-------------|
| `tag()` | Get tag name |
| `text()` | Get the text of the node and all descendants (text and CDATA; comments are excluded) |
| `directText()` | Get only the text of direct text children |
| `attr(cName)` | Get attribute value (empty string if not found) |
| `hasAttr(cName)` | Check if attribute exists |
| `setAttr(cName, cValue)` | Set or update attribute |
| `removeAttr(cName)` | Remove attribute |
| `attrs()` | Get all attributes as `[name, value]` pairs |
| `attrCount()` | Count attributes |

### Child Navigation

| Method | Description |
|--------|-------------|
| `child(cTagName)` | Get first child element with the tag (`NULL` if not found) |
| `children(cTagName)` | Get all child elements with the tag |
| `childAt(nIndex)` | Get child node by index, 1-based (`NULL` if out of range) |
| `childCount()` | Count all child nodes (including text nodes) |
| `elementCount()` | Count element children only |
| `elements()` | Get all element children |
| `firstChild()` | Get first child node (`NULL` if none) |
| `lastChild()` | Get last child node (`NULL` if none) |
| `parent()` | Get `oParent` (see Properties) |

### Deep Search

| Method | Description |
|--------|-------------|
| `find(cTagName)` | Find first element with the tag: direct children are checked first, then each child's subtree (`NULL` if not found) |
| `findAll(cTagName)` | Find all descendant elements with the tag, in document order |
| `findByAttr(cAttrName, cAttrValue)` | Find first element with the attribute value, starting with the node itself (`NULL` if not found) |
| `findAllByAttr(cAttrName, cAttrValue)` | Find all elements with the attribute value, including the node itself |
| `findByText(cSearchText)` | Find the first descendant element whose `text()` contains the search text (case-sensitive; returns the outermost match) |

### XPath-like Queries

`xpath(cPath)` supports a small subset of XPath:

| Pattern | Example | Result |
|---------|---------|--------|
| `tag` | `xpath("book")` | List of direct child elements with the tag |
| `tag1/tag2` | `xpath("books/book")` | Follows the first `tag1` child, then applies the rest of the path (`NULL` if a step is not found) |
| `//tag` | `xpath("//title")` | List of all descendant elements with the tag |
| `tag[@attr='val']` | `xpath("book[@id='1']")` | List of direct child elements with the tag and attribute value |

The attribute filter works only on direct children and cannot be combined with a path (`books/book[@id='1']` returns an empty list). An empty path returns `NULL`.

### Modification

| Method | Description |
|--------|-------------|
| `addChild(oChild)` | Append a child node |
| `removeChild(nIndex)` | Remove child node by index (text nodes count) |
| `removeChildByTag(cTagName)` | Remove first child element with the tag |
| `setText(cNewText)` | Remove direct text children and append one text node |

All modification methods return `self`.

### Output

| Method | Description |
|--------|-------------|
| `toXml()` | Pretty-printed XML string with two-space indentation |
| `toXmlCompact()` | XML string without indentation; text is kept exactly as parsed |
| `toXmlCustom(cIndStr)` | Pretty-printed XML string with a custom indent string |
| `saveToFile(cFileName)` | Save `toXml()` with an XML declaration; returns true if the file exists |
| `printTree()` | Print the tree to the screen (whitespace-only text and processing instructions are not shown) |

In pretty-printed output, text is trimmed with `xmlTrim()`, whitespace-only text (spaces, tabs, line breaks) is dropped, and an element whose only child is a text shorter than 60 characters is written on one line. This means a parsed pretty-printed document is saved again without extra blank lines.


