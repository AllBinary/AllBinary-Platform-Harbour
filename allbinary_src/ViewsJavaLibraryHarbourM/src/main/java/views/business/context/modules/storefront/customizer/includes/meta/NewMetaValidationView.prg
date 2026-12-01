// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.meta
#include "hbclass.ch"

CREATE CLASS NewMetaValidationView INHERIT MetaView
   VAR f_logUtil
   METHOD initFields_NewMetaValidationView()
   METHOD jifaces()
   METHOD jinit_NewMetaValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewMetaValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewMetaValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewMetaValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewMetaValidationView_jstatics
   RETURN Self

METHOD initFields_NewMetaValidationView() CLASS NewMetaValidationView
   NewMetaValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewMetaValidationView
   RETURN " ValidationComponentInterface " + ::MetaView:jifaces()

    
METHOD jinit_NewMetaValidationView_1(l_transformInfoInterface) CLASS NewMetaValidationView
        ::MetaView:jinit_MetaView_1( l_transformInfoInterface )
        ::initFields_NewMetaValidationView()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS NewMetaValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS NewMetaValidationView
   LOCAL jvrv, jvx := "", jvcN70516, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            // {
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self )
            // }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70516
            IF ValType( jvcN70516 ) != "C"
                jvcN70516 := JR_Caught( jvcN70516 )
                IF JR_InstanceOf( jvcN70516, "Exception" )
                l_e := jvcN70516
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70516 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewMetaValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70827, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70827
            IF ValType( jvcN70827 ) != "C"
                jvcN70827 := JR_Caught( jvcN70827 )
                IF JR_InstanceOf( jvcN70827, "Exception" )
                l_e := jvcN70827
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70827 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewMetaValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewMetaValidationView
        RETURN NIL

    
METHOD view_0() CLASS NewMetaValidationView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS NewMetaValidationView
        RETURN ::MetaView:getTransformInfoInterface_0()



