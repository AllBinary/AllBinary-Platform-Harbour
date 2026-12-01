// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.template.objectConfig
#include "hbclass.ch"

CREATE CLASS InsertTemplateCustomizerTransfor_ec00365434 INHERIT NoTemplateTransformInfoObjectConfig
   VAR f_logUtil
   MESSAGE initFields_InsertTemplateCustomi_cc64cea908 METHOD jm1()
   MESSAGE jinit_InsertTemplateCustomizerTr_ac4cd9fb61 METHOD jm2(l_transformInfoInterface)
   MESSAGE jinit_InsertTemplateCustomizerTr_ac4cd9fb62 METHOD jm3(l_transformInfoInterface, l_document)
   MESSAGE jinit_InsertTemplateCustomizerTr_ac4cd9fb63 METHOD jm4(l_transformInfoInterface, l_name, l_type)
   METHOD set_1(l_aParentViewName)
ENDCLASS

CREATE CLASS InsertTemplateCustomizerTransfor_ec00365434_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertTemplateCustomizerTransfor_ec00365434_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertTemplateCustomizerTransfor_ec00365434_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertTemplateCustomizerTransfor_ec00365434_jstatics
   RETURN Self

METHOD jm1() CLASS InsertTemplateCustomizerTransfor_ec00365434
   InsertTemplateCustomizerTransfor_ec00365434_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS InsertTemplateCustomizerTransfor_ec00365434
        ::NoTemplateTransformInfoObjectConfig:jinit_NoTemplateTransformInfoObjectConfig_1( l_transformInfoInterface )
        ::initFields_InsertTemplateCustomi_cc64cea908()
   RETURN Self

    
METHOD jm3(l_transformInfoInterface, l_document) CLASS InsertTemplateCustomizerTransfor_ec00365434
        ::NoTemplateTransformInfoObjectConfig:jinit_NoTemplateTransformInfoObjectConfig_2( l_transformInfoInterface, l_document )
        ::initFields_InsertTemplateCustomi_cc64cea908()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD jm4(l_transformInfoInterface, l_name, l_type) CLASS InsertTemplateCustomizerTransfor_ec00365434
        ::NoTemplateTransformInfoObjectConfig:jinit_NoTemplateTransformInfoObjectConfig_3( l_transformInfoInterface, l_name, l_type )
        ::initFields_InsertTemplateCustomi_cc64cea908()
        ::setDocument_1( ::generate_1( ::toXmlDoc_0() ) )
   RETURN Self

    
METHOD set_1(l_aParentViewName) CLASS InsertTemplateCustomizerTransfor_ec00365434
   LOCAL l_document, l_parentComponentsNodeList, l_componentNode, l_objectConfigNode, l_parentComponentsNode, l_transformInfoDomNodeView
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Setting: " + l_aParentViewName ), Self, e"set()" )
        ENDIF
        l_document := ::toXmlDoc_0()
        l_parentComponentsNodeList := l_document:getElementsByTagName_1( TransformInfosData_jcls():getInstance_0():f_NAME )
        IF ( ( l_parentComponentsNodeList != NIL ) .AND. ( l_parentComponentsNodeList:getLength_0() > 0 ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Replacing", Self, e"set()" )
            ENDIF
            l_componentNode := l_parentComponentsNodeList:item_1( 0 ):getChildNodes_0():item_1( 0 )
            IF ( l_componentNode != NIL )
                l_document:removeChild_1( l_componentNode )
            ENDIF
            l_parentComponentsNodeList:item_1( 0 ):appendChild_1( TransformInfoDomNodeView():jinit_TransformInfoDomNodeView_1( l_aParentViewName ):toXmlNode_1( l_document ) )
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Setting", Self, e"set()" )
            ENDIF
            l_objectConfigNode := l_document:getElementsByTagName_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME ):item_1( 0 )
            l_parentComponentsNode := l_document:createElement_1( TransformInfosData_jcls():getInstance_0():f_NAME )
            l_objectConfigNode:appendChild_1( l_parentComponentsNode )
            l_transformInfoDomNodeView := TransformInfoDomNodeView():jinit_TransformInfoDomNodeView_1( l_aParentViewName )
            l_parentComponentsNode:appendChild_1( l_transformInfoDomNodeView:toXmlNode_1( l_document ) )
        ENDIF
    RETURN NIL



