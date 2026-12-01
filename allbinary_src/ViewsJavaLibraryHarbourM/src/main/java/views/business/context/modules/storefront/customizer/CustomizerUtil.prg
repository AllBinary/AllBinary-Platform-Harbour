// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer
#include "hbclass.ch"

CREATE CLASS CustomizerUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_CustomizerUtil()
   METHOD jinit_CustomizerUtil_0()
   METHOD getTransformInfoInterfaceToCustomize_2(l_customizerTransformInfoInterface, l_transformInfoInterface)
   METHOD getTransformInfoObjectConfigComp_03fb84e99d(l_customizerTransformInfoInterface, l_transformInfoInterface)
   METHOD getTransformInfoObjectConfigComponentNodes_1(l_transformInfoInterface)
   METHOD getTransformInfoObjectConfigGrou_73ead2d6bb(l_transformInfoInterface)
   METHOD insert_2(l_transformInfoInterface, l_domNodeInterface)
   METHOD write_2(l_specifiedTransformInfoInterface, l_documentString)
   METHOD getViewDataForComponentsInObjectConfig_1(l_transformInfoInterface)
ENDCLASS

CREATE CLASS CustomizerUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CustomizerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomizerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomizerUtil_jstatics
    ::f_instance := CustomizerUtil():jinit_CustomizerUtil_0()
   RETURN Self

METHOD initFields_CustomizerUtil() CLASS CustomizerUtil
   CustomizerUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS CustomizerUtil_jstatics
        RETURN CustomizerUtil_jcls():f_instance

    
METHOD jinit_CustomizerUtil_0() CLASS CustomizerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CustomizerUtil()
   RETURN Self

    
METHOD getTransformInfoInterfaceToCustomize_2(l_customizerTransformInfoInterface, l_transformInfoInterface) CLASS CustomizerUtil
   LOCAL l_transformInfoEntityInterface, l_viewName, l_httpTransformInfoInterface, l_customizedTransformInfoInterface
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_customizerTransformInfoInterface:getName_0() ), Self, e"getTransformInfoInterfaceToCustomize()" )
        ENDIF
        l_transformInfoEntityInterface := TransformInfoEntityBuilder_jcls():getInstance_0()
        l_viewName := l_transformInfoInterface:getName_0()
        l_httpTransformInfoInterface := l_customizerTransformInfoInterface
        l_customizedTransformInfoInterface := l_transformInfoEntityInterface:get_3( l_viewName, l_httpTransformInfoInterface:getPropertiesHashMap_0(), l_httpTransformInfoInterface:getPageContext_0() )
        RETURN l_customizedTransformInfoInterface

    
METHOD getTransformInfoObjectConfigComp_03fb84e99d(l_customizerTransformInfoInterface, l_transformInfoInterface) CLASS CustomizerUtil
   LOCAL l_transformInfoEntityInterface, l_viewName, l_httpTransformInfoInterface, l_customizedTransformInfoInterface
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_customizerTransformInfoInterface:getName_0() ), Self, e"getTransformInfoObjectConfigComponentNodesToCustomize()" )
        ENDIF
        l_transformInfoEntityInterface := TransformInfoEntityBuilder_jcls():getInstance_0()
        l_viewName := l_transformInfoInterface:getName_0()
        l_httpTransformInfoInterface := l_customizerTransformInfoInterface
        l_customizedTransformInfoInterface := l_transformInfoEntityInterface:get_3( l_viewName, l_httpTransformInfoInterface:getPropertiesHashMap_0(), l_httpTransformInfoInterface:getPageContext_0() )
        RETURN ::getTransformInfoObjectConfigComponentNodes_1( l_customizedTransformInfoInterface )

    
METHOD getTransformInfoObjectConfigComponentNodes_1(l_transformInfoInterface) CLASS CustomizerUtil
   LOCAL l_transformInfoObjectConfigInterface
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"getTransformInfoObjectConfigComponentNodes()" )
        ENDIF
        l_transformInfoObjectConfigInterface := l_transformInfoInterface:getObjectConfigInterface_0()
        RETURN l_transformInfoObjectConfigInterface:getTransforms_0()

    
METHOD getTransformInfoObjectConfigGrou_73ead2d6bb(l_transformInfoInterface) CLASS CustomizerUtil
   LOCAL l_transformInfoObjectConfigInterface
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"getTransformInfoObjectConfigComponentNodes()" )
        ENDIF
        l_transformInfoObjectConfigInterface := l_transformInfoInterface:getObjectConfigInterface_0()
        RETURN l_transformInfoObjectConfigInterface:getGroupTransforms_0()

    
