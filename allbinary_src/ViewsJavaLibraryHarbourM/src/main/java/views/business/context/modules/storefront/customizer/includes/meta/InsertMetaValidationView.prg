// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.meta
#include "hbclass.ch"

CREATE CLASS InsertMetaValidationView INHERIT MetaView
   VAR f_logUtil
   METHOD initFields_InsertMetaValidationView()
   METHOD jifaces()
   METHOD jinit_InsertMetaValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertMetaValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertMetaValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertMetaValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertMetaValidationView_jstatics
   RETURN Self

METHOD initFields_InsertMetaValidationView() CLASS InsertMetaValidationView
   InsertMetaValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InsertMetaValidationView
   RETURN " ValidationComponentInterface " + ::MetaView:jifaces()

    
METHOD jinit_InsertMetaValidationView_1(l_transformInfoInterface) CLASS InsertMetaValidationView
        ::MetaView:jinit_MetaView_1( l_transformInfoInterface )
        ::initFields_InsertMetaValidationView()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS InsertMetaValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS InsertMetaValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN70462, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self )
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70462
            IF ValType( jvcN70462 ) != "C"
                jvcN70462 := JR_Caught( jvcN70462 )
                IF JR_InstanceOf( jvcN70462, "Exception" )
                l_e := jvcN70462
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70462 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertMetaValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70793, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70793
            IF ValType( jvcN70793 ) != "C"
                jvcN70793 := JR_Caught( jvcN70793 )
                IF JR_InstanceOf( jvcN70793, "Exception" )
                l_e := jvcN70793
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70793 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertMetaValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertMetaValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS InsertMetaValidationView
        RETURN ::MetaView:getTransformInfoInterface_0()



