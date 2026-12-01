// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.template.objectConfig
#include "hbclass.ch"

CREATE CLASS NoTemplateTransformInfoObjectConfig INHERIT TransformInfoObjectConfig
   VAR f_logUtil
   MESSAGE initFields_NoTemplateTransformIn_8ebc442f4f METHOD jm1()
   MESSAGE jinit_NoTemplateTransformInfoObjectConfig_1 METHOD jm2(l_transformInfoInterface)
   MESSAGE jinit_NoTemplateTransformInfoObjectConfig_2 METHOD jm3(l_transformInfoInterface, l_document)
   MESSAGE jinit_NoTemplateTransformInfoObjectConfig_3 METHOD jm4(l_transformInfoInterface, l_name, l_type)
   METHOD generate_1(l_objectConfigDocument)
ENDCLASS

CREATE CLASS NoTemplateTransformInfoObjectConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoTemplateTransformInfoObjectConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoTemplateTransformInfoObjectConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoTemplateTransformInfoObjectConfig_jstatics
   RETURN Self

METHOD jm1() CLASS NoTemplateTransformInfoObjectConfig
   NoTemplateTransformInfoObjectConfig_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS NoTemplateTransformInfoObjectConfig
        ::TransformInfoObjectConfig:jinit_TransformInfoObjectConfig_1( l_transformInfoInterface )
        ::initFields_NoTemplateTransformIn_8ebc442f4f()
   RETURN Self

    
METHOD jm3(l_transformInfoInterface, l_document) CLASS NoTemplateTransformInfoObjectConfig
        ::TransformInfoObjectConfig:jinit_TransformInfoObjectConfig_2( l_transformInfoInterface, l_document )
        ::initFields_NoTemplateTransformIn_8ebc442f4f()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD jm4(l_transformInfoInterface, l_name, l_type) CLASS NoTemplateTransformInfoObjectConfig
        ::TransformInfoObjectConfig:jinit_TransformInfoObjectConfig_3( l_transformInfoInterface, l_name, l_type )
        ::initFields_NoTemplateTransformIn_8ebc442f4f()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD generate_1(l_objectConfigDocument) CLASS NoTemplateTransformInfoObjectConfig
   LOCAL l_docString, l_storeName, l_viewName, l_hashMap, l_VARKEY, l_pageName, l_replace, l_newObjectConfigDocument
        l_docString := XmlDocumentHelper_jcls():toString_1( l_objectConfigDocument )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Initial ObjectConfig: " + l_docString ), Self, e"generate()" )
        ENDIF
        l_storeName := ::getTransformInfoInterface_0():getStoreName_0()
        l_viewName := ::getTransformInfoInterface_0():getName_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_VARKEY := TransformInfoObjectConfigData_jcls():getInstance_0():f_VARKEY
        l_hashMap:put_2( ( l_VARKEY + StoreFrontData_jcls():getInstance_0():f_NAME ), l_storeName )
        l_hashMap:put_2( ( l_VARKEY + TransformInfoData_jcls():getInstance_0():f_OWNER ), l_viewName )
        l_pageName := TransformTemplateCustomizerUtil_jcls():getInstance_0():getPageNameHack_2( ::getTransformInfoInterface_0():getName_0(), ::getTransformInfoInterface_0():getStoreName_0() )
        l_hashMap:put_2( ( l_VARKEY + TransformInfoData_jcls():getInstance_0():f_PARTIAL ), l_pageName )
        l_replace := Replace():jinit_Replace_1( l_hashMap )
        l_newObjectConfigDocument := DomDocumentHelper_jcls():create_1( l_replace:all_1( l_docString ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Final ObjectConfig: " + XmlDocumentHelper_jcls():toString_1( l_newObjectConfigDocument ) ), Self, e"generate()" )
        ENDIF
        RETURN l_newObjectConfigDocument



