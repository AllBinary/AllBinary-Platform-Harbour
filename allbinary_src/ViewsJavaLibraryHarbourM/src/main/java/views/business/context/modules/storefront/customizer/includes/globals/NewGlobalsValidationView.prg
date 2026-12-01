// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.globals
#include "hbclass.ch"

CREATE CLASS NewGlobalsValidationView INHERIT GlobalsView
   VAR f_logUtil
   METHOD initFields_NewGlobalsValidationView()
   METHOD jifaces()
   METHOD jinit_NewGlobalsValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewGlobalsValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewGlobalsValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewGlobalsValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewGlobalsValidationView_jstatics
   RETURN Self

METHOD initFields_NewGlobalsValidationView() CLASS NewGlobalsValidationView
   NewGlobalsValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewGlobalsValidationView
   RETURN " ValidationComponentInterface " + ::GlobalsView:jifaces()

    
METHOD jinit_NewGlobalsValidationView_1(l_transformInfoInterface) CLASS NewGlobalsValidationView
        ::GlobalsView:jinit_GlobalsView_1( l_transformInfoInterface )
        ::initFields_NewGlobalsValidationView()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS NewGlobalsValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS NewGlobalsValidationView
   LOCAL jvrv, jvx := "", jvcN70511, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            // {
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self )
            // }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70511
            IF ValType( jvcN70511 ) != "C"
                jvcN70511 := JR_Caught( jvcN70511 )
                IF JR_InstanceOf( jvcN70511, "Exception" )
                l_e := jvcN70511
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70511 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewGlobalsValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70822, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70822
            IF ValType( jvcN70822 ) != "C"
                jvcN70822 := JR_Caught( jvcN70822 )
                IF JR_InstanceOf( jvcN70822, "Exception" )
                l_e := jvcN70822
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70822 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewGlobalsValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewGlobalsValidationView
        RETURN NIL

    
METHOD view_0() CLASS NewGlobalsValidationView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS NewGlobalsValidationView
        RETURN ::GlobalsView:getTransformInfoInterface_0()



