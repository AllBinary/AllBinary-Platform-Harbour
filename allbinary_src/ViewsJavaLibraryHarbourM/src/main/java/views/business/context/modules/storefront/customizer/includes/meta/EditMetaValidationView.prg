// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.meta
#include "hbclass.ch"

CREATE CLASS EditMetaValidationView INHERIT MetaView
   VAR f_logUtil
   METHOD initFields_EditMetaValidationView()
   METHOD jifaces()
   METHOD jinit_EditMetaValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditMetaValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditMetaValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditMetaValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditMetaValidationView_jstatics
   RETURN Self

METHOD initFields_EditMetaValidationView() CLASS EditMetaValidationView
   EditMetaValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditMetaValidationView
   RETURN " ValidationComponentInterface " + ::MetaView:jifaces()

    
METHOD jinit_EditMetaValidationView_1(l_transformInfoInterface) CLASS EditMetaValidationView
        ::MetaView:jinit_MetaView_1( l_transformInfoInterface )
        ::initFields_EditMetaValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditMetaValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN70263, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70263
            IF ValType( jvcN70263 ) != "C"
                jvcN70263 := JR_Caught( jvcN70263 )
                IF JR_InstanceOf( jvcN70263, "Exception" )
                l_e := jvcN70263
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70263 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditMetaValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70537, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70537
            IF ValType( jvcN70537 ) != "C"
                jvcN70537 := JR_Caught( jvcN70537 )
                IF JR_InstanceOf( jvcN70537, "Exception" )
                l_e := jvcN70537
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70537 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditMetaValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditMetaValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditMetaValidationView
        RETURN ::MetaView:getTransformInfoInterface_0()



