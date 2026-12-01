// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AuthenticationRequestHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_weblisketSession
   VAR f_request
   MESSAGE initFields_AuthenticationRequestHelper METHOD jm1()
   MESSAGE jinit_AuthenticationRequestHelpe_291b082b9e METHOD jm2(l_hashMap, l_pageContext)
   MESSAGE jinit_AuthenticationRequestHelpe_f06b211df4 METHOD jm3(l_hashMap, l_httpServletRequest)
   METHOD generateNewPassword_0()
   METHOD newPassword_0()
   METHOD changePassword_0()
   METHOD isRoleValid_3(l_userName, l_password, l_roles)
   METHOD jinit_AuthenticationRequestHelper_2(a1, a2)
ENDCLASS

CREATE CLASS AuthenticationRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AuthenticationRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationRequestHelper_jstatics
   RETURN Self

METHOD jm1() CLASS AuthenticationRequestHelper
   AuthenticationRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_hashMap, l_pageContext) CLASS AuthenticationRequestHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_AuthenticationRequestHelper()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_request := l_pageContext:getRequest_0()
   RETURN Self

    
METHOD jm3(l_hashMap, l_httpServletRequest) CLASS AuthenticationRequestHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_AuthenticationRequestHelper()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_httpServletRequest )
        Self:f_request := l_httpServletRequest
   RETURN Self

    
METHOD generateNewPassword_0() CLASS AuthenticationRequestHelper
   LOCAL l_startIndex
        IF ( ( Self:f_weblisketSession != NIL ) .AND. ( Self:f_weblisketSession:getId_0() != NIL ) )
            l_startIndex := Self:f_weblisketSession:getId_0():length_0()
            IF ( l_startIndex >= 8 )
                RETURN Self:f_weblisketSession:getId_0():substring_1( JR_I32( l_startIndex - 8 ) )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Error Generating New Password" ) ) )
            ENDIF
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Session Available For Generating New Password" ) ) )
        ENDIF
    RETURN NIL

    
