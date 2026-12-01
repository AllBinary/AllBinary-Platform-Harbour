// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.tax
#include "hbclass.ch"

CREATE CLASS TaxFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_TAXATIONFILENAME
   METHOD initFields_TaxFactory()
   METHOD jinit_TaxFactory_0()
   METHOD getInstance_2(l_abeClientInformation, l_storeFrontInterface)
ENDCLASS

CREATE CLASS TaxFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TaxFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TaxFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TaxFactory_jstatics
    ::f_instance := TaxFactory():jinit_TaxFactory_0()
   RETURN Self

METHOD initFields_TaxFactory() CLASS TaxFactory
   TaxFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_TAXATIONFILENAME := e"taxationMethod.xml"
   RETURN Self

    
METHOD getInstance_0() CLASS TaxFactory_jstatics
        RETURN TaxFactory_jcls():f_instance

    
METHOD jinit_TaxFactory_0() CLASS TaxFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TaxFactory()
   RETURN Self

    
METHOD getInstance_2(l_abeClientInformation, l_storeFrontInterface) CLASS TaxFactory
   LOCAL l_stringBuffer, l_abPath, l_transformInfoObjectConfigData, l_data, l_document, l_taxNameNodeList, l_index, jvforN73084, l_node, l_nodeList, l_classNameNode, l_className
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( l_storeFrontInterface:getName_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_stringBuffer:append_1( e"generic" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_stringBuffer:append_1( e"taxes" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_abPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), ::f_TAXATIONFILENAME )
        l_transformInfoObjectConfigData := TransformInfoObjectConfigData_jcls():getInstance_0()
        l_data := CryptFileReader():jinit_CryptFileReader_2( l_transformInfoObjectConfigData:f_UNCRYPTED_EXTENSION, l_transformInfoObjectConfigData:f_ENCRYPTED_EXTENSION ):get_1( l_abPath )
        l_document := DomDocumentHelper_jcls():create_1( l_data )
        l_taxNameNodeList := l_document:getElementsByTagName_1( TaxData_jcls():f_NAME )
        l_index := 0
        jvforN73084 := .T.
        DO WHILE IIF( jvforN73084, ( jvforN73084 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_taxNameNodeList:getLength_0() ) )
            l_node := l_taxNameNodeList:item_1( l_index )
            l_nodeList := l_node:getChildNodes_0()
            IF ( l_nodeList != NIL )
                l_classNameNode := DomSearchHelper_jcls():getNode_2( DynamicObjectData_jcls():f_NAME, l_nodeList )
                IF ( l_classNameNode != NIL )
                    l_className := DomNodeHelper_jcls():getTextNodeValue_1( l_classNameNode )
                    RETURN AbeFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_className )
                ELSE
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAX )
                        Self:f_logUtil:putF_3( e"Class Node Null", Self, Self:f_commonStrings:f_GET_INSTANCE )
                    ENDIF
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAX )
                    Self:f_logUtil:putF_3( e"Tax Name Node Node Children", Self, Self:f_commonStrings:f_GET_INSTANCE )
                ENDIF
            ENDIF
        ENDDO
        RETURN SimpleStateTaxModule():jinit_SimpleStateTaxModule_0()



