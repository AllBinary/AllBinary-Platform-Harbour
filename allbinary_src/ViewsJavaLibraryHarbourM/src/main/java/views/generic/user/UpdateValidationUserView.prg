// Generated Code Do Not Modify
// package views.generic.user
#include "hbclass.ch"

CREATE CLASS UpdateValidationUserView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_user
   METHOD initFields_UpdateValidationUserView()
   METHOD jifaces()
   METHOD jinit_UpdateValidationUserView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UpdateValidationUserView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateValidationUserView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateValidationUserView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateValidationUserView_jstatics
   RETURN Self

METHOD initFields_UpdateValidationUserView() CLASS UpdateValidationUserView
   UpdateValidationUserView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UpdateValidationUserView
   RETURN " ValidationComponentInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_UpdateValidationUserView_1(l_transformInfoInterface) CLASS UpdateValidationUserView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_UpdateValidationUserView()
        Self:f_user := NewUserFactory_jcls():getInstance_1( l_transformInfoInterface )
   RETURN Self

    
METHOD isValid_0() CLASS UpdateValidationUserView
   LOCAL jvrv, jvx := "", jvcN71565, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( UserEntityFactory_jcls():getInstance_0():getUser_1( Self:f_user:getUserName_0() ) == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User does not exist", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( JR_Eq( Self:f_user:isValid_0(), .F. ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71565
            IF ValType( jvcN71565 ) != "C"
                jvcN71565 := JR_Caught( jvcN71565 )
                IF JR_InstanceOf( jvcN71565, "Exception" )
                l_e := jvcN71565
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71565 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS UpdateValidationUserView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72070, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( UserEntityFactory_jcls():getInstance_0():getUser_1( Self:f_user:getUserName_0() ) == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User does not exist", Self, e"validationInfo()" )
                ENDIF
                l_stringBuffer:append_1( e"Unable to update user that does not exist.<br />" )
            ENDIF
            IF ( JR_Eq( Self:f_user:isValid_0(), .F. ) )
                l_stringBuffer:append_1( Self:f_user:validationInfo_0() )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72070
            IF ValType( jvcN72070 ) != "C"
                jvcN72070 := JR_Caught( jvcN72070 )
                IF JR_InstanceOf( jvcN72070, "Exception" )
                l_e := jvcN72070
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN72070 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS UpdateValidationUserView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UpdateValidationUserView
        RETURN NIL

    
METHOD view_0() CLASS UpdateValidationUserView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS UpdateValidationUserView
        RETURN ::HttpStoreComponentView:getTransformInfoInterface_0()



