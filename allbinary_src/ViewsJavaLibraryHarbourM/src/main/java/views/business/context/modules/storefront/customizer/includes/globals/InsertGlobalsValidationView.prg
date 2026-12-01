// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.globals
#include "hbclass.ch"

CREATE CLASS InsertGlobalsValidationView INHERIT GlobalsView
   VAR f_logUtil
   MESSAGE initFields_InsertGlobalsValidationView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_InsertGlobalsValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertGlobalsValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertGlobalsValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertGlobalsValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertGlobalsValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS InsertGlobalsValidationView
   InsertGlobalsValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InsertGlobalsValidationView
   RETURN " ValidationComponentInterface " + ::GlobalsView:jifaces()

    
METHOD jinit_InsertGlobalsValidationView_1(l_transformInfoInterface) CLASS InsertGlobalsValidationView
        ::GlobalsView:jinit_GlobalsView_1( l_transformInfoInterface )
        ::initFields_InsertGlobalsValidationView()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS InsertGlobalsValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS InsertGlobalsValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN70457, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self )
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70457
            IF ValType( jvcN70457 ) != "C"
                jvcN70457 := JR_Caught( jvcN70457 )
                IF JR_InstanceOf( jvcN70457, "Exception" )
                l_e := jvcN70457
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70457 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertGlobalsValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70788, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70788
            IF ValType( jvcN70788 ) != "C"
                jvcN70788 := JR_Caught( jvcN70788 )
                IF JR_InstanceOf( jvcN70788, "Exception" )
                l_e := jvcN70788
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70788 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertGlobalsValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertGlobalsValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS InsertGlobalsValidationView
        RETURN ::GlobalsView:getTransformInfoInterface_0()



