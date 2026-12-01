// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS GenericStoreTransformInfoObjectConfig INHERIT TransformInfoObjectConfig
   VAR f_logUtil
   VAR f_abeClientInformation
   MESSAGE initFields_GenericStoreTransform_7e16765a80 METHOD jm1()
   MESSAGE jinit_GenericStoreTransformInfoO_8472edb15a METHOD jm2(l_abeClientInformation, l_transformInfoInterface)
   MESSAGE jinit_GenericStoreTransformInfoO_8472edb15b METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document)
   MESSAGE jinit_GenericStoreTransformInfoO_8472edb15c METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type)
   METHOD generate_1(l_objectConfigDocument)
   METHOD createReplaceHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString)
   METHOD createHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString)
   METHOD generate_2(l_objectConfigDocumentString, l_hashMap)
ENDCLASS

CREATE CLASS GenericStoreTransformInfoObjectConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericStoreTransformInfoObjectConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericStoreTransformInfoObjectConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericStoreTransformInfoObjectConfig_jstatics
   RETURN Self

METHOD jm1() CLASS GenericStoreTransformInfoObjectConfig
   GenericStoreTransformInfoObjectConfig_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_abeClientInformation, l_transformInfoInterface) CLASS GenericStoreTransformInfoObjectConfig
        ::TransformInfoObjectConfig:jinit_TransformInfoObjectConfig_1( l_transformInfoInterface )
        ::initFields_GenericStoreTransform_7e16765a80()
        Self:f_abeClientInformation := l_abeClientInformation
   RETURN Self

    
METHOD jm3(l_abeClientInformation, l_transformInfoInterface, l_document) CLASS GenericStoreTransformInfoObjectConfig
        ::TransformInfoObjectConfig:jinit_TransformInfoObjectConfig_2( l_transformInfoInterface, l_document )
        ::initFields_GenericStoreTransform_7e16765a80()
        Self:f_abeClientInformation := l_abeClientInformation
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD jm4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type) CLASS GenericStoreTransformInfoObjectConfig
        ::TransformInfoObjectConfig:jinit_TransformInfoObjectConfig_3( l_transformInfoInterface, l_name, l_type )
        ::initFields_GenericStoreTransform_7e16765a80()
        Self:f_abeClientInformation := l_abeClientInformation
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD generate_1(l_objectConfigDocument) CLASS GenericStoreTransformInfoObjectConfig
   LOCAL l_stringBuffer, l_transformInfoHttpStoreInterface, l_objectConfigDocumentString, l_replaceHashMap
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"TransformInfo: " )
            IF ( ::getTransformInfoInterface_0() != NIL )
                l_stringBuffer:append_1( ::getTransformInfoInterface_0():getName_0() )
            ELSE
                l_stringBuffer:append_1( e"No Owner!?#@" )
            ENDIF
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"generate()" )
        ENDIF
        l_transformInfoHttpStoreInterface := ::getTransformInfoInterface_0()
        l_objectConfigDocumentString := XmlDocumentHelper_jcls():toString_1( l_objectConfigDocument )
        l_replaceHashMap := ::createReplaceHashMap_2( l_transformInfoHttpStoreInterface, l_objectConfigDocumentString )
        RETURN ::generate_2( l_objectConfigDocumentString, l_replaceHashMap )

    
METHOD createReplaceHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString) CLASS GenericStoreTransformInfoObjectConfig
   LOCAL l_storeName, l_hashMap, l_transformInfoObjectConfigData, l_pageName
        l_storeName := l_transformInfoHttpStoreInterface:getStoreName_0()
        l_hashMap := ::createHashMap_2( l_transformInfoHttpStoreInterface, l_objectConfigDocumentString )
        l_transformInfoObjectConfigData := TransformInfoObjectConfigData_jcls():getInstance_0()
        l_hashMap:put_2( ( l_transformInfoObjectConfigData:f_VARKEY + StoreFrontData_jcls():getInstance_0():f_NAME ), l_storeName )
        l_pageName := TransformTemplateCustomizerUtil_jcls():getInstance_0():getPageNameHack_2( ::getTransformInfoInterface_0():getName_0(), l_storeName )
        l_hashMap:put_2( ( l_transformInfoObjectConfigData:f_VARKEY + TransformInfoData_jcls():getInstance_0():f_PARTIAL ), l_pageName )
        RETURN l_hashMap

    
METHOD createHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString) CLASS GenericStoreTransformInfoObjectConfig
   LOCAL l_hashMap, l_storeName, l_propertiesHashMap, l_templateNameOverride, l_templateNameStringBuffer, l_templateNameKey, l_templateInterface, l_selectedTemplate
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_storeName := l_transformInfoHttpStoreInterface:getStoreName_0()
        l_propertiesHashMap := l_transformInfoHttpStoreInterface:getPropertiesHashMap_0()
        l_templateNameOverride := StringUtil_jcls():getInstance_0():getNonNull_1( l_propertiesHashMap:get_1( TransformInfoData_jcls():getInstance_0():f_PARTIAL ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"TemplateNameOverride: " + l_templateNameOverride ), Self, e"generate()" )
        ENDIF
        l_templateNameStringBuffer := StringMaker():jinit_StringMaker_0()
        l_templateNameStringBuffer:append_1( l_storeName )
        l_templateNameStringBuffer:append_1( l_templateNameOverride )
        l_templateNameStringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_templateNameStringBuffer:append_1( RootTransformInfoData_jcls():f_NAME )
        l_templateNameKey := ( TransformInfoObjectConfigData_jcls():getInstance_0():f_VARKEY + TransformInfoData_jcls():getInstance_0():f_OWNER )
        IF ( l_objectConfigDocumentString:indexOf_1( l_templateNameKey ) != JR_I32( - ( 1 ) ) )
            l_templateInterface := TransformTemplateFactory_jcls():getInstance_0():getInstance_4( Self:f_abeClientInformation, l_templateNameStringBuffer:toString_0(), l_transformInfoHttpStoreInterface:getPropertiesHashMap_0(), l_transformInfoHttpStoreInterface:getPageContext_0() )
            l_selectedTemplate := l_templateInterface:getName_0()
            l_hashMap:put_2( l_templateNameKey, l_selectedTemplate )
        ENDIF
        RETURN l_hashMap

    
METHOD generate_2(l_objectConfigDocumentString, l_hashMap) CLASS GenericStoreTransformInfoObjectConfig
   LOCAL l_replace, l_newObjectConfigDocument
        l_replace := Replace():jinit_Replace_1( l_hashMap )
        l_newObjectConfigDocument := DomDocumentHelper_jcls():create_1( l_replace:all_1( l_objectConfigDocumentString ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Final ObjectConfig: " + XmlDocumentHelper_jcls():toString_1( l_newObjectConfigDocument ) ), Self, e"generate()" )
        ENDIF
        RETURN l_newObjectConfigDocument



