// Generated Code Do Not Modify
// package views.compound.objectConfig
#include "hbclass.ch"

CREATE CLASS CompoundContextTransformInfoObjectConfig INHERIT GenericStoreTransformInfoObjectConfig
   VAR f_logUtil
   MESSAGE initFields_CompoundContextTransf_d3f19b6948 METHOD jm1()
   MESSAGE jinit_CompoundContextTransformIn_025bc83274 METHOD jm2(l_abeClientInformation, l_transformInfoInterface)
   MESSAGE jinit_CompoundContextTransformIn_025bc83275 METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document)
   MESSAGE jinit_CompoundContextTransformIn_025bc83276 METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type)
   METHOD get_0()
   METHOD createInputStream_0()
ENDCLASS

CREATE CLASS CompoundContextTransformInfoObjectConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundContextTransformInfoObjectConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundContextTransformInfoObjectConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundContextTransformInfoObjectConfig_jstatics
   RETURN Self

METHOD jm1() CLASS CompoundContextTransformInfoObjectConfig
   CompoundContextTransformInfoObjectConfig_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_abeClientInformation, l_transformInfoInterface) CLASS CompoundContextTransformInfoObjectConfig
        ::GenericStoreTransformInfoObjectConfig:jinit_GenericStoreTransformInfoO_8472edb15a( l_abeClientInformation, l_transformInfoInterface )
        ::initFields_CompoundContextTransf_d3f19b6948()
   RETURN Self

    
METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document) CLASS CompoundContextTransformInfoObjectConfig
        ::GenericStoreTransformInfoObjectConfig:jinit_GenericStoreTransformInfoO_8472edb15b( l_abeClientInformation, l_transformInfoInterface, l_document )
        ::initFields_CompoundContextTransf_d3f19b6948()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type) CLASS CompoundContextTransformInfoObjectConfig
        ::GenericStoreTransformInfoObjectConfig:jinit_GenericStoreTransformInfoO_8472edb15c( l_abeClientInformation, l_transformInfoInterface, l_name, l_type )
        ::initFields_CompoundContextTransf_d3f19b6948()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD get_0() CLASS CompoundContextTransformInfoObjectConfig
   LOCAL l_storeName, l_httpTransformInfoInterface, l_templateNameOverride, l_stringBuffer, l_rootComponentInterface, l_viewVector, l_rootView, l_startXMLHeader, l_endXMLHeader, l_size, l_index, jvforN73980, l_objectConfigTransformInfoDomNode, l_templateKey, l_componentInterface, l_replacementViewString, l_templateValue, l_replace
        l_storeName := ::getTransformInfoInterface_0():getStoreName_0()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        l_templateNameOverride := StringUtil_jcls():getInstance_0():getNonNull_1( l_httpTransformInfoInterface:getPropertiesHashMap_0():get_1( TransformInfoData_jcls():getInstance_0():f_PARTIAL ) )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_storeName )
        l_stringBuffer:append_1( l_templateNameOverride )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( RootTransformInfoData_jcls():f_NAME )
        l_rootComponentInterface := TransformFactory_jcls():getInstance_0():getInstance_3( ::f_abeClientInformation, l_stringBuffer:toString_0(), ::getTransformInfoInterface_0() )
        l_viewVector := ::getTransformDomNodes_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Root View Called with: " + JR_Str( l_viewVector:size_0() ) ), Self, e"get(transformInfoInterface)" )
        ENDIF
        l_rootView := l_rootComponentInterface:view_0()
        l_startXMLHeader := e"<xsl:text disable-output-escaping=\"yes\" ><![CDATA["
        l_endXMLHeader := e"]]></xsl:text>"
        l_size := l_viewVector:size_0()
        l_index := 0
        jvforN73980 := .T.
        DO WHILE IIF( jvforN73980, ( jvforN73980 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_objectConfigTransformInfoDomNode := l_viewVector:get_1( l_index )
            l_templateKey := l_objectConfigTransformInfoDomNode:getReplaceKey_0()
            l_componentInterface := TransformFactory_jcls():getInstance_0():getInstance_3( ::f_abeClientInformation, l_objectConfigTransformInfoDomNode:getTransformInfoInterface_0():getName_0(), ::getTransformInfoInterface_0() )
            l_replacementViewString := l_componentInterface:view_0()
            l_replacementViewString := DocumentToNode_jcls():convertDocumentToNodeString_1( l_replacementViewString )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_startXMLHeader )
            l_stringBuffer:append_1( l_replacementViewString )
            l_stringBuffer:append_1( l_endXMLHeader )
            l_templateValue := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( e"Replacing: " )
                l_stringBuffer:append_1( l_templateKey )
                l_stringBuffer:append_1( e" with " )
                l_stringBuffer:append_1( l_templateValue )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"get()" )
            ENDIF
            l_replace := Replace():jinit_Replace_2( l_templateKey, l_templateValue )
            l_rootView := l_replace:all_1( l_rootView )
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"End: Result of a compound view: " + l_rootView ), Self, e"get()" )
        ENDIF
        RETURN l_rootView

    
METHOD createInputStream_0() CLASS CompoundContextTransformInfoObjectConfig
   LOCAL l_completeTemplateViewBytes, l_bais
        l_completeTemplateViewBytes := ::get_0():getBytes_0()
        l_bais := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_completeTemplateViewBytes )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Template: " + String_jcls():newString_1( l_completeTemplateViewBytes ):toString_0() ), Self, e"createInputStream()" )
        ENDIF
        RETURN l_bais



