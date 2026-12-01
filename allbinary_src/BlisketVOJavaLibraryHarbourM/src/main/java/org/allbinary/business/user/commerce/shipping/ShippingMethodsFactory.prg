// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping
#include "hbclass.ch"

CREATE CLASS ShippingMethodsFactory INHERIT JObject
   VAR f_defaultShippingMethodInterface
   VAR f_document
   VAR f_shippingVector
   METHOD initFields_ShippingMethodsFactory()
   METHOD jinit_ShippingMethodsFactory_2(l_abeClientInformation, l_storeFrontInterface)
   METHOD getInstance_0()
   METHOD getDefaultInstance_0()
ENDCLASS

CREATE CLASS ShippingMethodsFactory_jstatics
   VAR f_SHIPPINGMETHODSFILEPATHSTRING
   VAR f_SHIPPINGMETHODSFILENAME INIT e"shippingMethods.xml"
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingMethodsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingMethodsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingMethodsFactory_jstatics
   LOCAL l_stringBuffer, l_sep
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_sep := AbPathData_jcls():getInstance_0():f_SEPARATOR
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"generic" )
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"shipping" )
        l_stringBuffer:append_1( l_sep )
        ShippingMethodsFactory_jcls():f_SHIPPINGMETHODSFILEPATHSTRING := l_stringBuffer:toString_0()
   RETURN Self

METHOD initFields_ShippingMethodsFactory() CLASS ShippingMethodsFactory
   ShippingMethodsFactory_jcls()
   RETURN Self

    
    
METHOD jinit_ShippingMethodsFactory_2(l_abeClientInformation, l_storeFrontInterface) CLASS ShippingMethodsFactory
   LOCAL l_stringBuffer, l_sep, l_abPath, l_data, l_nodeList, l_index, jvforN72558, l_node, l_shippingMethodNodeChildren, l_shippingMethodNameNode, l_classNameNode, l_shippingMethodClassName, l_shippingMethodInterface, l_defaultShippingMethodNameNode, l_defaultShippingMethodNameNodeValue
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingMethodsFactory()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_sep := AbPathData_jcls():getInstance_0():f_SEPARATOR
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( l_storeFrontInterface:getName_0() )
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( ShippingMethodsFactory_jcls():f_SHIPPINGMETHODSFILEPATHSTRING )
        l_abPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), ShippingMethodsFactory_jcls():f_SHIPPINGMETHODSFILENAME )
        l_data := CryptFileReader():jinit_CryptFileReader_2( TransformInfoObjectConfigData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( l_abPath )
        Self:f_document := DomDocumentHelper_jcls():create_1( l_data )
        Self:f_shippingVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_nodeList := Self:f_document:getElementsByTagName_1( ShippingMethodsData_jcls():f_NAME )
        l_index := 0
        jvforN72558 := .T.
        DO WHILE IIF( jvforN72558, ( jvforN72558 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_node := l_nodeList:item_1( l_index )
            l_shippingMethodNodeChildren := l_node:getChildNodes_0()
            l_shippingMethodNameNode := DomSearchHelper_jcls():getNode_2( ShippingMethodData_jcls():f_NAME, l_shippingMethodNodeChildren )
            l_classNameNode := DomSearchHelper_jcls():getNode_2( DynamicObjectData_jcls():f_NAME, l_shippingMethodNameNode:getChildNodes_0() )
            l_shippingMethodClassName := DomNodeHelper_jcls():getTextNodeValue_1( l_classNameNode )
            l_shippingMethodInterface := AbeFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_shippingMethodClassName )
            Self:f_shippingVector:add_1( l_shippingMethodInterface )
            l_defaultShippingMethodNameNode := DomSearchHelper_jcls():getNode_2( ShippingMethodData_jcls():f_DEFAULT, l_shippingMethodNameNode:getChildNodes_0() )
            l_defaultShippingMethodNameNodeValue := DomNodeHelper_jcls():getTextNodeValue_1( l_defaultShippingMethodNameNode )
            IF ( ( l_defaultShippingMethodNameNodeValue != NIL ) .AND. ( l_defaultShippingMethodNameNodeValue:compareTo_1( ShippingMethodData_jcls():f_DEFAULT ) == 0 ) )
                Self:f_defaultShippingMethodInterface := l_shippingMethodInterface
            ENDIF
        ENDDO
        IF ( Self:f_shippingVector:size_0() < 1 )
            Self:f_defaultShippingMethodInterface := BasicWeightShippingModuleView():jinit_BasicWeightShippingModuleView_0()
            Self:f_shippingVector:add_1( Self:f_defaultShippingMethodInterface )
            Self:f_shippingVector:add_1( NoShippingModuleView():jinit_NoShippingModuleView_0() )
        ENDIF
   RETURN Self

    
METHOD getInstance_0() CLASS ShippingMethodsFactory
        RETURN Self:f_shippingVector

    
METHOD getDefaultInstance_0() CLASS ShippingMethodsFactory
        RETURN Self:f_defaultShippingMethodInterface



