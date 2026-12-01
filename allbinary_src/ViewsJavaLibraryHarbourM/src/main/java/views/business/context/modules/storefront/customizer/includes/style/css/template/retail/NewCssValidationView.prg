// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
#include "hbclass.ch"

CREATE CLASS NewCssValidationView INHERIT CssCustomizerView
   VAR f_logUtil
   METHOD initFields_NewCssValidationView()
   METHOD jifaces()
   METHOD jinit_NewCssValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewCssValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewCssValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewCssValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewCssValidationView_jstatics
   RETURN Self

METHOD initFields_NewCssValidationView() CLASS NewCssValidationView
   NewCssValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewCssValidationView
   RETURN " ValidationComponentInterface " + ::CssCustomizerView:jifaces()

    
METHOD jinit_NewCssValidationView_1(l_transformInfoInterface) CLASS NewCssValidationView
        ::CssCustomizerView:jinit_CssCustomizerView_1( l_transformInfoInterface )
        ::initFields_NewCssValidationView()
        Self:f_styleValidationInterface := CssStyleValidation():jinit_CssStyleValidation_0()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS NewCssValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS NewCssValidationView
   LOCAL jvrv, jvx := "", jvcN70680, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            // {
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_styleValidationInterface )
            // }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70680
            IF ValType( jvcN70680 ) != "C"
                jvcN70680 := JR_Caught( jvcN70680 )
                IF JR_InstanceOf( jvcN70680, "Exception" )
                l_e := jvcN70680
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70680 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewCssValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70999, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_styleValidationInterface:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70999
            IF ValType( jvcN70999 ) != "C"
                jvcN70999 := JR_Caught( jvcN70999 )
                IF JR_InstanceOf( jvcN70999, "Exception" )
                l_e := jvcN70999
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70999 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewCssValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewCssValidationView
        RETURN NIL

    
METHOD view_0() CLASS NewCssValidationView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS NewCssValidationView
        RETURN ::CssCustomizerView:getTransformInfoInterface_0()



