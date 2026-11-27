<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Leonidas PC</title>
      </head>
      <body background="miami.png" style="background-size: cover;">
        <h1 align="center"><font color="white" size="7">LEONIDAS PC</font></h1>
        <table border="5" align="center" cellpadding="10" bgcolor="#ffe6f7">
          <thead>
            <tr bgcolor="#7fe8ff">
              <th>Foto</th>
              <th>Producto</th>
              <th>Marca</th>
              <th>Precio</th>
              <th>Valoración</th>
              <th>Opiniones</th>
            </tr>
          </thead>
          <tbody>
            <xsl:apply-templates select="catalogo/producto"/>
          </tbody>
        </table>

        <h1 align="center"><font color="white" size="6">DUDAS</font></h1>
        <xsl:apply-templates select="catalogo/blog/entrada"/>
      </body>
    </html>
  </xsl:template>

  <xsl:template match="producto">
    <tr align="center">
      <td><img src="{imagen}" height="100px"/></td>
      <td><xsl:value-of select="titulo"/></td>
      <td><xsl:value-of select="marca"/></td>
      <td><xsl:value-of select="precio"/> €</td>
      <td><xsl:value-of select="valoracion"/>/5</td>
      <td><xsl:value-of select="opiniones"/></td>
    </tr>
  </xsl:template>

  <xsl:template match="entrada">
    <table border="5" align="center" cellpadding="10" width="700" bgcolor="#ffe6f7">
      <tr bgcolor="#7fe8ff">
        <th><xsl:value-of select="titulo"/></th>
      </tr>
      <tr>
        <td>
          <i><xsl:value-of select="fecha"/> - <xsl:value-of select="autor"/></i>
          <p><xsl:value-of select="texto"/></p>
        </td>
      </tr>
    </table>
    <br/>
  </xsl:template>

</xsl:stylesheet>