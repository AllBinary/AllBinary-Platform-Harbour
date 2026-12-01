// Generated Code Do Not Modify
// package views.generic.user
#include "hbclass.ch"

CREATE CLASS EditValidationView INHERIT UserView
   VAR f_logUtil
   METHOD initFields_EditValidationView()
   METHOD jifaces()
   METHOD jinit_EditValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditValidationView_jstatics
   RETURN Self

METHOD initFields_EditValidationView() CLASS EditValidationView
   EditValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditValidationView
   RETURN " ValidationComponentInterface " + ::UserView:jifaces()

    
METHOD jinit_EditValidationView_1(l_transformInfoInterface) CLASS EditValidationView
        ::UserView:jinit_UserView_1( l_transformInfoInterface )
        ::initFields_EditValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditValidationView
   LOCAL jvrv, jvx := "", jvcN72140, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( UserName_jcls():getInstance_0():isValid_1( ::getWeblisketSession_0():getUserName_0() ), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Failed to validate username", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Self:f_user := UserEntityFactory_jcls():getInstance_0():getUser_1( ::getWeblisketSession_0():getUserName_0() )
            IF ( Self:f_user == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User does not exist", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( JR_Eq( Self:f_user:isValid_0(), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User exists but is invalid - Probably manually modified", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72140
            IF ValType( jvcN72140 ) != "C"
                jvcN72140 := JR_Caught( jvcN72140 )
                IF JR_InstanceOf( jvcN72140, "Exception" )
                l_e := jvcN72140
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72140 )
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
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN73002, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( JR_Eq( UserName_jcls():getInstance_0():isValid_1( ::getWeblisketSession_0():getUserName_0() ), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Failed to validate username", Self, e"validationInfo()" )
                ENDIF
                l_stringBuffer:append_1( e"Session User Name is not valid - Your session data has been logged!" )
            ENDIF
            IF ( Self:f_user == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User does not exist", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                l_stringBuffer:append_1( e"User profile does not exist - Your session data has been logged!" )
            ENDIF
            IF ( JR_Eq( Self:f_user:isValid_0(), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User exists but is invalid - Probably manually modified", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                l_stringBuffer:append_1( Self:f_user:validationInfo_0() )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73002
            IF ValType( jvcN73002 ) != "C"
                jvcN73002 := JR_Caught( jvcN73002 )
                IF JR_InstanceOf( jvcN73002, "Exception" )
                l_e := jvcN73002
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN73002 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditValidationView
        RETURN ::UserView:getTransformInfoInterface_0()



