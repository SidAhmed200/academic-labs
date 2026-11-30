<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
        <title>Ma liste d'artistes</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 20px; }
          h1 { color:  #555; }
          h2 { color: red; margin-top: 30px; border-bottom: 1px solid #ddd; }
          h3 { color: #777; }
          table { border-collapse: collapse; margin: 15px 0; }
          th, td { border: 5px solid #ddd; padding: 8px; border-color: green }
          th { background-color: #f2f2f2; }
          .album { margin-left: 20px; }
        </style>
      </head>
      <body>
        <p>Cette page est réalisée par les étudiants : [mekiri sidahmed]. Groupe : [5]</p>
        <h1>Ma liste d'artistes</h1>

        <xsl:apply-templates select="CD/artiste"/>
      </body>
    </html>
  </xsl:template>

  <!-- Template pour chaque artiste -->
  <xsl:template match="artiste">
    <div>
      <h2>NOM: <xsl:value-of select="@nom"/></h2>
      <h3>Ville: <xsl:value-of select="@ville"/></h3>
      <h3>Site: 
        <a href="{site/@url}">
          <xsl:value-of select="site/@url"/>
        </a>
      </h3>
      <p><xsl:value-of select="biographie"/></p>
      <h3>Productions:</h3>

      <xsl:call-template name="albums">
        <xsl:with-param name="ref" select="@no"/>
      </xsl:call-template>

      <hr/>
    </div>
  </xsl:template>

  <!-- Template pour afficher les albums d'un artiste -->
  <xsl:template name="albums">
    <xsl:param name="ref"/>

    <xsl:for-each select="/CD/album[ref-artiste/@ref = $ref]">
      <div class="album">
        <table>
          <tr>
            <th>Album</th>
            <td>
              <xsl:value-of select="titre"/> (<xsl:value-of select="@annee"/>)
            </td>
          </tr>
          <tr>
            <th>Chansons</th>
            <td>
              <ul>
                <xsl:for-each select="chansons/chanson">
                  <li><xsl:value-of select="."/></li>
                </xsl:for-each>
              </ul>
            </td>
          </tr>
        </table>
      </div>
    </xsl:for-each>
  </xsl:template>

</xsl:stylesheet>
