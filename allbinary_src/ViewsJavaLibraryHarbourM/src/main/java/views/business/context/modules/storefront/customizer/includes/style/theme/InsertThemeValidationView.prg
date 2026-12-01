// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.theme
#include "hbclass.ch"

CREATE CLASS InsertThemeValidationView INHERIT ThemeCustomizerView
   VAR f_logUtil
   VAR f_requestHashMap
   METHOD initFields_InsertThemeValidationView()
   METHOD jifaces()
   METHOD jinit_InsertThemeValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertThemeValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertThemeValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertThemeValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertThemeValidationView_jstatics
   RETURN Self

METHOD initFields_InsertThemeValidationView() CLASS InsertThemeValidationView
   InsertThemeValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InsertThemeValidationView
   RETURN " ValidationComponentInterface " + ::ThemeCustomizerView:jifaces()

    
METHOD jinit_InsertThemeValidationView_1(l_transformInfoInterface) CLASS InsertThemeValidationView
        ::ThemeCustomizerView:jinit_ThemeCustomizerView_1( l_transformInfoInterface )
        ::initFields_InsertThemeValidationView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, e"started" )
        ENDIF
        Self:f_requestHashMap := NameSpaceRequestParams():jinit_NameSpaceRequestParams_1( ::getPageContext_0() ):toHashMap_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, e"begin loading theme" )
        ENDIF
   RETURN Self

    
METHOD toXmlDoc_0() CLASS InsertThemeValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS InsertThemeValidationView
   LOCAL l_isValid, l_themeValidation, jvrv, jvx := "", jvcN71380, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Started Validation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_themeValidation := ThemeValidation():jinit_ThemeValidation_2( ::getTransformInfoInterface_0(), Self:f_requestHashMap )
            IF ( JR_Eq( l_themeValidation:isValid_0(), .F. ) )
                l_isValid := .F.
            ENDIF
            Self:f_validationInterface := l_themeValidation:getCssStyleValidation_0()
            l_isValid := Self:f_validationInterface:isValid_0()
            IF ( JR_Eq( l_isValid, .T. ) )
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_validationInterface )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71380
            IF ValType( jvcN71380 ) != "C"
                jvcN71380 := JR_Caught( jvcN71380 )
                IF JR_InstanceOf( jvcN71380, "Exception" )
                l_e := jvcN71380
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71380 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertThemeValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72090, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72090
            IF ValType( jvcN72090 ) != "C"
                jvcN72090 := JR_Caught( jvcN72090 )
                IF JR_InstanceOf( jvcN72090, "Exception" )
                l_e := jvcN72090
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN72090 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertThemeValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertThemeValidationView
        RETURN NIL

    
METHOD view_0() CLASS InsertThemeValidationView
   LOCAL jvrv, jvx := "", jvcN72437, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreCustomizerComponentUtil_jcls():getInstance_0():generate_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72437
            IF ValType( jvcN72437 ) != "C"
                jvcN72437 := JR_Caught( jvcN72437 )
                IF JR_InstanceOf( jvcN72437, "Exception" )
                l_e := jvcN72437
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72437 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS InsertThemeValidationView
        RETURN ::ThemeCustomizerView:getTransformInfoInterface_0()



