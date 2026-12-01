// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic
#include "hbclass.ch"

CREATE CLASS NewGenericBodyValidationView INHERIT GenericBodyCustomizerView
   VAR f_logUtil
   MESSAGE initFields_NewGenericBodyValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NewGenericBodyValidationView_1 METHOD jm2(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewGenericBodyValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewGenericBodyValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewGenericBodyValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewGenericBodyValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS NewGenericBodyValidationView
   NewGenericBodyValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewGenericBodyValidationView
   RETURN " ValidationComponentInterface " + ::GenericBodyCustomizerView:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS NewGenericBodyValidationView
        ::GenericBodyCustomizerView:jinit_GenericBodyCustomizerView_1( l_transformInfoInterface )
        ::initFields_NewGenericBodyValidationView()
        Self:f_body := GenericBodyValidation():jinit_GenericBodyValidation_0()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS NewGenericBodyValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS NewGenericBodyValidationView
   LOCAL jvrv, jvx := "", jvcN70607, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            // {
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_body )
            // }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70607
            IF ValType( jvcN70607 ) != "C"
                jvcN70607 := JR_Caught( jvcN70607 )
                IF JR_InstanceOf( jvcN70607, "Exception" )
                l_e := jvcN70607
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70607 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewGenericBodyValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70926, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_body:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70926
            IF ValType( jvcN70926 ) != "C"
                jvcN70926 := JR_Caught( jvcN70926 )
                IF JR_InstanceOf( jvcN70926, "Exception" )
                l_e := jvcN70926
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70926 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewGenericBodyValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewGenericBodyValidationView
        RETURN NIL

    
METHOD view_0() CLASS NewGenericBodyValidationView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS NewGenericBodyValidationView
        RETURN ::GenericBodyCustomizerView:getTransformInfoInterface_0()



