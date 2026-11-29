<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    <xsl:param name="lang" select="'en'"/>
    <xsl:param name="imgPrefix" select="'assets/img/'"/>
    <xsl:param name="currentYear" select="2026"/>
    <xsl:param name="mode" select="'adopt'"/>

    <xsl:template match="/mascotes">
        <xsl:for-each select="mascota[not($mode = 'adopt' and starts-with(@id-mascota, 'adopted-'))]">
            <xsl:variable name="speciesCode">
                <xsl:choose>
                    <xsl:when test="contains(foto-mascota, '_cat')">cat</xsl:when>
                    <xsl:otherwise>dog</xsl:otherwise>
                </xsl:choose>
            </xsl:variable>

            <xsl:variable name="birthYear" select="substring(data-naixement, 1, 4)"/>
            <xsl:variable name="age" select="$currentYear - $birthYear"/>
            <xsl:variable name="ageGroup">
                <xsl:choose>
                    <xsl:when test="$age &gt;= 7">senior</xsl:when>
                    <xsl:when test="$age = 0">young</xsl:when>
                    <xsl:otherwise>adult</xsl:otherwise>
                </xsl:choose>
            </xsl:variable>

            <article class="animal-card" id="{@id-mascota}" data-species="{$speciesCode}" data-age="{$ageGroup}">
                <img src="{$imgPrefix}{foto-mascota}" alt="{nom-mascota}" class="animal-image"/>
                <h3><xsl:value-of select="nom-mascota"/></h3>
                <ul>
                    <li>
                        <strong>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Espècie: </xsl:when>
                                <xsl:when test="$lang = 'es'">Especie: </xsl:when>
                                <xsl:otherwise>Species: </xsl:otherwise>
                            </xsl:choose>
                        </strong>
                        <xsl:choose>
                            <xsl:when test="$speciesCode = 'cat'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'ca'">Gat</xsl:when>
                                    <xsl:when test="$lang = 'es'">Gato</xsl:when>
                                    <xsl:otherwise>Cat</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:choose>
                                    <xsl:when test="$lang = 'ca'">Gos</xsl:when>
                                    <xsl:when test="$lang = 'es'">Perro</xsl:when>
                                    <xsl:otherwise>Dog</xsl:otherwise>
                                </xsl:choose>
                            </xsl:otherwise>
                        </xsl:choose>
                    </li>
                    <li>
                        <strong>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Sexe: </xsl:when>
                                <xsl:when test="$lang = 'es'">Sexo: </xsl:when>
                                <xsl:otherwise>Sex: </xsl:otherwise>
                            </xsl:choose>
                        </strong>
                        <xsl:choose>
                            <xsl:when test="@sexe = 'mascle'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'ca'">Mascle</xsl:when>
                                    <xsl:when test="$lang = 'es'">Macho</xsl:when>
                                    <xsl:otherwise>Male</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:choose>
                                    <xsl:when test="$lang = 'ca'">Femella</xsl:when>
                                    <xsl:when test="$lang = 'es'">Hembra</xsl:when>
                                    <xsl:otherwise>Female</xsl:otherwise>
                                </xsl:choose>
                            </xsl:otherwise>
                        </xsl:choose>
                    </li>
                    <li>
                        <strong>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Edat: </xsl:when>
                                <xsl:when test="$lang = 'es'">Edad: </xsl:when>
                                <xsl:otherwise>Age: </xsl:otherwise>
                            </xsl:choose>
                        </strong>
                        <xsl:choose>
                            <xsl:when test="$age = 0">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'ca'">Menys d'1 any</xsl:when>
                                    <xsl:when test="$lang = 'es'">Menos de 1 año</xsl:when>
                                    <xsl:otherwise>Under 1 year</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="$age = 1">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'ca'">1 any</xsl:when>
                                    <xsl:when test="$lang = 'es'">1 año</xsl:when>
                                    <xsl:otherwise>1 year</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:value-of select="$age"/>
                                <xsl:choose>
                                    <xsl:when test="$lang = 'ca'"> anys</xsl:when>
                                    <xsl:when test="$lang = 'es'"> años</xsl:when>
                                    <xsl:otherwise> years</xsl:otherwise>
                                </xsl:choose>
                            </xsl:otherwise>
                        </xsl:choose>
                    </li>
                    <li>
                        <strong>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Pes: </xsl:when>
                                <xsl:when test="$lang = 'es'">Peso: </xsl:when>
                                <xsl:otherwise>Weight: </xsl:otherwise>
                            </xsl:choose>
                        </strong>
                        <xsl:value-of select="pes-mascota"/> kg
                    </li>
                    <li>
                        <strong>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Color: </xsl:when>
                                <xsl:when test="$lang = 'es'">Color: </xsl:when>
                                <xsl:otherwise>Color: </xsl:otherwise>
                            </xsl:choose>
                        </strong>
                        <xsl:choose>
                            <xsl:when test="color-mascota = 'Atigrat'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Atigrado</xsl:when>
                                    <xsl:when test="$lang = 'en'">Tabby</xsl:when>
                                    <xsl:otherwise>Atigrat</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Blanc i negre'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Blanco y negro</xsl:when>
                                    <xsl:when test="$lang = 'en'">Black &amp; white</xsl:when>
                                    <xsl:otherwise>Blanc i negre</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Marró fosc'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Marrón oscuro</xsl:when>
                                    <xsl:when test="$lang = 'en'">Dark brown</xsl:when>
                                    <xsl:otherwise>Marró fosc</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Negre fum'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Negro humo</xsl:when>
                                    <xsl:when test="$lang = 'en'">Smoke black</xsl:when>
                                    <xsl:otherwise>Negre fum</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Daurat'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Dorado</xsl:when>
                                    <xsl:when test="$lang = 'en'">Golden</xsl:when>
                                    <xsl:otherwise>Daurat</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Marró'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Marrón</xsl:when>
                                    <xsl:when test="$lang = 'en'">Brown</xsl:when>
                                    <xsl:otherwise>Marró</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Blanc i gris'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Blanco y gris</xsl:when>
                                    <xsl:when test="$lang = 'en'">White &amp; grey</xsl:when>
                                    <xsl:otherwise>Blanc i gris</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Negre'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Negro</xsl:when>
                                    <xsl:when test="$lang = 'en'">Black</xsl:when>
                                    <xsl:otherwise>Negre</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Blanc i marró'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Blanco y marrón</xsl:when>
                                    <xsl:when test="$lang = 'en'">White &amp; brown</xsl:when>
                                    <xsl:otherwise>Blanc i marró</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Gris'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Gris</xsl:when>
                                    <xsl:when test="$lang = 'en'">Grey</xsl:when>
                                    <xsl:otherwise>Gris</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Taronja'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Naranja</xsl:when>
                                    <xsl:when test="$lang = 'en'">Orange</xsl:when>
                                    <xsl:otherwise>Taronja</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Beix'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Beige</xsl:when>
                                    <xsl:when test="$lang = 'en'">Beige</xsl:when>
                                    <xsl:otherwise>Beix</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Negre i blanc'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Negro y blanco</xsl:when>
                                    <xsl:when test="$lang = 'en'">Black &amp; white</xsl:when>
                                    <xsl:otherwise>Negre i blanc</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Canella'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Canela</xsl:when>
                                    <xsl:when test="$lang = 'en'">Cinnamon</xsl:when>
                                    <xsl:otherwise>Canella</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:when test="color-mascota = 'Negre i foc'">
                                <xsl:choose>
                                    <xsl:when test="$lang = 'es'">Negro y fuego</xsl:when>
                                    <xsl:when test="$lang = 'en'">Black &amp; tan</xsl:when>
                                    <xsl:otherwise>Negre i foc</xsl:otherwise>
                                </xsl:choose>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:value-of select="color-mascota"/>
                            </xsl:otherwise>
                        </xsl:choose>
                    </li>
                </ul>

                <details class="vet-record-details">
                    <summary>
                        <span>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Fitxa veterinària i cures</xsl:when>
                                <xsl:when test="$lang = 'es'">Ficha veterinaria y cuidados</xsl:when>
                                <xsl:otherwise>Vet record &amp; care</xsl:otherwise>
                            </xsl:choose>
                        </span>
                    </summary>

                    <div class="vet-record-content">
                        <ul class="vet-meta-list">
                            <li>
                                <strong>
                                    <xsl:choose>
                                        <xsl:when test="$lang = 'ca'">Tipus de cabell: </xsl:when>
                                        <xsl:when test="$lang = 'es'">Tipo de pelo: </xsl:when>
                                        <xsl:otherwise>Coat type: </xsl:otherwise>
                                    </xsl:choose>
                                </strong>
                                <xsl:choose>
                                    <xsl:when test="@tipus-de-cabell = 'curt'">
                                        <xsl:choose>
                                            <xsl:when test="$lang = 'ca'">Curt</xsl:when>
                                            <xsl:when test="$lang = 'es'">Corto</xsl:when>
                                            <xsl:otherwise>Short</xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:when>
                                    <xsl:when test="@tipus-de-cabell = 'llarg'">
                                        <xsl:choose>
                                            <xsl:when test="$lang = 'ca'">Llarg</xsl:when>
                                            <xsl:when test="$lang = 'es'">Largo</xsl:when>
                                            <xsl:otherwise>Long</xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <xsl:choose>
                                            <xsl:when test="$lang = 'ca'">Arrissat</xsl:when>
                                            <xsl:when test="$lang = 'es'">Rizado</xsl:when>
                                            <xsl:otherwise>Curly</xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </li>
                            <li>
                                <strong>
                                    <xsl:choose>
                                        <xsl:when test="$lang = 'ca'">Pedigrí: </xsl:when>
                                        <xsl:when test="$lang = 'es'">Pedigrí: </xsl:when>
                                        <xsl:otherwise>Pedigree: </xsl:otherwise>
                                    </xsl:choose>
                                </strong>
                                <xsl:choose>
                                    <xsl:when test="te-pedigri = 'true'">
                                        <xsl:choose>
                                            <xsl:when test="$lang = 'ca'">Sí</xsl:when>
                                            <xsl:when test="$lang = 'es'">Sí</xsl:when>
                                            <xsl:otherwise>Yes</xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:when>
                                    <xsl:otherwise>No</xsl:otherwise>
                                </xsl:choose>
                            </li>
                        </ul>

                        <h4>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Cartilla de vacunes</xsl:when>
                                <xsl:when test="$lang = 'es'">Cartilla de vacunas</xsl:when>
                                <xsl:otherwise>Vaccination record</xsl:otherwise>
                            </xsl:choose>
                        </h4>
                        <xsl:choose>
                            <xsl:when test="count(vacunes-mascota/vacuna) &gt; 0">
                                <ul class="vet-entries-list">
                                    <xsl:apply-templates select="vacunes-mascota/vacuna"/>
                                </ul>
                            </xsl:when>
                            <xsl:otherwise>
                                <p class="vet-empty">
                                    <xsl:choose>
                                        <xsl:when test="$lang = 'ca'">Sense vacunes registrades encara.</xsl:when>
                                        <xsl:when test="$lang = 'es'">Sin vacunas registradas todavía.</xsl:when>
                                        <xsl:otherwise>No vaccines recorded yet.</xsl:otherwise>
                                    </xsl:choose>
                                </p>
                            </xsl:otherwise>
                        </xsl:choose>

                        <h4>
                            <xsl:choose>
                                <xsl:when test="$lang = 'ca'">Visites veterinàries</xsl:when>
                                <xsl:when test="$lang = 'es'">Visitas veterinarias</xsl:when>
                                <xsl:otherwise>Veterinary visits</xsl:otherwise>
                            </xsl:choose>
                        </h4>
                        <ul class="vet-entries-list">
                            <xsl:for-each select="visites-mascota/visita">
                                <xsl:call-template name="visita-item"/>
                            </xsl:for-each>
                        </ul>
                    </div>
                </details>

                <a href="adoption-questionnaire.html?animal={nom-mascota}" class="cta-button">
                    <xsl:choose>
                        <xsl:when test="$lang = 'ca'">Pregunta per <xsl:value-of select="nom-mascota"/></xsl:when>
                        <xsl:when test="$lang = 'es'">Pregunta por <xsl:value-of select="nom-mascota"/></xsl:when>
                        <xsl:otherwise>Ask about <xsl:value-of select="nom-mascota"/></xsl:otherwise>
                    </xsl:choose>
                </a>
            </article>
        </xsl:for-each>
    </xsl:template>
    <xsl:template match="vacuna">
        <li>
            <strong>
                <xsl:call-template name="translate-vet-text">
                    <xsl:with-param name="text" select="nom-vacuna"/>
                </xsl:call-template>
            </strong>
            <xsl:if test="@laboratori">
                (<xsl:value-of select="@laboratori"/>)
            </xsl:if>
            — <xsl:value-of select="data-anterior-administracio"/>
            <xsl:if test="data-propera-administracio">
                <br/>
                <small>
                    <strong>
                        <xsl:choose>
                            <xsl:when test="$lang = 'ca'">Pròxima dosi: </xsl:when>
                            <xsl:when test="$lang = 'es'">Próxima dosis: </xsl:when>
                            <xsl:otherwise>Next dose: </xsl:otherwise>
                        </xsl:choose>
                    </strong>
                    <xsl:value-of select="data-propera-administracio"/>
                </small>
            </xsl:if>
        </li>
    </xsl:template>
    <xsl:template name="visita-item">
        <li>
            <strong><xsl:value-of select="data-visita"/>: </strong>
            <xsl:call-template name="translate-vet-text">
                <xsl:with-param name="text" select="motiu-consulta"/>
            </xsl:call-template>
            <br/>
            <span>
                <xsl:call-template name="translate-vet-text">
                    <xsl:with-param name="text" select="diagnostic"/>
                </xsl:call-template>
            </span>
            — 
            <em>
                <xsl:call-template name="translate-vet-text">
                    <xsl:with-param name="text" select="tractament"/>
                </xsl:call-template>
            </em>
            <xsl:if test="data-alta != '-'">
                <br/>
                <small>
                    <strong>
                        <xsl:choose>
                            <xsl:when test="$lang = 'ca'">Alta: </xsl:when>
                            <xsl:when test="$lang = 'es'">Alta: </xsl:when>
                            <xsl:otherwise>Discharged: </xsl:otherwise>
                        </xsl:choose>
                    </strong>
                    <xsl:value-of select="data-alta"/>
                </small>
            </xsl:if>
        </li>
    </xsl:template>
    <xsl:template name="translate-vet-text">
        <xsl:param name="text"/>
        <xsl:choose>
            <xsl:when test="$text = 'Trivalent felina'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Trivalente felina</xsl:when>
                    <xsl:when test="$lang = 'en'">Feline trivalent (FVRCP)</xsl:when>
                    <xsl:otherwise>Trivalent felina</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Antiràbica felina'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Antirrábica felina</xsl:when>
                    <xsl:when test="$lang = 'en'">Feline rabies</xsl:when>
                    <xsl:otherwise>Antiràbica felina</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Ràbia'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Rabia</xsl:when>
                    <xsl:when test="$lang = 'en'">Rabies</xsl:when>
                    <xsl:otherwise>Ràbia</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Polivalent canina'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Polivalente canina</xsl:when>
                    <xsl:when test="$lang = 'en'">Canine polyvalent (DHPPi)</xsl:when>
                    <xsl:otherwise>Polivalent canina</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Tos de les gosseres'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Tos de las perreras</xsl:when>
                    <xsl:when test="$lang = 'en'">Kennel cough</xsl:when>
                    <xsl:otherwise>Tos de les gosseres</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Revisió anual'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Revisión anual</xsl:when>
                    <xsl:when test="$lang = 'en'">Annual check-up</xsl:when>
                    <xsl:otherwise>Revisió anual</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Coixesa pota davantera'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Cojera pata delantera</xsl:when>
                    <xsl:when test="$lang = 'en'">Front paw limp</xsl:when>
                    <xsl:otherwise>Coixera pota davantera</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Quadre de vòmits i deshidratació'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Cuadro de vómitos y deshidratación</xsl:when>
                    <xsl:when test="$lang = 'en'">Vomiting and dehydration</xsl:when>
                    <xsl:otherwise>Quadre de vòmits i deshidratació</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Otitis oïda dreta'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Otitis oído derecho</xsl:when>
                    <xsl:when test="$lang = 'en'">Right ear infection (otitis)</xsl:when>
                    <xsl:otherwise>Otitis oïda dreta</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Postoperatori de castració'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Postoperatorio de castración</xsl:when>
                    <xsl:when test="$lang = 'en'">Neutering post-op check-up</xsl:when>
                    <xsl:otherwise>Postoperatori de castració</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Revisions inicials de cadell'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Revisiones iniciales de cachorro</xsl:when>
                    <xsl:when test="$lang = 'en'">Initial kitten check-up</xsl:when>
                    <xsl:otherwise>Revisions inicials de cadell</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Coixesa a la pota posterior dreta'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Cojera en la pata posterior derecha</xsl:when>
                    <xsl:when test="$lang = 'en'">Right hind paw limp</xsl:when>
                    <xsl:otherwise>Coixesa a la pota posterior dreta</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Revisió per picor i irritació de la pell'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Revisión por picor e irritación de la piel</xsl:when>
                    <xsl:when test="$lang = 'en'">Check-up for itching and skin irritation</xsl:when>
                    <xsl:otherwise>Revisió per picor i irritació de la pell</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Pèrdua de gana i vòmits'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Pérdida de apetito y vómitos</xsl:when>
                    <xsl:when test="$lang = 'en'">Loss of appetite and vomiting</xsl:when>
                    <xsl:otherwise>Pèrdua de gana i vòmits</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Revisió general'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Revisión general</xsl:when>
                    <xsl:when test="$lang = 'en'">General check-up</xsl:when>
                    <xsl:otherwise>Revisió general</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Infecció d'oïda&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Infección de oído</xsl:when>
                    <xsl:when test="$lang = 'en'">Ear infection</xsl:when>
                    <xsl:otherwise>Infecció d'oïda</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Control del pes'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Control del peso</xsl:when>
                    <xsl:when test="$lang = 'en'">Weight check</xsl:when>
                    <xsl:otherwise>Control del pes</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Revisió per esternuts freqüents'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Revisión por estornudos frecuentes</xsl:when>
                    <xsl:when test="$lang = 'en'">Check-up for frequent sneezing</xsl:when>
                    <xsl:otherwise>Revisió per esternuts freqüents</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Revisió dental'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Revisión dental</xsl:when>
                    <xsl:when test="$lang = 'en'">Dental check-up</xsl:when>
                    <xsl:otherwise>Revisió dental</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Ferida superficial a la pota'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Herida superficial en la pata</xsl:when>
                    <xsl:when test="$lang = 'en'">Superficial paw wound</xsl:when>
                    <xsl:otherwise>Ferida superficial a la pota</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Diarrea i molèsties intestinals'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Diarrea y molestias intestinales</xsl:when>
                    <xsl:when test="$lang = 'en'">Diarrhea and intestinal discomfort</xsl:when>
                    <xsl:otherwise>Diarrea i molèsties intestinals</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Estrès sever i por al contacte humà'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Estrés severo y miedo al contacto humano</xsl:when>
                    <xsl:when test="$lang = 'en'">Severe stress and fear of human contact</xsl:when>
                    <xsl:otherwise>Estrès sever i por al contacte humà</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Desorientació i pèrdua de gana'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Desorientación y pérdida de apetito</xsl:when>
                    <xsl:when test="$lang = 'en'">Disorientation and loss of appetite</xsl:when>
                    <xsl:otherwise>Desorientació i pèrdua de gana</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Rescat en camí rural amb desnutrició lleu'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Rescate en camino rural con desnutrición leve</xsl:when>
                    <xsl:when test="$lang = 'en'">Rescued on a rural trail with mild malnutrition</xsl:when>
                    <xsl:otherwise>Rescat en camí rural amb desnutrició lleu</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Saludable'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Saludable</xsl:when>
                    <xsl:when test="$lang = 'en'">Healthy</xsl:when>
                    <xsl:otherwise>Saludable</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Esquinç lleu'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Esguince leve</xsl:when>
                    <xsl:when test="$lang = 'en'">Mild sprain</xsl:when>
                    <xsl:otherwise>Esquinç lleu</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Gastroenteritis severa'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Gastroenteritis severa</xsl:when>
                    <xsl:when test="$lang = 'en'">Severe gastroenteritis</xsl:when>
                    <xsl:otherwise>Gastroenteritis severa</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Infecció bacteriana'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Infección bacteriana</xsl:when>
                    <xsl:when test="$lang = 'en'">Bacterial infection</xsl:when>
                    <xsl:otherwise>Infecció bacteriana</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Evolució quirúrgica normal'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Evolución quirúrgica normal</xsl:when>
                    <xsl:when test="$lang = 'en'">Normal surgical recovery</xsl:when>
                    <xsl:otherwise>Evolució quirúrgica normal</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Desparasitació interna necessària'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Desparasitación interna necesaria</xsl:when>
                    <xsl:when test="$lang = 'en'">Internal deworming required</xsl:when>
                    <xsl:otherwise>Desparasitació interna necessària</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;S'observa una coixesa lleu a la pota posterior dreta, probablement causada per una contusió. No presenta fractures ni lesions greus.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Se observa una cojera leve en la pata posterior derecha, probablemente causada por una contusión. No presenta fracturas ni lesiones graves.</xsl:when>
                    <xsl:when test="$lang = 'en'">Mild limp observed in the right hind paw, likely caused by a bruise. No fractures or serious injuries present.</xsl:when>
                    <xsl:otherwise>S'observa una coixesa lleu a la pota posterior dreta, probablement causada per una contusió. No presenta fractures ni lesions greus.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Presenta una dermatitis lleu a la zona abdominal, amb envermelliment i picor. No s'observen ferides obertes ni signes d'infecció.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Presenta una dermatitis leve en la zona abdominal, con enrojecimiento y picor. No se observan heridas abiertas ni signos de infección.</xsl:when>
                    <xsl:when test="$lang = 'en'">Mild dermatitis on the abdominal area with redness and itching. No open wounds or signs of infection.</xsl:when>
                    <xsl:otherwise>Presenta una dermatitis lleu a la zona abdominal, amb envermelliment i picor. No s'observen ferides obertes ni signes d'infecció.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Presenta episodis puntuals de vòmits i una disminució de la gana durant les darreres 24 hores. Es detecta una lleu deshidratació.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Presenta episodios puntuales de vómitos y una disminución del apetito durante las últimas 24 horas. Se detecta una leve deshidratación.</xsl:when>
                    <xsl:when test="$lang = 'en'">Occasional episodes of vomiting and decreased appetite over the last 24 hours. Mild dehydration detected.</xsl:when>
                    <xsl:otherwise>Presenta episodis puntuals de vòmits i una disminució de la gana durant les darreres 24 hores. Es detecta una lleu deshidratació.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;L'animal presenta un bon estat general de salut. La temperatura, la freqüència cardíaca i la respiració es troben dins dels valors normals.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">El animal presenta un buen estado general de salud. La temperatura, la frecuencia cardíaca y la respiración se encuentran dentro de los valores normales.</xsl:when>
                    <xsl:when test="$lang = 'en'">Good overall health. Temperature, heart rate, and breathing are within normal ranges.</xsl:when>
                    <xsl:otherwise>L'animal presenta un bon estat general de salut. La temperatura, la freqüència cardíaca i la respiració es troben dins dels valors normals.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;S'observa una otitis externa a l'orella esquerra, amb acumulació de cerumen i inflamació. No hi ha indicis d'afectació de l'oïda interna.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Se observa una otitis externa en la oreja izquierda, con acumulación de cerumen e inflamación. No hay indicios de afectación del oído interno.</xsl:when>
                    <xsl:when test="$lang = 'en'">Otitis externa observed in the left ear, with earwax buildup and inflammation. No signs of inner ear involvement.</xsl:when>
                    <xsl:otherwise>S'observa una otitis externa a l'orella esquerra, amb acumulació de cerumen i inflamació. No hi ha indicis d'afectació de l'oïda interna.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;S'ha detectat un augment de pes respecte a l'última revisió. L'animal presenta sobrepès lleu, però no mostra altres alteracions destacables.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Se ha detectado un aumento de peso respecto a la última revisión. El animal presenta sobrepeso leve, pero no muestra otras alteraciones destacables.</xsl:when>
                    <xsl:when test="$lang = 'en'">Weight gain detected since the last check-up. Mildly overweight, with no other notable abnormalities.</xsl:when>
                    <xsl:otherwise>S'ha detectat un augment de pes respecte a l'última revisió. L'animal presenta sobrepès lleu, però no mostra altres alteracions destacables.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Presenta esternuts freqüents i una lleu secreció nasal transparent. No s'observen dificultats respiratòries ni febre.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Presenta estornudos frecuentes y una leve secreción nasal transparente. No se observan dificultades respiratorias ni fiebre.</xsl:when>
                    <xsl:when test="$lang = 'en'">Frequent sneezing and mild clear nasal discharge. No breathing difficulties or fever observed.</xsl:when>
                    <xsl:otherwise>Presenta esternuts freqüents i una lleu secreció nasal transparent. No s'observen dificultats respiratòries ni febre.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;S'observa una acumulació moderada de placa dental i una lleu inflamació de les genives. No es detecten peces dentals trencades.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Se observa una acumulación moderada de placa dental y una leve inflamación de las encías. No se detectan piezas dentales rotas.</xsl:when>
                    <xsl:when test="$lang = 'en'">Moderate dental plaque buildup and mild gum inflammation observed. No broken teeth detected.</xsl:when>
                    <xsl:otherwise>S'observa una acumulació moderada de placa dental i una lleu inflamació de les genives. No es detecten peces dentals trencades.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Presenta una ferida superficial al coixinet de la pota davantera esquerra. La lesió no és profunda i no hi ha signes d&apos;infecció.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Presenta una herida superficial en la almohadilla de la pata delantera izquierda. La lesión no es profunda y no hay signos de infección.</xsl:when>
                    <xsl:when test="$lang = 'en'">Superficial wound on the left front paw pad. The injury is shallow with no signs of infection.</xsl:when>
                    <xsl:otherwise>Presenta una ferida superficial al coixinet de la pota davantera esquerra. La lesió no és profunda i no hi ha signes d'infecció.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Presenta deposicions toves i diarrea intermitent des de fa dos dies. No s'observen signes de deshidratació ni altres alteracions importants.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Presenta deposiciones blandas y diarrea intermitente desde hace dos días. No se observan signos de deshidratación ni otras alteraciones importantes.</xsl:when>
                    <xsl:when test="$lang = 'en'">Soft stools and intermittent diarrhea for two days. No signs of dehydration or other major abnormalities.</xsl:when>
                    <xsl:otherwise>Presenta deposicions toves i diarrea intermitent des de fa dos dies. No s'observen signes de deshidratació ni altres alteracions importants.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Ansietat per abandonament recent'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Ansiedad por abandono reciente</xsl:when>
                    <xsl:when test="$lang = 'en'">Anxiety from recent abandonment</xsl:when>
                    <xsl:otherwise>Ansietat per abandonament recent</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Estrès per canvi d'entorn en gat sènior&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Estrés por cambio de entorno en gato senior</xsl:when>
                    <xsl:when test="$lang = 'en'">Environmental change stress in senior cat</xsl:when>
                    <xsl:otherwise>Estrès per canvi d'entorn en gat sènior</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Baix pes i desparasitació pendent'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Bajo peso y desparasitación pendiente</xsl:when>
                    <xsl:when test="$lang = 'en'">Low weight and pending deworming</xsl:when>
                    <xsl:otherwise>Baix pes i desparasitació pendent</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Cap'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Ninguno</xsl:when>
                    <xsl:when test="$lang = 'en'">None</xsl:when>
                    <xsl:otherwise>Cap</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Antiinflamatoris i repòs'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Antiinflamatorios y reposo</xsl:when>
                    <xsl:when test="$lang = 'en'">Anti-inflammatories and rest</xsl:when>
                    <xsl:otherwise>Antiinflamatoris i repòs</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Fluidoteràpia a la clínica i dieta tova'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Fluidoterapia en la clínica y dieta blanda</xsl:when>
                    <xsl:when test="$lang = 'en'">In-clinic fluid therapy and bland diet</xsl:when>
                    <xsl:otherwise>Fluidoteràpia a la clínica i dieta tova</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Gotes antibiòtiques durant 5 dies'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Gotas antibióticas durante 5 días</xsl:when>
                    <xsl:when test="$lang = 'en'">Antibiotic ear drops for 5 days</xsl:when>
                    <xsl:otherwise>Gotes antibiòtiques durant 5 dies</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Cures diàries de la ferida i collaret isabelí'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Curas diarias de la herida y collar isabelino</xsl:when>
                    <xsl:when test="$lang = 'en'">Daily wound care and Elizabethan collar</xsl:when>
                    <xsl:otherwise>Cures diàries de la ferida i collaret isabelí</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Administració de xarop antiparasitari'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Administración de jarabe antiparasitario</xsl:when>
                    <xsl:when test="$lang = 'en'">Oral antiparasitic syrup administered</xsl:when>
                    <xsl:otherwise>Administració de xarop antiparasitari</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Repòs durant cinc dies i evitar salts o activitats físiques intenses.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Reposo durante cinco días y evitar saltos o actividades físicas intensas.</xsl:when>
                    <xsl:when test="$lang = 'en'">Rest for five days and avoid jumping or intense physical activity.</xsl:when>
                    <xsl:otherwise>Repòs durant cinc dies i evitar salts o activitats físiques intenses.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Aplicació d'un xampú dermatològic i revisió de la pell al cap de dues setmanes.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Aplicación de un champú dermatológico y revisión de la piel al cabo de dos semanas.</xsl:when>
                    <xsl:when test="$lang = 'en'">Application of dermatological shampoo and skin check-up after two weeks.</xsl:when>
                    <xsl:otherwise>Aplicació d'un xampú dermatològic i revisió de la pell al cap de dues setmanes.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Dieta gastrointestinal en petites quantitats i control de la hidratació durant les pròximes 48 hores.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Dieta gastrointestinal en pequeñas cantidades y control de la hidratación durante las próximas 48 horas.</xsl:when>
                    <xsl:when test="$lang = 'en'">Gastrointestinal diet in small portions and hydration monitoring over the next 48 hours.</xsl:when>
                    <xsl:otherwise>Dieta gastrointestinal en petites quantitats i control de la hidratació durant les pròximes 48 hores.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'No necessita cap tractament. Es recomana mantenir les revisions veterinàries periòdiques.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">No necesita ningún tratamiento. Se recomienda mantener las revisiones veterinarias periódicas.</xsl:when>
                    <xsl:when test="$lang = 'en'">No treatment required. Regular veterinary check-ups are recommended.</xsl:when>
                    <xsl:otherwise>No necessita cap tractament. Es recomana mantenir les revisions veterinàries periòdiques.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Neteja auricular i aplicació de gotes específiques durant set dies.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Limpieza auricular y aplicación de gotas específicas durante siete días.</xsl:when>
                    <xsl:when test="$lang = 'en'">Ear cleaning and application of medicated ear drops for seven days.</xsl:when>
                    <xsl:otherwise>Neteja auricular i aplicació de gotes específiques durant set dies.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Ajustar les racions diàries d'aliment i augmentar progressivament l'activitat física.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Ajustar las raciones diarias de alimento y aumentar progresivamente la actividad física.</xsl:when>
                    <xsl:when test="$lang = 'en'">Adjust daily food portions and gradually increase physical activity.</xsl:when>
                    <xsl:otherwise>Ajustar les racions diàries d'aliment i augmentar progressivament l'activitat física.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Mantenir l'animal en un ambient ventilat i controlar l'evolució dels símptomes durant tres dies.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Mantener al animal en un ambiente ventilado y controlar la evolución de los síntomas durante tres días.</xsl:when>
                    <xsl:when test="$lang = 'en'">Keep the cat in a well-ventilated environment and monitor symptoms over three days.</xsl:when>
                    <xsl:otherwise>Mantenir l'animal en un ambient ventilat i controlar l'evolució dels símptomes durant tres dies.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = &quot;Neteja dental i introducció progressiva d'una rutina d'higiene bucal.&quot;">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Limpieza dental e introducción progresiva de una rutina de higiene bucal.</xsl:when>
                    <xsl:when test="$lang = 'en'">Dental cleaning and gradual introduction of an oral hygiene routine.</xsl:when>
                    <xsl:otherwise>Neteja dental i introducció progressiva d'una rutina d'higiene bucal.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Neteja i desinfecció de la ferida, amb revisió diària fins a la seva cicatrització.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Limpieza y desinfección de la herida, con revisión diaria hasta su cicatrización.</xsl:when>
                    <xsl:when test="$lang = 'en'">Wound cleaning and disinfection, with daily monitoring until healed.</xsl:when>
                    <xsl:otherwise>Neteja i desinfecció de la ferida, amb revisió diària fins a la seva cicatrització.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Dieta intestinal de fàcil digestió i seguiment de les deposicions durant les pròximes 48 hores.'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Dieta intestinal de fácil digestión y seguimiento de las deposiciones durante las próximas 48 horas.</xsl:when>
                    <xsl:when test="$lang = 'en'">Easily digestible intestinal diet and stool monitoring over the next 48 hours.</xsl:when>
                    <xsl:otherwise>Dieta intestinal de fàcil digestió i seguiment de les deposicions durant les pròximes 48 hores.</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Socialització progressiva i passejades tranquil·les pel bosc'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Socialización progresiva y paseos tranquilos por el bosque</xsl:when>
                    <xsl:when test="$lang = 'en'">Gradual socialization and calm forest walks</xsl:when>
                    <xsl:otherwise>Socialització progressiva i passejades tranquil·les pel bosc</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Ambient tranquil i dieta humida adaptada'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Ambiente tranquilo y dieta húmeda adaptada</xsl:when>
                    <xsl:when test="$lang = 'en'">Calm environment and adapted wet diet</xsl:when>
                    <xsl:otherwise>Ambient tranquil i dieta humida adaptada</xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$text = 'Pauta nutricional de creixement i desparasitació completa'">
                <xsl:choose>
                    <xsl:when test="$lang = 'es'">Pauta nutricional de crecimiento y desparasitación completa</xsl:when>
                    <xsl:when test="$lang = 'en'">Growth nutrition plan and full deworming</xsl:when>
                    <xsl:otherwise>Pauta nutricional de creixement i desparasitació completa</xsl:otherwise>
                </xsl:choose>
            </xsl:when>

            <xsl:otherwise>
                <xsl:value-of select="$text"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>