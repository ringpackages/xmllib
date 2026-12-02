---
title: Getting started
lead: Install the package, see what it makes and build and parse the first documents.
---

## Install

Install the package with **RingPM**, the Ring package manager, in one step:

```bash
ringpm install xmllib from ringpackages
```

## Screen shots

![Screen Shot 1](img/xmllib_shot1.png)

![Screen Shot 2](img/xmllib_shot2.png)

## Quick start

## Build XML

```ring
load "xmllib.ring"

oXml = new XMLWriter
oXml.addDeclaration()
oXml.startElement("person")
oXml.addElement("name", "Adam")
oXml.addElement("age", "30")
oXml.endElement()
oXml.save("person.xml")
```

## Parse XML

```ring
load "xmllib.ring"

oRoot = xmlParseFile("person.xml")
? oRoot.child("name").text()     # Output: Adam
? oRoot.child("age").text()      # Output: 30
```

## Quick Functions

```ring
load "xmllib.ring"

# Quick XML string
cXml = quickXML("person", [["name", "Adam"], ["age", "30"]])

# Quick XML file
quickXMLFile("person.xml", "person", [["name", "Adam"], ["age", "30"]])

# Parse string
oRoot = xmlParse("<root><item>Hello</item></root>")

# Parse file
oRoot = xmlParseFile("person.xml")

# Escape/Unescape
? xmlEscape("Tom & Jerry <2>")       # Output: Tom &amp; Jerry &lt;2&gt;
? xmlUnescape("Tom &amp; Jerry")     # Output: Tom & Jerry

# XML to Ring list and back
aData = xmlToList("<root><item>Hello</item></root>")
cXml = listToXML(aData)              # Output: <root><item>Hello</item></root>
```


