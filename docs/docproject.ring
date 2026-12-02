# The documentation of XMLLib, made with ringdoc:
#
#     cd docs
#     ringdoc build
#     ringdoc pdf
#     ringdoc check

aDocProject = [
	:name = "XMLLib",
	:tagline = "XML builder and parser for Ring",
	:logo = "X",
	:description = "Build and parse XML documents in pure Ring: XMLWriter, XMLNode, XPath-like queries and quick functions",
	:footer = "XMLLib - XML for Ring, made with ringdoc.",
	:source = "src",
	:output = "site",
	:root = "..",
	:pages = [
		["index","Overview","Start"],
		["getting-started","Getting started","Start"],
		["examples","Usage examples","Start"],
		["samples","Samples","Start"],
		["api-functions","Functions and XMLParser","API reference"],
		["api-xmlwriter","XMLWriter","API reference"],
		["api-xmlnode","XMLNode","API reference"]
	]
]