METHOD newPassword_0() CLASS AuthenticationRequestHelper
   LOCAL l_userName, l_email, l_userEntityInterface, l_userInterface, jvrv, jvx := "", l_newPassword, l_newPasswordHashMap, jvcN73214, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_userName := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME )
            l_email := Self:f_request:getParameter_1( UserData_jcls():f_MAINEMAIL )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( ( e"Generating New Password For: " + l_userName ), Self, e"newPassword()" )
            ENDIF
            l_userEntityInterface := UserEntityFactory_jcls():getInstance_0()
            l_userInterface := l_userEntityInterface:getUser_1( l_userName )
            IF ( l_userInterface:getMainEmail_0():compareTo_1( l_email ) != 0 )
                IF ( ( l_userInterface:getSecondaryEmail_0() != NIL ) .AND. ( l_userInterface:getSecondaryEmail_0():compareTo_1( l_email ) != 0 ) )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                        Self:f_logUtil:putF_3( e"Requested Email Is Not In User Profile", Self, e"newPassword()" )
                    ENDIF
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            l_newPassword := ::generateNewPassword_0()
            l_userInterface:setPassword_1( l_newPassword )
            l_newPasswordHashMap := l_userInterface:toPasswordHashMap_0()
            UserEntityFactory_jcls():getInstance_0():update_2( l_userName, l_newPasswordHashMap )
            NewPasswordEmail():jinit_NewPasswordEmail_3( Self:f_abeClientInformation, l_userInterface, l_newPassword ):process_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( ( e"Generated New Password For: " + l_userName ), Self, e"newPassword()" )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73214
            IF ValType( jvcN73214 ) != "C"
                jvcN73214 := JR_Caught( jvcN73214 )
                IF JR_InstanceOf( jvcN73214, "Exception" )
                l_e := jvcN73214
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"newPassword()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73214 )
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

    
METHOD changePassword_0() CLASS AuthenticationRequestHelper
   LOCAL l_userName, l_passwordString, l_newPassword, l_newReenteredPassword, l_password, jvrv, jvx := "", l_sessionPassword, l_userEntityInterface, l_userInterface, l_login, l_newPasswordHashMap, jvcN74383, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_userName := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME )
            l_passwordString := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEPASSWORD )
            l_newPassword := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLENEWPASSWORD )
            l_newReenteredPassword := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEREENTERNEWPASSWORD )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( ( e"Changing Password For User: " + l_userName ), Self, e"changePassword()" )
            ENDIF
            l_password := Password():jinit_Password_1( l_newPassword )
            IF ( ! l_password:isValid_0():booleanValue_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                    Self:f_logUtil:putF_3( e"New Password Is Not Valid", Self, e"changePassword()" )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( l_newPassword:compareTo_1( l_newReenteredPassword ) != 0 )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                    Self:f_logUtil:putF_3( e"New Password Fields Do Not Match", Self, e"changePassword()" )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_sessionPassword := Self:f_weblisketSession:getPassword_0()
            l_userEntityInterface := UserEntityFactory_jcls():getInstance_0()
            l_userInterface := l_userEntityInterface:getUser_1( l_userName )
            l_login := l_userEntityInterface:login_2( l_userName, l_passwordString )
            IF ( l_login:compareTo_1( GLOBALS2_jcls():f_LOGINSUCCESS ) == 0 )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                    Self:f_logUtil:putF_3( e"Authentication Successful", Self, e"changePassword()" )
                ENDIF
                l_newPasswordHashMap := l_password:toHashMap_1( NIL )
                UserEntityFactory_jcls():getInstance_0():update_2( l_userName, l_newPasswordHashMap )
                NewPasswordEmail():jinit_NewPasswordEmail_3( Self:f_abeClientInformation, l_userInterface, l_newPassword ):process_0()
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( e"Authentication Failed", Self, e"changePassword()" )
            ENDIF
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74383
            IF ValType( jvcN74383 ) != "C"
                jvcN74383 := JR_Caught( jvcN74383 )
                IF JR_InstanceOf( jvcN74383, "Exception" )
                l_e := jvcN74383
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( e"Authentication Failed", Self, e"changePassword()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN74383 )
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

    
METHOD isRoleValid_3(l_userName, l_password, l_roles) CLASS AuthenticationRequestHelper
   LOCAL l_userEntityInterface, l_userInterface, jvrv, jvx := "", l_basicUserRoleArray, l_size, l_index, jvforN76397, l_nextRole, l_stringBuffer, jvcN75986, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_userEntityInterface := UserEntityFactory_jcls():getInstance_0()
            l_userInterface := l_userEntityInterface:getUser_1( l_userName )
            IF ( l_userInterface:getRole_0() == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                    Self:f_logUtil:putF_3( ( ( ( e"Role is null: " + JR_Str( l_userInterface:getRole_0() ) ) + e" Valid Roles: " ) + l_roles:toString_0() ), Self, e"isRoleValid()" )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_basicUserRoleArray := l_roles:toArray_0()
            l_size := Len( l_basicUserRoleArray )
            l_index := 0
            jvforN76397 := .T.
            DO WHILE IIF( jvforN76397, ( jvforN76397 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_nextRole := l_basicUserRoleArray[ l_index + 1 ]
                IF l_userInterface:getRole_0():getBasicUserRole_0():equals_1( l_nextRole )
                    l_userInterface:validateSession_1( Self:f_weblisketSession )
                    Self:f_request:removeAttribute_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME )
                    Self:f_request:removeAttribute_1( WeblisketSessionData_jcls():f_REMOVABLEPASSWORD )
                    jvrv := .T.
                    jvx := "r"
                    EXIT
                ENDIF
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Role is not valid: " )
                l_stringBuffer:append_1( l_userInterface:getRole_0():toString_0() )
                l_stringBuffer:append_1( e" Valid Roles: " )
                l_stringBuffer:append_1( l_roles:toString_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"isRoleValid()" )
            ENDIF
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75986
            IF ValType( jvcN75986 ) != "C"
                jvcN75986 := JR_Caught( jvcN75986 )
                IF JR_InstanceOf( jvcN75986, "Exception" )
                l_e := jvcN75986
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isRoleValid()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75986 )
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


METHOD jinit_AuthenticationRequestHelper_2(a1, a2) CLASS AuthenticationRequestHelper
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext")
        RETURN ::jinit_AuthenticationRequestHelpe_291b082b9e(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HttpServletRequest")
        RETURN ::jinit_AuthenticationRequestHelpe_f06b211df4(a1, a2)
    ENDIF
    RETURN ::jinit_AuthenticationRequestHelpe_291b082b9e(a1, a2)


