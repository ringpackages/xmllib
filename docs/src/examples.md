---
title: Usage examples
lead: A configuration file, data exchange, an RSS feed, a SOAP message, parse and modify, search and filter.
---

## Example 1: Configuration File

```ring
load "xmllib.ring"

# Write config
oXml = new XMLWriter
oXml.addDeclaration()
oXml.startElement("config")
oXml.addElement("host", "localhost")
oXml.addElement("port", "8080")
oXml.addElement("debug", "false")
oXml.endElement()
oXml.save("config.xml")

# Read config
oConf = xmlParseFile("config.xml")
cHost = oConf.child("host").text()
cPort = oConf.child("port").text()
```

## Example 2: Data Exchange

```ring
load "xmllib.ring"

# Build order XML
oXml = new XMLWriter
oXml.startElementAttrs("order", [["id", "1001"]])
oXml.addElement("customer", "Ring Developer")
oXml.startElement("items")
for aItem in [["Keyboard", "49.99"], ["Mouse", "29.99"]]
    oXml.addElementAttrs("item", aItem[1], [["price", aItem[2]]])
next
oXml.endElement()
oXml.endElement()
oXml.save("order.xml")
```

## Example 3: RSS Feed

```ring
load "xmllib.ring"

oXml = new XMLWriter
oXml.addDeclaration()
oXml.startElementAttrs("rss", [["version", "2.0"]])
oXml.startElement("channel")
oXml.addElement("title", "My Blog")
oXml.addElement("link", "https://example.com")

oXml.startElement("item")
oXml.addElement("title", "First Post")
oXml.addElement("description", "Hello World!")
oXml.endElement()

oXml.endElement()
oXml.endElement()
oXml.save("feed.xml")
```

## Example 4: SOAP Message

```ring
load "xmllib.ring"

oXml = new XMLWriter
oXml.addDeclaration()
oXml.startElementNS("soap", "Envelope", 
    "http://schemas.xmlsoap.org/soap/envelope/")
oXml.startElement("soap:Body")
oXml.startElement("GetProduct")
oXml.addElement("ProductId", "12345")
oXml.endElement()
oXml.endElement()
oXml.endElement()
oXml.save("request.xml")
```

## Example 5: Parse and Modify

```ring
load "xmllib.ring"

oRoot = xmlParseFile("config.xml")
oRoot.child("debug").setText("true")
oRoot.setAttr("modified", "2026-02-04")
oRoot.saveToFile("config_updated.xml")
```

## Example 6: Search and Filter

```ring
load "xmllib.ring"

oRoot = xmlParseFile("catalog.xml")

# Find all products over $50
aProducts = oRoot.findAll("product")
for oProd in aProducts
    nPrice = number(oProd.child("price").text())
    if nPrice > 50
        ? oProd.child("name").text() + ": $" + oProd.child("price").text()
    ok
next
```

