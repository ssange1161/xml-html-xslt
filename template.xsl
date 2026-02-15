<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  
  <xsl:key name="cities" match="item" use="@city"/>
  <xsl:key name="companies" match="item" use="concat(@city, '|', @org)"/>
  
  <xsl:template match="/">
    <html>
      <head><title>Города</title></head>
      <body>
        <h1>Города и компании</h1>
        <ul>
          <xsl:for-each select="orgs/item[generate-id() = generate-id(key('cities', @city)[1])]">
            <xsl:sort select="@city"/>
            <li>
              <h3><xsl:value-of select="@city"/></h3>
              <p>Всего товаров: <xsl:value-of select="count(key('cities', @city))"/></p>
              
              <xsl:for-each select="key('cities', @city)[generate-id() = generate-id(key('companies', concat(@city, '|', @org))[1])]">
                <xsl:sort select="@org"/>
                <ul><li>
                  <h4><xsl:value-of select="@org"/></h4>
                  <p>Всего товаров: <xsl:value-of select="count(key('companies', concat(@city, '|', @org)))"/></p>
                  <ul>
                    <xsl:for-each select="key('companies', concat(@city, '|', @org))">
                      <xsl:sort select="@title"/>
                      <li><xsl:value-of select="@title"/></li>
                    </xsl:for-each>
                  </ul>
                </li></ul>
              </xsl:for-each>
            </li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>