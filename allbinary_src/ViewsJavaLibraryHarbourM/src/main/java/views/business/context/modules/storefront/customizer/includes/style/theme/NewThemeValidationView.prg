// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.theme
#include "hbclass.ch"

CREATE CLASS NewThemeValidationView INHERIT CssCustomizerView
   VAR f_logUtil
   METHOD initFields_NewThemeValidationView()
   METHOD jifaces()
   METHOD jinit_NewThemeValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewThemeValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewThemeValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewThemeValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewThemeValidationView_jstatics
   RETURN Self

METHOD initFields_NewThemeValidationView() CLASS NewThemeValidationView
   NewThemeValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewThemeValidationView
   RETURN " ValidationComponentInterface " + ::CssCustomizerView:jifaces()

    
METHOD jinit_NewThemeValidationView_1(l_transformInfoInterface) CLASS NewThemeValidationView
        ::CssCustomizerView:jinit_CssCustomizerView_1( l_transformInfoInterface )
        ::initFields_NewThemeValidationView()
        Self:f_styleValidationInterface := CssStyleValidation():jinit_CssStyleValidation_0()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS NewThemeValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS NewThemeValidationView
   LOCAL jvrv, jvx := "", jvcN70670, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_styleValidationInterface )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70670
            IF ValType( jvcN70670 ) != "C"
                jvcN70670 := JR_Caught( jvcN70670 )
                IF JR_InstanceOf( jvcN70670, "Exception" )
                l_e := jvcN70670
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70670 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewThemeValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70978, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_styleValidationInterface:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70978
            IF ValType( jvcN70978 ) != "C"
                jvcN70978 := JR_Caught( jvcN70978 )
                IF JR_InstanceOf( jvcN70978, "Exception" )
                l_e := jvcN70978
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70978 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewThemeValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewThemeValidationView
        RETURN NIL

    
METHOD view_0() CLASS NewThemeValidationView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS NewThemeValidationView
        RETURN ::CssCustomizerView:getTransformInfoInterface_0()



