INSERT INTO public.arclib_validation_profile(id, external_id, name, created, updated, producer_id, editable, "xml") VALUES ('c426ebb9-0571-4f76-bbb3-4ad7b7f716f6', 'Proarc Validation Profile', 'Proarc Validation Profile', current_timestamp, current_timestamp,'2873084d-a73e-40e8-85ed-7d77e13b36bb', true, 
'<profile xmlns="http://www.arclib.lib.cas.cz/VALIDATION_PROFILE"><rule><fileExistenceCheck><filePathGlobPattern>*</filePathGlobPattern></fileExistenceCheck></rule></profile>');

INSERT INTO public.arclib_sip_profile(id, external_id, name, created, updated, producer_id,  editable, sip_metadata_path_regex, authorial_id_file_path_regex, authorial_id_xpath, xsl)
VALUES ('240fee5b-04da-47d2-9064-5515fa97fd4f', 'Proarc SIP Profile', 'Proarc SIP Profile', current_timestamp, current_timestamp, '2873084d-a73e-40e8-85ed-7d77e13b36bb', true, '[^\/]+\/data/NDK/.*/[mets|METS].*\.xml', '[^\/]+\/data/NDK/.*/[mets|METS].*\.xml', 
'if (/mets/@TYPE = ''Monograph'') then  	if(/mets/dmdSec[starts-with(@ID,''MODSMD_VOLUME'')]//identifier[@type=''uuid'']/text()) 		then /mets/dmdSec[starts-with(@ID,''MODSMD_VOLUME'')]//identifier[@type=''uuid'']/text() 	else 		/mets/dmdSec[starts-with(@ID,''MODSMD_SUPPL'')]//identifier[@type=''uuid'']/text() else 	if(/mets/@TYPE = ''Periodical'') then 		if(/mets/dmdSec[starts-with(@ID,''MODSMD_ISSUE'')]//identifier[@type=''uuid'']/text()) 			then /mets/dmdSec[starts-with(@ID,''MODSMD_ISSUE'')]//identifier[@type=''uuid'']/text() 		else 			/mets/dmdSec[starts-with(@ID,''MODSMD_SUPPL'')]//identifier[@type=''uuid'']/text() 	else 		null',
'<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:METS="http://www.loc.gov/METS/" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:ARCLib="http://arclib.lib.cas.cz/ARCLIB_XSD" xmlns:premis="info:lc/xmlns/premis-v2" xmlns:mix="http://www.loc.gov/mix/v20" xmlns:xlink="http://www.w3.org/1999/xlink"
><xsl:param name="pathToSip"/><xsl:param name="sipMetadataPath"/><xsl:variable name="sipMetadata" select="document(concat(''file:///'', $sipMetadataPath))/*"/><xsl:template match="/"><xsl:apply-templates select="$sipMetadata"/></xsl:template><xsl:template match="/METS:mets"><xsl:variable name="amdSecs"
                      select="document(//METS:fileGrp[@ID=''TECHMDGRP'']/METS:file/METS:FLocat/concat(''file:///'', string-join(tokenize($sipMetadataPath, ''/'')[position() lt last()], ''/''),''/'',@xlink:href))"/><xsl:copy><xsl:attribute name="LABEL"><xsl:value-of select="@LABEL"/></xsl:attribute><xsl:attribute name="TYPE"><xsl:value-of select="@TYPE"/></xsl:attribute><xsl:element name="METS:metsHdr"><xsl:copy-of select="/METS:mets/METS:metsHdr/METS:agent"/></xsl:element><xsl:copy-of select="METS:dmdSec"/><xsl:element name="METS:amdSec"><xsl:element name="METS:techMD"><xsl:attribute name="ID">ARCLIB_001</xsl:attribute><xsl:element name="METS:mdWrap"><xsl:attribute name="MDTYPE">OTHER</xsl:attribute><xsl:element name="METS:xmlData"><xsl:element name="ARCLib:formats"><xsl:for-each-group
                                        select="$amdSecs/METS:mets/METS:amdSec/METS:techMD/METS:mdWrap/
                                        METS:xmlData/premis:object"
                                        group-by="concat(
                                        premis:objectCharacteristics/premis:format/
                                                    premis:formatDesignation/premis:formatName,
                                                    premis:objectCharacteristics/premis:format/
                                                    premis:formatDesignation/premis:formatVersion,
                                                    premis:objectCharacteristics/premis:format/
                                                premis:formatRegistry/premis:formatRegistryKey,
                                                premis:objectCharacteristics/premis:format/
                                                premis:formatRegistry/premis:formatRegistryName,
                                                     premis:objectCharacteristics/premis:creatingApplication/
                                                     premis:creatingApplicationName,
                                                     premis:objectCharacteristics/premis:creatingApplication/
                                                     premis:creatingApplicationVersion,
                                                     substring(premis:objectCharacteristics/premis:creatingApplication/
                                                     premis:dateCreatedByApplication, 1, 10),
                                                premis:preservationLevel/premis:preservationLevelValue,
                                                /METS:mets/METS:amdSec/METS:techMD/METS:mdWrap/
                                                        METS:xmlData/mix:mix[mix:BasicDigitalObjectInformation/
                                                        mix:ObjectIdentifier/mix:objectIdentifierValue/text()=
                                                        current()/premis:objectIdentifier/premis:objectIdentifierValue/text()]
                                                        /mix:ImageCaptureMetadata/mix:ScannerCapture/mix:ScannerModel/
                                                        mix:scannerModelSerialNo)"><xsl:element name="ARCLib:format"><xsl:element name="ARCLib:fileFormat"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:format/
                                                    premis:formatDesignation/premis:formatName"/></xsl:element><xsl:element name="ARCLib:formatVersion"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:format/
                                                    premis:formatDesignation/premis:formatVersion"/></xsl:element><xsl:element name="ARCLib:formatRegistryKey"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:format/
                                                premis:formatRegistry/premis:formatRegistryKey"/></xsl:element><xsl:element name="ARCLib:formatRegistryName"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:format/
                                                premis:formatRegistry/premis:formatRegistryName"/></xsl:element><xsl:element name="ARCLib:creatingApplicationName"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:creatingApplication/
                                                    premis:creatingApplicationName"/></xsl:element><xsl:element name="ARCLib:creatingApplicationVersion"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:creatingApplication/
                                                    premis:creatingApplicationVersion"/></xsl:element><xsl:element name="ARCLib:dateCreatedByApplication"><xsl:value-of
                                                    select="substring(premis:objectCharacteristics/
                                                    premis:creatingApplication/premis:dateCreatedByApplication, 1, 10)"/></xsl:element><xsl:element name="ARCLib:preservationLevelValue"><xsl:value-of
                                                    select="premis:preservationLevel/premis:preservationLevelValue"/></xsl:element><xsl:variable
                                                name="scannerModelSerialNo"
                                                select="/METS:mets/METS:amdSec/METS:techMD/METS:mdWrap/
                                                        METS:xmlData/mix:mix[mix:BasicDigitalObjectInformation/
                                                        mix:ObjectIdentifier/mix:objectIdentifierValue/text()=
                                                        current()/premis:objectIdentifier/premis:objectIdentifierValue/text()]
                                                        /mix:ImageCaptureMetadata/mix:ScannerCapture/mix:ScannerModel/
                                                        mix:scannerModelSerialNo"
                                        /><xsl:if test="$scannerModelSerialNo"><xsl:element name="ARCLib:scannerModelSerialNo"><xsl:value-of
                                                        select="$scannerModelSerialNo"/></xsl:element></xsl:if><xsl:element name="ARCLib:fileCount"><xsl:value-of select="count(current-group())"/></xsl:element><xsl:element name="ARCLib:size"><xsl:value-of
                                                    select="xs:decimal(sum(current-group()/premis:objectCharacteristics/premis:size/text()))"/></xsl:element></xsl:element></xsl:for-each-group></xsl:element></xsl:element></xsl:element></xsl:element></xsl:element><xsl:element name="METS:amdSec"><xsl:element name="METS:techMD"><xsl:attribute name="ID">ARCLIB_002</xsl:attribute><xsl:element name="METS:mdWrap"><xsl:attribute name="MDTYPE">OTHER</xsl:attribute><xsl:element name="METS:xmlData"><xsl:element name="ARCLib:eventAgents"><xsl:variable name="joinedEventAgents"><xsl:call-template name="eventAgentsT"><xsl:with-param name="amdSecs" select="$amdSecs"/></xsl:call-template></xsl:variable><xsl:for-each select="$joinedEventAgents/*"><xsl:sort select="ARCLib:eventDate"/><xsl:sort select="ARCLib:agentName"/><xsl:copy-of select="."/></xsl:for-each></xsl:element></xsl:element></xsl:element></xsl:element></xsl:element><xsl:element name="METS:amdSec"><xsl:element name="METS:techMD"><xsl:attribute name="ID">ARCLIB_003</xsl:attribute><xsl:element name="METS:mdWrap"><xsl:attribute name="MDTYPE">OTHER</xsl:attribute><xsl:element name="METS:xmlData"><xsl:element name="ARCLib:ImageCaptureInformation"><xsl:for-each-group
                                        select="$amdSecs/METS:mets/METS:amdSec/METS:techMD/METS:mdWrap/
                                        METS:xmlData/mix:mix/mix:ImageCaptureMetadata"
                                        group-by="concat(substring(mix:GeneralCaptureInformation/mix:dateTimeCreated, 1, 10),
                                                    mix:GeneralCaptureInformation/mix:imageProducer,
                                                    mix:ScannerCapture/mix:ScannerModel/mix:scannerModelSerialNo)"><xsl:element name="ARCLib:ImageCaptureMetadata"><xsl:element name="ARCLib:dateCreated"><xsl:value-of
                                                    select="substring(mix:GeneralCaptureInformation/mix:dateTimeCreated, 1, 10)"/></xsl:element><xsl:element name="ARCLib:imageProducer"><xsl:value-of
                                                    select="mix:GeneralCaptureInformation/mix:imageProducer"/></xsl:element><xsl:element name="ARCLib:scannerModelSerialNo"><xsl:value-of
                                                    select="mix:ScannerCapture/mix:ScannerModel/mix:scannerModelSerialNo"/></xsl:element><xsl:element name="ARCLib:eventCount"><xsl:value-of select="count(current-group())"/></xsl:element></xsl:element></xsl:for-each-group></xsl:element></xsl:element></xsl:element></xsl:element></xsl:element><xsl:element name="METS:amdSec"><xsl:element name="METS:techMD"><xsl:attribute name="ID">ARCLIB_004</xsl:attribute><xsl:element name="METS:mdWrap"><xsl:attribute name="MDTYPE">OTHER</xsl:attribute><xsl:element name="METS:xmlData"><xsl:element name="ARCLib:creatingApplications"><xsl:for-each-group
                                        select="$amdSecs/METS:mets/METS:amdSec/METS:techMD/METS:mdWrap/
                                        METS:xmlData/premis:object"
                                        group-by="concat(premis:objectCharacteristics/premis:creatingApplication/
                                        premis:creatingApplicationName,
                                                    premis:objectCharacteristics/premis:creatingApplication/
                                                    premis:creatingApplicationVersion,
                                                    substring(premis:objectCharacteristics/premis:creatingApplication/
                                                    premis:dateCreatedByApplication, 1, 10))"><xsl:element name="ARCLib:creatingApplication"><xsl:element name="ARCLib:creatingApplicationName"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:creatingApplication/
                                                    premis:creatingApplicationName"/></xsl:element><xsl:element name="ARCLib:creatingApplicationVersion"><xsl:value-of
                                                    select="premis:objectCharacteristics/premis:creatingApplication/
                                                    premis:creatingApplicationVersion"/></xsl:element><xsl:element name="ARCLib:dateCreatedByApplication"><xsl:value-of
                                                    select="substring(premis:objectCharacteristics/
                                                    premis:creatingApplication/premis:dateCreatedByApplication, 1, 10)"/></xsl:element><xsl:element name="ARCLib:eventCount"><xsl:value-of select="count(current-group())"/></xsl:element></xsl:element></xsl:for-each-group></xsl:element></xsl:element></xsl:element></xsl:element></xsl:element></xsl:copy></xsl:template><xsl:template name="eventAgentsT"><xsl:param name="amdSecs"/><xsl:for-each-group select="$amdSecs/METS:mets/METS:amdSec/METS:digiprovMD/METS:mdWrap/
                                                    METS:xmlData/premis:agent"
                            group-by="premis:agentIdentifier/premis:agentIdentifierValue"><xsl:variable name="agentName" select="premis:agentName"/><xsl:variable name="linkingDeviceID"
                          select="premis:agentIdentifier/premis:agentIdentifierValue"/><xsl:for-each-group select="$amdSecs/METS:mets/METS:amdSec/METS:digiprovMD/METS:mdWrap/
                                                    METS:xmlData/premis:event[premis:linkingAgentIdentifier/
                                                    premis:linkingAgentIdentifierValue/text() =
                                                    current-grouping-key()]"
                                group-by="concat(premis:eventType,substring(premis:eventDateTime,1,10))"><xsl:element name="ARCLib:eventAgent"><xsl:element name="ARCLib:eventType"><xsl:value-of
                                select="premis:eventType"/></xsl:element><xsl:element name="ARCLib:agentName"><xsl:value-of
                                select="$agentName"/></xsl:element><xsl:element name="ARCLib:linkingDeviceID"><xsl:value-of
                                select="$linkingDeviceID"/></xsl:element><xsl:element name="ARCLib:eventDate"><xsl:value-of
                                select="substring(premis:eventDateTime,1,10)"/></xsl:element><xsl:element name="ARCLib:fileCount"><xsl:value-of
                                select="count(current-group()/premis:linkingObjectIdentifier)"/></xsl:element></xsl:element></xsl:for-each-group></xsl:for-each-group><xsl:for-each-group
                select="$amdSecs/METS:mets/METS:amdSec/METS:techMD/
                                        METS:mdWrap/METS:xmlData/mix:mix/mix:ImageCaptureMetadata"
                group-by="concat(mix:ScannerCapture/mix:ScannerModel/mix:scannerModelName,
                                                    mix:ScannerCapture/mix:ScannerModel/mix:scannerModelSerialNo,
                                                    substring(mix:GeneralCaptureInformation/mix:dateTimeCreated, 1, 10))"><xsl:element name="ARCLib:eventAgent"><xsl:element name="ARCLib:eventType"><xsl:text>capture</xsl:text></xsl:element><xsl:element name="ARCLib:agentName"><xsl:value-of
                            select="mix:ScannerCapture/mix:ScannerModel/mix:scannerModelName"/></xsl:element><xsl:element name="ARCLib:linkingDeviceID"><xsl:value-of
                            select="concat(mix:ScannerCapture/mix:ScannerModel/mix:scannerModelName,''-'',
                                                    mix:ScannerCapture/mix:ScannerModel/mix:scannerModelSerialNo)"/></xsl:element><xsl:element name="ARCLib:eventDate"><xsl:value-of
                            select="substring(mix:GeneralCaptureInformation/mix:dateTimeCreated, 1, 10)"/></xsl:element><xsl:element name="ARCLib:fileCount"><xsl:value-of select="count(current-group())"/></xsl:element></xsl:element></xsl:for-each-group><xsl:for-each-group
                select="$amdSecs/METS:mets/METS:amdSec/METS:techMD/
                                        METS:mdWrap/METS:xmlData/mix:mix/mix:ImageCaptureMetadata"
                group-by="concat(mix:ScannerCapture/mix:ScanningSystemSoftware/mix:scanningSoftwareName,
                                                    mix:ScannerCapture/mix:ScanningSystemSoftware/mix:scanningSoftwareVersionNo,
                                                    substring(mix:GeneralCaptureInformation/mix:dateTimeCreated, 1, 10))"><xsl:element name="ARCLib:eventAgent"><xsl:element name="ARCLib:eventType"><xsl:text>capture</xsl:text></xsl:element><xsl:element name="ARCLib:agentName"><xsl:value-of
                            select="mix:ScannerCapture/mix:ScanningSystemSoftware/mix:scanningSoftwareName"/></xsl:element><xsl:element name="ARCLib:linkingDeviceID"><xsl:value-of
                            select="concat(mix:ScannerCapture/mix:ScanningSystemSoftware/mix:scanningSoftwareName,''-'',
                                                    mix:ScannerCapture/mix:ScanningSystemSoftware/mix:scanningSoftwareVersionNo)"/></xsl:element><xsl:element name="ARCLib:eventDate"><xsl:value-of
                            select="substring(mix:GeneralCaptureInformation/mix:dateTimeCreated, 1, 10)"/></xsl:element><xsl:element name="ARCLib:fileCount"><xsl:value-of select="count(current-group())"/></xsl:element></xsl:element></xsl:for-each-group></xsl:template><xsl:template name="copy-children"><xsl:copy-of select="./*"/></xsl:template><xsl:template match="node()|@*"><xsl:copy><xsl:apply-templates select="@*|node()"/></xsl:copy></xsl:template></xsl:stylesheet>
');

INSERT INTO public.arclib_producer_profile(id, external_id, name, created, updated, debugging_mode_active, producer_id, validation_profile_id, sip_profile_id, workflow_definition_id, workflow_config)
VALUES ('3accf530-d9ae-4c0f-ab47-08676103ccee', 'Proarc Producer Profile', 'Proarc Producer Profile', current_timestamp, current_timestamp, true, '2873084d-a73e-40e8-85ed-7d77e13b36bb', 'c426ebb9-0571-4f76-bbb3-4ad7b7f716f6', '240fee5b-04da-47d2-9064-5515fa97fd4f', 'a8bfabaa-fdbc-4467-a215-b20d9146fe81', '{"fixityCheck":{"0":{"methods":"COMMON, BAGIT","continueOnMissingFiles":false,"continueOnUnsupportedChecksumType":false,"continueOnInvalidChecksums":false}},"antivirus":{"0":{"type":"CLAMAV","cmd":{"0":"clamscan","1":"-r"},"infectedSipAction":"QUARANTINE"}},"formatIdentification":{"0":{"type":"DROID","pathsAndFormats":{}}}}');