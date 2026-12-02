---
title: Overview
lead: Build and parse XML documents in pure Ring.
---

## Introduction

XMLLib is a pure Ring library for building and parsing XML documents. 

It requires no external dependencies and works on Windows, Linux, and macOS.

## Features

- Build XML documents with the `XMLWriter` class
- Parse XML strings and files into a tree of `XMLNode` objects (`xmlParse()`, `xmlParseFile()` or the `XMLParser` class)
- Navigate the tree: child elements by tag, by index, first/last child
- Deep search by tag name, attribute value, or text content
- XPath-like queries (simplified subset)
- Pretty-printed output with configurable indentation
- XML declaration and processing instructions
- CDATA sections and comments
- Namespace-prefixed elements with `xmlns` declarations
- Attribute handling (get, set, remove, check)
- Escaping and unescaping of the five standard XML entities
- Save to file and load from file
- Convert XML to Ring lists and back
- Modify parsed trees (add/remove children, change text, update attributes)
- Tree visualization for debugging

## Where to go next

- [Getting started](getting-started.html): install, the first documents and the quick functions.
- [Usage examples](examples.html): configuration, data exchange, RSS, SOAP, modify and search.
- [Samples](samples.html): the 22 programs of the package.
- API reference: [Functions and XMLParser](api-functions.html), [XMLWriter](api-xmlwriter.html), [XMLNode](api-xmlnode.html).

## License

MIT License.
