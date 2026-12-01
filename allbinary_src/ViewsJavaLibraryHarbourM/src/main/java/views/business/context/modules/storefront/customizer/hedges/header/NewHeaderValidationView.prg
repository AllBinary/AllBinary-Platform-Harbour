// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.hedges.header
#include "hbclass.ch"

CREATE CLASS NewHeaderValidationView INHERIT TopBarView
   VAR f_logUtil
   METHOD initFields_NewHeaderValidationView()
   METHOD jifaces()
   METHOD jinit_NewHeaderValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewHeaderValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewHeaderValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewHeaderValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewHeaderValidationView_jstatics
   RETURN Self

METHOD initFields_NewHeaderValidationView() CLASS NewHeaderValidationView
   NewHeaderValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewHeaderValidationView
   RETURN " ValidationComponentInterface " + ::TopBarView:jifaces()

    
METHOD jinit_NewHeaderValidationView_1(l_transformInfoInterface) CLASS NewHeaderValidationView
        ::TopBarView:jinit_TopBarView_1( l_transformInfoInterface )
        ::initFields_NewHeaderValidationView()
        Self:f_heading := HeadingValidation():jinit_HeadingValidation_0()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS NewHeaderValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS NewHeaderValidationView
   LOCAL jvrv, jvx := "", jvcN70755, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70755
            IF ValType( jvcN70755 ) != "C"
                jvcN70755 := JR_Caught( jvcN70755 )
                IF JR_InstanceOf( jvcN70755, "Exception" )
                l_e := jvcN70755
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70755 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewHeaderValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71055, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_heading:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71055
            IF ValType( jvcN71055 ) != "C"
                jvcN71055 := JR_Caught( jvcN71055 )
                IF JR_InstanceOf( jvcN71055, "Exception" )
                l_e := jvcN71055
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN71055 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewHeaderValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewHeaderValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS NewHeaderValidationView
        RETURN ::TopBarView:getTransformInfoInterface_0()



