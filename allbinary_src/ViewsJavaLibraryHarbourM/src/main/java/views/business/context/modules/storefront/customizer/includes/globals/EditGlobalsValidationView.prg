// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.globals
#include "hbclass.ch"

CREATE CLASS EditGlobalsValidationView INHERIT GlobalsView
   VAR f_logUtil
   METHOD initFields_EditGlobalsValidationView()
   METHOD jifaces()
   METHOD jinit_EditGlobalsValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditGlobalsValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditGlobalsValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditGlobalsValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditGlobalsValidationView_jstatics
   RETURN Self

METHOD initFields_EditGlobalsValidationView() CLASS EditGlobalsValidationView
   EditGlobalsValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditGlobalsValidationView
   RETURN " ValidationComponentInterface " + ::GlobalsView:jifaces()

    
METHOD jinit_EditGlobalsValidationView_1(l_transformInfoInterface) CLASS EditGlobalsValidationView
        ::GlobalsView:jinit_GlobalsView_1( l_transformInfoInterface )
        ::initFields_EditGlobalsValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditGlobalsValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN70258, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70258
            IF ValType( jvcN70258 ) != "C"
                jvcN70258 := JR_Caught( jvcN70258 )
                IF JR_InstanceOf( jvcN70258, "Exception" )
                l_e := jvcN70258
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70258 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditGlobalsValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70532, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70532
            IF ValType( jvcN70532 ) != "C"
                jvcN70532 := JR_Caught( jvcN70532 )
                IF JR_InstanceOf( jvcN70532, "Exception" )
                l_e := jvcN70532
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70532 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditGlobalsValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditGlobalsValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditGlobalsValidationView
        RETURN ::GlobalsView:getTransformInfoInterface_0()



