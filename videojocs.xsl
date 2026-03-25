<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"> <!--- dsada -->
<xsl:template match="/">
<html><head><title>Catàleg de Videojocs</title>
<style>
body{font-family:Arial,sans-serif;background:#111;color:#eee;padding:20px}
h1{text-align:center;color:#f9ca24}
.contenidor{display:flex;flex-wrap:wrap;gap:16px;justify-content:center}
.targeta{background:#222;border-radius:10px;padding:16px;width:200px;
         box-shadow:0 3px 10px rgba(0,0,0,.5)}
.titol{font-size:1em;font-weight:bold;color:#f9ca24;margin-bottom:4px}
.plataforma{font-size:.82em;color:#aaa;margin-bottom:8px}
.genere{font-size:.82em;color:#aaa;margin-bottom:8px}
.punts{font-size:1.3em;font-weight:bold}
.info{font-size:.8em;color:#bbb;margin-top:6px}

.excellent{color:#f5d142}
.be{color:#6ab04c}
.regular{color:#fc721c}
.dolent{color:#eb4d4b}
</style></head>
<body>
<h1>Catàleg de Videojocs</h1>
<div class="contenidor">
<xsl:for-each select="videojocs/joc">
  <xsl:sort select="puntuacio" data-type="number" order="descending"/> <!--aqui se ordenan los juegos de mayor a menor-->
  <div class="targeta">
    <div class="titol"><xsl:value-of select="titol"/></div>
    <div class="plataforma"><xsl:value-of select="plataforma"/></div>
    
    <div><xsl:attribute name="class">punts
      <xsl:choose>
        <xsl:when test="puntuacio &gt;= 9">excellent</xsl:when>
        <xsl:when test="puntuacio &gt;= 7">be</xsl:when>
        <xsl:when test="puntuacio &gt;= 5">regular</xsl:when>
        <xsl:otherwise>dolent</xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>⭐ <xsl:value-of select="puntuacio"/> / 10</div>
    
    <div class="info">
      <xsl:choose>
        <xsl:when test="plataforma = 'Nintendo Switch'">🎮</xsl:when>
        <xsl:when test="plataforma = 'PlayStation 5'">🕹️</xsl:when>
        <xsl:when test="plataforma = 'Xbox Series X'">🟩</xsl:when>
        <xsl:when test="plataforma = 'PC'">🖥️</xsl:when>
        <xsl:when test="plataforma = 'Mòbil'">📱</xsl:when>
        <xsl:otherwise>🎮</xsl:otherwise>
      </xsl:choose>
      <xsl:value-of select="plataforma"/> │ 📅 <xsl:value-of select="any"/> │ 🎬 <xsl:value-of select="genere"/>
    </div>
    
    <div class="info">💰 
      <xsl:choose>
        <xsl:when test="preu = 'Gratuit'">Gratuit</xsl:when>
        <xsl:otherwise><xsl:value-of select="preu"/>€</xsl:otherwise>
      </xsl:choose>
    </div>
        
  </div>
</xsl:for-each>
</div></body></html>
</xsl:template></xsl:stylesheet>