METHOD insert_2(l_transformInfoInterface, l_domNodeInterface) CLASS CustomizerUtil
   LOCAL l_transformInfoEntityInterface, l_allViewsToBeModified, l_document, l_documentString, l_stringBuffer, l_size, l_index, jvforN75563, l_transformInfo, l_viewNameOfViewToBeModified, l_httpTransformInfoInterface, l_specifiedTransformInfoInterface
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"insert()" )
        ENDIF
        l_transformInfoEntityInterface := TransformInfoEntityBuilder_jcls():getInstance_0()
        l_allViewsToBeModified := ::getTransformInfoObjectConfigGrou_73ead2d6bb( l_transformInfoInterface )
        l_document := DomDocumentHelper_jcls():create_0()
        l_document:appendChild_1( l_domNodeInterface:toXmlNode_1( l_document ) )
        l_documentString := XmlDocumentHelper_jcls():toString_1( l_document )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer:append_1( e"Total Views For Modification: " )
            l_stringBuffer:appendint_1( l_allViewsToBeModified:size_0() )
            l_stringBuffer:append_1( e" New Xml/Data: " )
            l_stringBuffer:append_1( l_documentString )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"insert()" )
        ENDIF
        l_transformInfoInterface:setData_1( l_documentString )
        l_size := l_allViewsToBeModified:size_0()
        l_index := 0
        jvforN75563 := .T.
        DO WHILE IIF( jvforN75563, ( jvforN75563 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_transformInfo := l_allViewsToBeModified:get_1( l_index )
            l_viewNameOfViewToBeModified := l_transformInfo:getName_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( l_transformInfoInterface:getName_0() )
                l_stringBuffer:append_1( e" is modifying view: " )
                l_stringBuffer:append_1( l_viewNameOfViewToBeModified )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"insert()" )
            ENDIF
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_specifiedTransformInfoInterface := l_transformInfoEntityInterface:get_3( l_viewNameOfViewToBeModified, l_httpTransformInfoInterface:getPropertiesHashMap_0(), l_httpTransformInfoInterface:getPageContext_0() )
            IF ( l_specifiedTransformInfoInterface == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( l_transformInfoInterface:getName_0() )
                    l_stringBuffer:append_1( e" is unable to add data to view: " )
                    l_stringBuffer:append_1( l_viewNameOfViewToBeModified )
                    l_stringBuffer:append_1( e" since it does not exist" )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"insert()" )
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( ( l_transformInfoInterface:getName_0() + e" is adding data to view: " ) + l_viewNameOfViewToBeModified ), Self, e"insert()" )
                ENDIF
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( l_viewNameOfViewToBeModified )
                    l_stringBuffer:append_1( e" is changing data in " )
                    l_stringBuffer:append_1( l_specifiedTransformInfoInterface:getDataFilePath_0():toString_0() )
                    l_stringBuffer:append_1( e" to the following data:\n" )
                    l_stringBuffer:append_1( l_documentString )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"insert()" )
                ENDIF
                ::write_2( l_specifiedTransformInfoInterface, l_documentString )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD write_2(l_specifiedTransformInfoInterface, l_documentString) CLASS CustomizerUtil
   LOCAL l_transformInfoEntityInterface
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_specifiedTransformInfoInterface:getName_0() ), Self, e"write()" )
        ENDIF
        l_transformInfoEntityInterface := TransformInfoEntityBuilder_jcls():getInstance_0()
        l_specifiedTransformInfoInterface:setData_1( l_documentString )
        l_transformInfoEntityInterface:update_1( l_specifiedTransformInfoInterface:toHashMap_0() )
    RETURN NIL

    
METHOD getViewDataForComponentsInObjectConfig_1(l_transformInfoInterface) CLASS CustomizerUtil
   LOCAL l_transformInfoObjectConfigInterface, l_allViewsToBeModified, l_transformInfoEntityInterface, l_size, l_index, jvforN77622, l_nextTransformInfoInterface, l_viewNameOfViewToBeModified, l_httpTransformInfoInterface, l_specifiedTransformInfoInterface
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"getViewDataForComponentsInObjectConfig()" )
        ENDIF
        l_transformInfoObjectConfigInterface := l_transformInfoInterface:getObjectConfigInterface_0()
        l_allViewsToBeModified := l_transformInfoObjectConfigInterface:getGroupTransforms_0()
        l_transformInfoEntityInterface := TransformInfoEntityBuilder_jcls():getInstance_0()
        l_size := l_allViewsToBeModified:size_0()
        l_index := 0
        jvforN77622 := .T.
        DO WHILE IIF( jvforN77622, ( jvforN77622 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextTransformInfoInterface := l_allViewsToBeModified:get_1( l_index )
            l_viewNameOfViewToBeModified := l_nextTransformInfoInterface:getName_0()
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_specifiedTransformInfoInterface := l_transformInfoEntityInterface:get_3( l_viewNameOfViewToBeModified, l_httpTransformInfoInterface:getPropertiesHashMap_0(), l_httpTransformInfoInterface:getPageContext_0() )
            RETURN l_specifiedTransformInfoInterface:getDataDocument_0()
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Components Specified in ObjectConfig" ) ) )



