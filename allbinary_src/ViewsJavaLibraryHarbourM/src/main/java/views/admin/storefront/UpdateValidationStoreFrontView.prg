// Generated Code Do Not Modify
// package views.admin.storefront
#include "hbclass.ch"

CREATE CLASS UpdateValidationStoreFrontView INHERIT StoreFrontComponent
   VAR f_logUtil
   MESSAGE initFields_UpdateValidationStoreFrontView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UpdateValidationStoreFrontView_1 METHOD jm2(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UpdateValidationStoreFrontView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateValidationStoreFrontView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateValidationStoreFrontView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateValidationStoreFrontView_jstatics
   RETURN Self

METHOD jm1() CLASS UpdateValidationStoreFrontView
   UpdateValidationStoreFrontView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UpdateValidationStoreFrontView
   RETURN " ValidationComponentInterface " + ::StoreFrontComponent:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS UpdateValidationStoreFrontView
        ::StoreFrontComponent:jinit_StoreFrontComponent_1( l_transformInfoInterface )
        ::initFields_UpdateValidationStoreFrontView()
   RETURN Self

    
METHOD isValid_0() CLASS UpdateValidationStoreFrontView
   LOCAL l_valid, jvrv, jvx := "", jvcN71245, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF ( JR_Eq( Self:f_newStoreFrontInterface:isValid_0(), .F. ) )
                l_valid := .F.
            ENDIF
            IF ( StoreFrontFactory_jcls():getInstance_1( ::f_newStoreFrontInterface:getName_0() ) == NIL )
                l_valid := .F.
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71245
            IF ValType( jvcN71245 ) != "C"
                jvcN71245 := JR_Caught( jvcN71245 )
                IF JR_InstanceOf( jvcN71245, "Exception" )
                l_e := jvcN71245
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71245 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS UpdateValidationStoreFrontView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71686, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( JR_Eq( Self:f_newStoreFrontInterface:isValid_0(), .F. ) )
                l_stringBuffer:append_1( Self:f_newStoreFrontInterface:validationInfo_0() )
            ENDIF
            IF ( StoreFrontFactory_jcls():getInstance_1( Self:f_newStoreFrontInterface:getName_0() ) == NIL )
                l_stringBuffer:append_1( e"Store does not exist<br>" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71686
            IF ValType( jvcN71686 ) != "C"
                jvcN71686 := JR_Caught( jvcN71686 )
                IF JR_InstanceOf( jvcN71686, "Exception" )
                l_e := jvcN71686
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71686 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS UpdateValidationStoreFrontView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UpdateValidationStoreFrontView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS UpdateValidationStoreFrontView
        RETURN ::StoreFrontComponent:getTransformInfoInterface_0()



