// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic
#include "hbclass.ch"

CREATE CLASS EditGenericBodyValidationView INHERIT GenericBodyCustomizerView
   VAR f_logUtil
   MESSAGE initFields_EditGenericBodyValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_EditGenericBodyValidationView_1 METHOD jm2(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditGenericBodyValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditGenericBodyValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditGenericBodyValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditGenericBodyValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS EditGenericBodyValidationView
   EditGenericBodyValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditGenericBodyValidationView
   RETURN " ValidationComponentInterface " + ::GenericBodyCustomizerView:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS EditGenericBodyValidationView
        ::GenericBodyCustomizerView:jinit_GenericBodyCustomizerView_1( l_transformInfoInterface )
        ::initFields_EditGenericBodyValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditGenericBodyValidationView
   LOCAL l_document, l_isValid, jvrv, jvx := "", jvcN70431, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := CustomizerUtil_jcls():getInstance_0():getViewDataForComponentsInObjectConfig_1( ::getTransformInfoInterface_0() )
            Self:f_body := GenericBodyValidation():jinit_GenericBodyValidation_1( l_document )
            l_isValid := Self:f_body:isValid_0()
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70431
            IF ValType( jvcN70431 ) != "C"
                jvcN70431 := JR_Caught( jvcN70431 )
                IF JR_InstanceOf( jvcN70431, "Exception" )
                l_e := jvcN70431
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70431 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditGenericBodyValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70812, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_body:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70812
            IF ValType( jvcN70812 ) != "C"
                jvcN70812 := JR_Caught( jvcN70812 )
                IF JR_InstanceOf( jvcN70812, "Exception" )
                l_e := jvcN70812
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70812 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditGenericBodyValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditGenericBodyValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditGenericBodyValidationView
        RETURN ::GenericBodyCustomizerView:getTransformInfoInterface_0()



