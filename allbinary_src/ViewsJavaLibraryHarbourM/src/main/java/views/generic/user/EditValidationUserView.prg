// Generated Code Do Not Modify
// package views.generic.user
#include "hbclass.ch"

CREATE CLASS EditValidationUserView INHERIT UserView
   VAR f_logUtil
   VAR f_userName
   METHOD initFields_EditValidationUserView()
   METHOD jifaces()
   METHOD jinit_EditValidationUserView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditValidationUserView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditValidationUserView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditValidationUserView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditValidationUserView_jstatics
   RETURN Self

METHOD initFields_EditValidationUserView() CLASS EditValidationUserView
   EditValidationUserView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditValidationUserView
   RETURN " ValidationComponentInterface " + ::UserView:jifaces()

    
METHOD jinit_EditValidationUserView_1(l_transformInfoInterface) CLASS EditValidationUserView
        ::UserView:jinit_UserView_1( l_transformInfoInterface )
        ::initFields_EditValidationUserView()
        Self:f_userName := ::getWeblisketSession_0():getUserName_0()
   RETURN Self

    
METHOD isValid_0() CLASS EditValidationUserView
   LOCAL jvrv, jvx := "", jvcN71380, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( UserName_jcls():getInstance_0():isValid_1( Self:f_userName ), .T. ) )
                Self:f_user := UserEntityFactory_jcls():getInstance_0():getUser_1( Self:f_userName )
                IF ( Self:f_user == NIL )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ELSE
                jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
            ENDIF
            jvrv := Self:f_user:isValid_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71380
            IF ValType( jvcN71380 ) != "C"
                jvcN71380 := JR_Caught( jvcN71380 )
                IF JR_InstanceOf( jvcN71380, "Exception" )
                l_e := jvcN71380
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71380 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditValidationUserView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71816, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF UserName_jcls():getInstance_0():isValid_1( Self:f_userName ):booleanValue_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User Name is valid", Self, e"validationInfo()" )
                ENDIF
                Self:f_user := UserEntityFactory_jcls():getInstance_0():getUser_1( Self:f_userName )
                IF ( Self:f_user == NIL )
                    l_stringBuffer:append_1( e"User does not exist.<br />" )
                    jvrv := l_stringBuffer:toString_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ELSE
                l_stringBuffer:append_1( e"User Name is not valid.<br />" )
                jvrv := l_stringBuffer:toString_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( JR_Eq( Self:f_user:isValid_0(), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"User exists but is invalid - Probably manually modified", Self, e"validationInfo()" )
                ENDIF
                l_stringBuffer:append_1( e"User data is not valid - Please call administrator.<br />" )
                l_stringBuffer:append_1( Self:f_user:validationInfo_0() )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71816
            IF ValType( jvcN71816 ) != "C"
                jvcN71816 := JR_Caught( jvcN71816 )
                IF JR_InstanceOf( jvcN71816, "Exception" )
                l_e := jvcN71816
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71816 )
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

    
METHOD toValidationInfoDoc_0() CLASS EditValidationUserView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditValidationUserView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditValidationUserView
        RETURN ::UserView:getTransformInfoInterface_0()



