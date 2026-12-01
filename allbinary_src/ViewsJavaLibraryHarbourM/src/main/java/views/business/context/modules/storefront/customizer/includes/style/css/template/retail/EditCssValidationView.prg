// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
#include "hbclass.ch"

CREATE CLASS EditCssValidationView INHERIT CssCustomizerView
   VAR f_logUtil
   METHOD initFields_EditCssValidationView()
   METHOD jifaces()
   METHOD jinit_EditCssValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditCssValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditCssValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditCssValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditCssValidationView_jstatics
   RETURN Self

METHOD initFields_EditCssValidationView() CLASS EditCssValidationView
   EditCssValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditCssValidationView
   RETURN " ValidationComponentInterface " + ::CssCustomizerView:jifaces()

    
METHOD jinit_EditCssValidationView_1(l_transformInfoInterface) CLASS EditCssValidationView
        ::CssCustomizerView:jinit_CssCustomizerView_1( l_transformInfoInterface )
        ::initFields_EditCssValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditCssValidationView
   LOCAL l_document, l_isValid, jvrv, jvx := "", jvcN70551, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := CustomizerUtil_jcls():getInstance_0():getViewDataForComponentsInObjectConfig_1( ::getTransformInfoInterface_0() )
            Self:f_styleValidationInterface := EditCssStyleValidation():jinit_EditCssStyleValidation_1( l_document )
            l_isValid := Self:f_styleValidationInterface:isValid_0()
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70551
            IF ValType( jvcN70551 ) != "C"
                jvcN70551 := JR_Caught( jvcN70551 )
                IF JR_InstanceOf( jvcN70551, "Exception" )
                l_e := jvcN70551
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70551 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditCssValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70932, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_styleValidationInterface:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70932
            IF ValType( jvcN70932 ) != "C"
                jvcN70932 := JR_Caught( jvcN70932 )
                IF JR_InstanceOf( jvcN70932, "Exception" )
                l_e := jvcN70932
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70932 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditCssValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditCssValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditCssValidationView
        RETURN ::CssCustomizerView:getTransformInfoInterface_0()



