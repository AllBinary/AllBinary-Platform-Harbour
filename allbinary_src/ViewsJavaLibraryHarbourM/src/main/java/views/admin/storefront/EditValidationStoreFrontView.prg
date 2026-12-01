// Generated Code Do Not Modify
// package views.admin.storefront
#include "hbclass.ch"

CREATE CLASS EditValidationStoreFrontView INHERIT StoreFrontComponent
   VAR f_logUtil
   MESSAGE initFields_EditValidationStoreFrontView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_EditValidationStoreFrontView_1 METHOD jm2(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditValidationStoreFrontView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditValidationStoreFrontView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditValidationStoreFrontView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditValidationStoreFrontView_jstatics
   RETURN Self

METHOD jm1() CLASS EditValidationStoreFrontView
   EditValidationStoreFrontView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditValidationStoreFrontView
   RETURN " ValidationComponentInterface " + ::StoreFrontComponent:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS EditValidationStoreFrontView
        ::StoreFrontComponent:jinit_StoreFrontComponent_1( l_transformInfoInterface )
        ::initFields_EditValidationStoreFrontView()
   RETURN Self

    
METHOD isValid_0() CLASS EditValidationStoreFrontView
   LOCAL l_valid, jvrv, jvx := "", jvcN71245, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF ( JR_Eq( Self:f_newStoreFrontInterface:isNameValid_0(), .F. ) )
                l_valid := .F.
            ENDIF
            IF ( StoreFrontFactory_jcls():getInstance_1( Self:f_newStoreFrontInterface:getName_0() ) == NIL )
                l_valid := .F.
            ENDIF
            Self:f_newStoreFrontInterface := StoreFrontFactory_jcls():getInstance_1( Self:f_newStoreFrontInterface:getName_0() )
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

    
METHOD validationInfo_0() CLASS EditValidationStoreFrontView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71747, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( JR_Eq( Self:f_newStoreFrontInterface:isNameValid_0(), .F. ) )
                l_stringBuffer:append_1( Self:f_newStoreFrontInterface:nameValidationInfo_0() )
            ENDIF
            IF ( StoreFrontFactory_jcls():getInstance_1( Self:f_newStoreFrontInterface:getName_0() ) == NIL )
                l_stringBuffer:append_1( ( JR_Str( Self:f_newStoreFrontInterface ) + e" does not exist.<br>" ) )
            ENDIF
            jvrv := e"Unkown Error"
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71747
            IF ValType( jvcN71747 ) != "C"
                jvcN71747 := JR_Caught( jvcN71747 )
                IF JR_InstanceOf( jvcN71747, "Exception" )
                l_e := jvcN71747
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71747 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditValidationStoreFrontView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditValidationStoreFrontView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditValidationStoreFrontView
        RETURN ::StoreFrontComponent:getTransformInfoInterface_0()



