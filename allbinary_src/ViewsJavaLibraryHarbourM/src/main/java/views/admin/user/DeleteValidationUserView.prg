// Generated Code Do Not Modify
// package views.admin.user
#include "hbclass.ch"

CREATE CLASS DeleteValidationUserView INHERIT UserView
   VAR f_logUtil
   VAR f_userName
   METHOD initFields_DeleteValidationUserView()
   METHOD jifaces()
   METHOD jinit_DeleteValidationUserView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS DeleteValidationUserView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DeleteValidationUserView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DeleteValidationUserView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DeleteValidationUserView_jstatics
   RETURN Self

METHOD initFields_DeleteValidationUserView() CLASS DeleteValidationUserView
   DeleteValidationUserView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS DeleteValidationUserView
   RETURN " ValidationComponentInterface " + ::UserView:jifaces()

    
METHOD jinit_DeleteValidationUserView_1(l_transformInfoInterface) CLASS DeleteValidationUserView
   LOCAL l_httpServletRequest, l_hashMap
        ::UserView:jinit_UserView_1( l_transformInfoInterface )
        ::initFields_DeleteValidationUserView()
        l_httpServletRequest := ::getPageContext_0():getRequest_0()
        l_hashMap := RequestParams():jinit_RequestParams_1( l_httpServletRequest ):toHashMap_0()
        Self:f_userName := UserName():jinit_UserName_1( l_hashMap ):get_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"User Name: " + Self:f_userName ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD isValid_0() CLASS DeleteValidationUserView
   LOCAL jvrv, jvx := "", jvcN71877, l_e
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
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71877
            IF ValType( jvcN71877 ) != "C"
                jvcN71877 := JR_Caught( jvcN71877 )
                IF JR_InstanceOf( jvcN71877, "Exception" )
                l_e := jvcN71877
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71877 )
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

    
METHOD validationInfo_0() CLASS DeleteValidationUserView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72317, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( JR_Eq( UserName_jcls():getInstance_0():isValid_1( Self:f_userName ), .T. ) )
                Self:f_user := UserEntityFactory_jcls():getInstance_0():getUser_1( Self:f_userName )
                IF ( Self:f_user == NIL )
                    l_stringBuffer:append_1( e"User does not exist.<br />" )
                ENDIF
            ELSE
                l_stringBuffer:append_1( e"User Name is not valid.<br />" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72317
            IF ValType( jvcN72317 ) != "C"
                jvcN72317 := JR_Caught( jvcN72317 )
                IF JR_InstanceOf( jvcN72317, "Exception" )
                l_e := jvcN72317
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN72317 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS DeleteValidationUserView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS DeleteValidationUserView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS DeleteValidationUserView
        RETURN ::UserView:getTransformInfoInterface_0()



