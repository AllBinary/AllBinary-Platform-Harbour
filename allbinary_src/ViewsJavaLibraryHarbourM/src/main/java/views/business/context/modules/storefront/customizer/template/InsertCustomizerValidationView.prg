// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.template
#include "hbclass.ch"

CREATE CLASS InsertCustomizerValidationView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_viewName
   MESSAGE initFields_InsertCustomizerValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InsertCustomizerValidationView_1 METHOD jm2(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertCustomizerValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertCustomizerValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertCustomizerValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertCustomizerValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS InsertCustomizerValidationView
   InsertCustomizerValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InsertCustomizerValidationView
   RETURN " ValidationComponentInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS InsertCustomizerValidationView
   LOCAL l_requestHashMap
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_InsertCustomizerValidationView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        l_requestHashMap := RequestParams():jinit_RequestParams_1( ::getPageContext_0() ):toHashMap_0()
        Self:f_viewName := l_requestHashMap:get_1( TransformInfoData_jcls():getInstance_0():f_NAME )
   RETURN Self

    
METHOD isValid_0() CLASS InsertCustomizerValidationView
   LOCAL l_isValid, l_objectConfig, l_componentVector, l_size, l_stringBuffer, l_index, jvforN73672, l_transformInfo, l_transformInfoName, l_componentInterface, l_templateViewObjectConfig, l_storeName, l_endIndex, l_storePrepend, l_viewNamePostfix, l_newViewNameStringBuffer, l_commonSeps, l_transformInfosData, l_newViewName, l_updatedTransformInfoHashMap, jvrv, jvx := "", jvcN73019, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Started Validation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_isValid := .T.
            IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_viewName )
                l_isValid := .F.
            ELSE
                l_objectConfig := NoTemplateTransformInfoObjectConfig():jinit_NoTemplateTransformInfoObjectConfig_2( ::getTransformInfoInterface_0(), ::getTransformInfoInterface_0():getObjectConfigInterface_0():toXmlDoc_0() )
                l_componentVector := l_objectConfig:getGroupTransforms_0()
                l_size := l_componentVector:size_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"Pointing " )
                    l_stringBuffer:appendint_1( l_componentVector:size_0() )
                    l_stringBuffer:append_1( e" Components" )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                l_index := 0
                jvforN73672 := .T.
                DO WHILE IIF( jvforN73672, ( jvforN73672 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_transformInfo := l_componentVector:get_1( l_index )
                    l_transformInfoName := l_transformInfo:getName_0()
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        Self:f_logUtil:putF_3( ( e"Setting Template Component with ViewName: " + l_transformInfoName ), Self, Self:f_commonStrings:f_IS_VALID )
                    ENDIF
                    l_componentInterface := TransformFactory_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_transformInfoName, ::getTransformInfoInterface_0() )
                    l_templateViewObjectConfig := InsertTemplateCustomizerTransfor_ec00365434():jinit_InsertTemplateCustomizerTr_ac4cd9fb62( l_componentInterface:getTransformInfoInterface_0(), l_componentInterface:getTransformInfoInterface_0():getObjectConfigInterface_0():toXmlDoc_0() )
                    l_storeName := ::getTransformInfoInterface_0():getStoreName_0()
                    l_endIndex := JR_I32( Self:f_viewName:indexOf_1( l_storeName ) + l_storeName:length_0() )
                    l_storePrepend := Self:f_viewName:substring_2( 0, l_endIndex )
                    l_viewNamePostfix := Self:f_viewName:substring_2( l_endIndex, Self:f_viewName:length_0() )
                    l_newViewNameStringBuffer := StringMaker():jinit_StringMaker_0()
                    l_newViewNameStringBuffer:append_1( l_storePrepend )
                    l_commonSeps := CommonSeps_jcls():getInstance_0()
                    l_transformInfosData := TransformInfosData_jcls():getInstance_0()
                    IF ( l_transformInfoName:indexOf_1( l_transformInfosData:f_SMALL_PREVIEW ) >= 0 )
                        l_newViewNameStringBuffer:append_1( l_commonSeps:f_SPACE )
                        l_newViewNameStringBuffer:append_1( l_transformInfosData:f_SMALL_PREVIEW )
                    ELSEIF ( l_transformInfoName:indexOf_1( l_transformInfosData:f_PREVIEW ) >= 0 )
                        l_newViewNameStringBuffer:append_1( l_commonSeps:f_SPACE )
                        l_newViewNameStringBuffer:append_1( l_transformInfosData:f_PREVIEW )
                    ENDIF
                    l_newViewNameStringBuffer:append_1( l_commonSeps:f_SPACE )
                    l_newViewNameStringBuffer:append_1( l_viewNamePostfix )
                    IF ( l_transformInfoName:indexOf_1( GeneratorTransformInfoData_jcls():f_NAME ) >= 0 )
                        l_newViewNameStringBuffer:append_1( l_commonSeps:f_SPACE )
                        l_newViewNameStringBuffer:append_1( GeneratorTransformInfoData_jcls():f_NAME )
                    ENDIF
                    l_newViewName := l_newViewNameStringBuffer:toString_0()
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( e"Template Component: " )
                        l_stringBuffer:append_1( l_transformInfoName )
                        l_stringBuffer:append_1( e"\n Now Pointing To View Name: " )
                        l_stringBuffer:append_1( l_newViewName )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                    ENDIF
                    l_templateViewObjectConfig:set_1( l_newViewName )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( e"Template Component: " )
                        l_stringBuffer:append_1( l_transformInfoName )
                        l_stringBuffer:append_1( e"\n with ObjectConfig: " )
                        l_stringBuffer:append_1( l_templateViewObjectConfig:toString_0() )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                    ENDIF
                    l_componentInterface:getTransformInfoInterface_0():setObjectConfigInterface_1( l_templateViewObjectConfig )
                    l_updatedTransformInfoHashMap := l_componentInterface:getTransformInfoInterface_0():toHashMap_0()
                    TransformInfoEntityBuilder_jcls():getInstance_0():update_1( l_updatedTransformInfoHashMap )
                ENDDO
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73019
            IF ValType( jvcN73019 ) != "C"
                jvcN73019 := JR_Caught( jvcN73019 )
                IF JR_InstanceOf( jvcN73019, "Exception" )
                l_e := jvcN73019
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73019 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertCustomizerValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN76084, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Error: Template Name Is Empty." )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76084
            IF ValType( jvcN76084 ) != "C"
                jvcN76084 := JR_Caught( jvcN76084 )
                IF JR_InstanceOf( jvcN76084, "Exception" )
                l_e := jvcN76084
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN76084 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertCustomizerValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertCustomizerValidationView
        RETURN NIL

    
METHOD view_0() CLASS InsertCustomizerValidationView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS InsertCustomizerValidationView
        RETURN ::HttpStoreComponentView:getTransformInfoInterface_0()



