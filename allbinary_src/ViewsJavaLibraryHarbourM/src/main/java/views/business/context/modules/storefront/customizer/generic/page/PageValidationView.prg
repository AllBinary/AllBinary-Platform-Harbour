// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.generic.page
#include "hbclass.ch"

CREATE CLASS PageValidationView INHERIT PageView
   VAR f_logUtil
   METHOD initFields_PageValidationView()
   METHOD jifaces()
   METHOD jinit_PageValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS PageValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PageValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PageValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PageValidationView_jstatics
   RETURN Self

METHOD initFields_PageValidationView() CLASS PageValidationView
   PageValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PageValidationView
   RETURN " ValidationComponentInterface " + ::PageView:jifaces()

    
METHOD jinit_PageValidationView_1(l_transformInfoInterface) CLASS PageValidationView
        ::PageView:jinit_PageView_1( l_transformInfoInterface )
        ::initFields_PageValidationView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"PageViewValidation()" )
        ENDIF
   RETURN Self

    
METHOD isValid_0() CLASS PageValidationView
   LOCAL l_isValid, l_transformInfoEntityInterface, l_pageObjectConfigInterface, l_allViewsToBeModifiedVector, l_size, l_index, jvforN75769, l_transformInfoInterface, l_viewNameOfViewToBeModified, l_stringBuffer, l_httpTransformInfoInterface, l_specifiedTransformInfoInterface, l_hashMap, l_title, l_pageValidation, l_document, l_documentString, jvrv, jvx := "", jvcN75279, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_transformInfoEntityInterface := TransformInfoEntityBuilder_jcls():getInstance_0()
            l_pageObjectConfigInterface := ::getTransformInfoInterface_0():getObjectConfigInterface_0()
            l_allViewsToBeModifiedVector := l_pageObjectConfigInterface:getGroupTransforms_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Views To Be Modified: " + JR_Str( l_allViewsToBeModifiedVector:size_0() ) ), Self, e"get(transformInfoInterface)" )
            ENDIF
            l_size := l_allViewsToBeModifiedVector:size_0()
            l_index := 0
            jvforN75769 := .T.
            DO WHILE IIF( jvforN75769, ( jvforN75769 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_transformInfoInterface := l_allViewsToBeModifiedVector:get_1( l_index )
                l_viewNameOfViewToBeModified := l_transformInfoInterface:getName_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( ::getTransformInfoInterface_0():getName_0() )
                    l_stringBuffer:append_1( e" is modifying view: " )
                    l_stringBuffer:append_1( l_viewNameOfViewToBeModified )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"insert()" )
                ENDIF
                l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
                l_specifiedTransformInfoInterface := l_transformInfoEntityInterface:get_3( l_viewNameOfViewToBeModified, l_httpTransformInfoInterface:getPropertiesHashMap_0(), l_httpTransformInfoInterface:getPageContext_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( ::getTransformInfoInterface_0():getName_0() )
                    l_stringBuffer:append_1( e" is adding data to view: " )
                    l_stringBuffer:append_1( l_viewNameOfViewToBeModified )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"insert()" )
                ENDIF
                l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                l_title := l_specifiedTransformInfoInterface:getName_0():substring_1( ::getTransformInfoInterface_0():getStoreName_0():length_0() )
                IF ( l_title:compareTo_1( e"index" ) == 0 )
                    l_hashMap:put_2( TitleData_jcls():getInstance_0():f_TEXT, ( ::getTransformInfoInterface_0():getStoreName_0() + e" - Home Page" ) )
                ELSE
                    l_hashMap:put_2( TitleData_jcls():getInstance_0():f_TEXT, ( ( ::getTransformInfoInterface_0():getStoreName_0() + e" -" ) + l_title ) )
                ENDIF
                l_pageValidation := PageValidation():jinit_PageValidation_1( l_hashMap )
                IF ( JR_Eq( l_pageValidation:isValid_0(), .F. ) )
                    l_isValid := .F.
                ENDIF
                IF ( JR_Eq( l_isValid, .T. ) )
                    l_document := DomDocumentHelper_jcls():create_0()
                    l_document:appendChild_1( l_pageValidation:toXmlNode_1( l_document ) )
                    l_documentString := XmlDocumentHelper_jcls():toString_1( l_document )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( l_viewNameOfViewToBeModified )
                        l_stringBuffer:append_1( e" is changing data in " )
                        l_stringBuffer:append_1( l_specifiedTransformInfoInterface:getDataFilePath_0():toString_0() )
                        l_stringBuffer:append_1( e" to the following data:\n" )
                        l_stringBuffer:append_1( l_documentString )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                    ENDIF
                    CustomizerUtil_jcls():getInstance_0():write_2( l_specifiedTransformInfoInterface, l_documentString )
                ENDIF
            ENDDO
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75279
            IF ValType( jvcN75279 ) != "C"
                jvcN75279 := JR_Caught( jvcN75279 )
                IF JR_InstanceOf( jvcN75279, "Exception" )
                l_e := jvcN75279
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75279 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS PageValidationView
   LOCAL l_stringBuffer, l_transformInfoEntityInterface, l_objectConfig, l_httpTransformInfoInterface, l_allViewsToBeModifiedVector, l_size, l_index, jvforN78128, l_transformInfoInterface, l_viewNameOfViewToBeModified, l_specifiedTransformInfoInterface, l_hashMap, l_title, l_pageValidation, jvrv, jvx := "", jvcN77853, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_transformInfoEntityInterface := TransformInfoEntityBuilder_jcls():getInstance_0()
            l_objectConfig := ::getTransformInfoInterface_0():getObjectConfigInterface_0()
            l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
            l_allViewsToBeModifiedVector := l_objectConfig:getGroupTransforms_0()
            l_size := l_allViewsToBeModifiedVector:size_0()
            l_index := 0
            jvforN78128 := .T.
            DO WHILE IIF( jvforN78128, ( jvforN78128 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_transformInfoInterface := l_allViewsToBeModifiedVector:get_1( l_index )
                l_viewNameOfViewToBeModified := l_transformInfoInterface:getName_0()
                l_specifiedTransformInfoInterface := l_transformInfoEntityInterface:get_3( l_viewNameOfViewToBeModified, l_httpTransformInfoInterface:getPropertiesHashMap_0(), l_httpTransformInfoInterface:getPageContext_0() )
                l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                l_title := l_specifiedTransformInfoInterface:getName_0():substring_1( ::getTransformInfoInterface_0():getStoreName_0():length_0() )
                IF ( l_title:compareTo_1( e"index" ) == 0 )
                    l_hashMap:put_2( TitleData_jcls():getInstance_0():f_TEXT, ( ::getTransformInfoInterface_0():getStoreName_0() + e" - Home Page" ) )
                ELSE
                    l_hashMap:put_2( TitleData_jcls():getInstance_0():f_TEXT, ( ( ::getTransformInfoInterface_0():getStoreName_0() + e" -" ) + l_title ) )
                ENDIF
                l_pageValidation := PageValidation():jinit_PageValidation_1( l_hashMap )
                IF ( JR_Eq( l_pageValidation:isValid_0(), .F. ) )
                    l_stringBuffer:append_1( ( e"TransformInfo Name for PageValidation:" + l_specifiedTransformInfoInterface:getName_0() ) )
                    l_stringBuffer:append_1( ( e"PageValidation:" + JR_Str( l_hashMap ) ) )
                    l_stringBuffer:append_1( ( e"PageValidation Info:" + JR_Str( l_pageValidation:validationInfo_0() ) ) )
                ENDIF
            ENDDO
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77853
            IF ValType( jvcN77853 ) != "C"
                jvcN77853 := JR_Caught( jvcN77853 )
                IF JR_InstanceOf( jvcN77853, "Exception" )
                l_e := jvcN77853
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"An auto generated page name was invalid."
                ELSE
                    Break( jvcN77853 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS PageValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS PageValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS PageValidationView
        RETURN ::PageView:getTransformInfoInterface_0()



