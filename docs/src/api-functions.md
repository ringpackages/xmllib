---
title: Functions and XMLParser
lead: The quick functions, the list format and the parser class.
---

## Quick Functions

| Function | Description |
|----------|-------------|
| `quickXML(cRootTag, aChildrenList)` | Return a pretty-printed XML string: a root element containing one element per `[tag, text]` pair (no declaration) |
| `quickXMLFile(cFileName, cRootTag, aChildrenList)` | Same as `quickXML()` with an XML declaration, saved to a file; returns true if the file exists |
| `xmlParse(cXml)` | Parse an XML string; returns the root `XMLNode`, or `NULL` if there is no root element |
| `xmlParseFile(cFileName)` | Parse an XML file; prints an error and returns `NULL` if the file is not found |
| `xmlEscape(cStr)` | Escape `&`, `<`, `>`, `"` and `'` (non-string values are converted to strings first) |
| `xmlUnescape(cStr)` | Convert `&lt;`, `&gt;`, `&quot;`, `&apos;` and `&amp;` back to characters (numeric references such as `&#65;` are left as is) |
| `xmlTrim(cStr)` | Remove leading and trailing spaces, tabs and line breaks |
| `xmlToList(cXml)` | Convert XML to a Ring list (see below); returns `[]` if parsing fails |
| `listToXML(aList)` | Convert a list produced by `xmlToList()` back to a compact XML string |

### List Format

`xmlToList()` converts each element to a list with three keys, and each text node to a plain string:

```ring
[ :tag = "order", :attrs = [["id", "1001"]], :children = [ "text", [ :tag = ... ], ... ] ]
```

Whitespace text between elements is kept as string children. Comments, CDATA sections and processing instruction data are not preserved by the conversion.


## XMLParser Class

Thin wrapper over the parse functions.

| Method | Description |
|--------|-------------|
| `parseString(cXml)` | Same as `xmlParse(cXml)` |
| `parseFile(cFileName)` | Same as `xmlParseFile(cFileName)` |

**Supports:** Elements, attributes (double or single quotes, or no value), text, comments, CDATA, processing instructions, nested structures, and entity unescaping in text and attribute values. A UTF-8 BOM, the XML declaration, and comments, processing instructions and DOCTYPE before the root element are skipped.

