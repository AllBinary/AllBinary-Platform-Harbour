// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AuthenticationHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_authenticated
   VAR f_sessionUserName
   VAR f_role
   VAR f_timeout
   VAR f_attemptsInteger
   METHOD initFields_AuthenticationHelper()
   MESSAGE jinit_AuthenticationHelper_2_Has_d46a5f9ab3 METHOD jm1(l_hashMap, l_pageContext)
   MESSAGE jinit_AuthenticationHelper_2_Has_d5a3d77d3f METHOD jm2(l_hashMap, l_httpServletRequest)
   METHOD getFormData_0()
   METHOD invalidateSession_0()
   METHOD isSessionOld_0()
   METHOD isRarelyUsedSession_0()
   METHOD validRole_0()
   METHOD invalidRole_0()
   METHOD isAuthenticated_0()
   METHOD isAuthenticationSessionValid_1(l_roles)
   METHOD nextAttempt_0()
   METHOD processIfNewLogin_2(l_userName, l_password)
   METHOD processInvalidation_0()
   METHOD outputSessionInfo_0()
   METHOD getRole_0()
   METHOD jinit_AuthenticationHelper_2(a1, a2)
ENDCLASS

CREATE CLASS AuthenticationHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AuthenticationHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationHelper_jstatics
   RETURN Self

METHOD initFields_AuthenticationHelper() CLASS AuthenticationHelper
   AuthenticationHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm1(l_hashMap, l_pageContext) CLASS AuthenticationHelper
        ::jinit_AuthenticationHelper_2( l_hashMap, l_pageContext:getRequest_0() )
   RETURN Self

    
METHOD jm2(l_hashMap, l_httpServletRequest) CLASS AuthenticationHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_AuthenticationHelper()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_httpServletRequest )
        ::getFormData_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
            Self:f_logUtil:putF_3( ::outputSessionInfo_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD getFormData_0() CLASS AuthenticationHelper
        Self:f_authenticated := Self:f_weblisketSession:getAuthentication_0()
        Self:f_sessionUserName := Self:f_weblisketSession:getUserName_0()
        Self:f_role := Self:f_weblisketSession:getRole_0()
        Self:f_attemptsInteger := Self:f_weblisketSession:getAttempts_0()
        Self:f_timeout := Self:f_weblisketSession:getTimeout_0()
    RETURN NIL

    
METHOD invalidateSession_0() CLASS AuthenticationHelper
   LOCAL jvrv, jvx := "", jvcN73283, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_weblisketSession:clear_0()
            jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73283
            IF ValType( jvcN73283 ) != "C"
                jvcN73283 := JR_Caught( jvcN73283 )
                IF JR_InstanceOf( jvcN73283, "Exception" )
                l_e := jvcN73283
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATIONERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"invalidateSession()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73283 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isSessionOld_0() CLASS AuthenticationHelper
   LOCAL l_timeCreated, l_sessionTimout, l_calendar, l_timeFirst, l_stringBuffer
        IF ( Self:f_role != NIL )
            l_timeCreated := Self:f_weblisketSession:getCreationTime_0()
            l_sessionTimout := Self:f_role:getSessionTimeout_0()
            l_calendar := Calendar_jcls():getInstance_0()
            l_timeFirst := JR_I64( l_calendar:getTimeInMillis_0() - l_sessionTimout )
            IF ( l_timeFirst > l_timeCreated )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"Session Is Old - Timeout: " )
                    l_stringBuffer:appendlong_1( l_sessionTimout )
                    l_stringBuffer:append_1( e" Eval: " )
                    l_stringBuffer:appendlong_1( l_timeFirst )
                    l_stringBuffer:append_1( e" > " )
                    l_stringBuffer:appendlong_1( l_timeCreated )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"isSessionOld()" )
                ENDIF
                RETURN .T.
            ENDIF
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                Self:f_logUtil:putF_3( e"Role Is Not In Session", Self, e"isSessionOld()" )
            ENDIF
        ENDIF
        RETURN ::isRarelyUsedSession_0()

    
METHOD isRarelyUsedSession_0() CLASS AuthenticationHelper
   LOCAL l_timeCreated, l_lastAccess, l_inactivityAllowed, l_calendar, l_timeFirst, l_stringBuffer
        IF ( Self:f_role != NIL )
            l_timeCreated := Self:f_weblisketSession:getCreationTime_0()
            l_lastAccess := Self:f_weblisketSession:getLastAccessedTime_0()
            l_inactivityAllowed := Self:f_role:getSessionInactivityTimeout_0()
            l_calendar := Calendar_jcls():getInstance_0()
            l_timeFirst := JR_I64( l_calendar:getTimeInMillis_0() - l_lastAccess )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Session Is Rarely Used - Timeout: " )
                l_stringBuffer:appendlong_1( l_lastAccess )
                l_stringBuffer:append_1( e" Eval: " )
                l_stringBuffer:appendlong_1( l_timeFirst )
                l_stringBuffer:append_1( e" > " )
                l_stringBuffer:appendlong_1( l_inactivityAllowed )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"isRarelyUsedSession()" )
            ENDIF
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                Self:f_logUtil:putF_3( e"Role Is Not In Session", Self, e"isRarelyUsedSession()" )
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD validRole_0() CLASS AuthenticationHelper
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN75031, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Trying New login<p/>" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75031
            IF ValType( jvcN75031 ) != "C"
                jvcN75031 := JR_Caught( jvcN75031 )
                IF JR_InstanceOf( jvcN75031, "Exception" )
                l_e := jvcN75031
            l_error := e"Failed to set valid role"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATIONERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"validRole()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75031 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD invalidRole_0() CLASS AuthenticationHelper
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN75359, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_weblisketSession:setAuthenticated_1( .F. )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Sorry your username and password is invalid on this page. " )
            l_stringBuffer:append_1( e"Trying New login<p/>" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75359
            IF ValType( jvcN75359 ) != "C"
                jvcN75359 := JR_Caught( jvcN75359 )
                IF JR_InstanceOf( jvcN75359, "Exception" )
                l_e := jvcN75359
            l_error := e"Failed to set role invalid"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATIONERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"invalidRole()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75359 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isAuthenticated_0() CLASS AuthenticationHelper
        IF BooleanUtil_jcls():getInstance_0():getFromString_1( Self:f_authenticated )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isAuthenticationSessionValid_1(l_roles) CLASS AuthenticationHelper
   LOCAL l_basicUserRole, l_basicUserRoleArray, l_size, l_index, jvforN76184, l_mustBeOfRole, l_userEntityInterface, l_userInterface, jvrv, jvx := "", jvcN75850, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_role != NIL )
                IF ::isAuthenticated_0()
                    IF ( Self:f_sessionUserName != NIL )
                        l_basicUserRole := Self:f_role:getBasicUserRole_0()
                        l_basicUserRoleArray := l_roles:toArray_0()
                        l_size := Len( l_basicUserRoleArray )
                        l_index := 0
                        jvforN76184 := .T.
                        DO WHILE IIF( jvforN76184, ( jvforN76184 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                            l_mustBeOfRole := l_basicUserRoleArray[ l_index + 1 ]
                            IF l_basicUserRole:equals_1( l_mustBeOfRole )
                                IF l_basicUserRole:equals_1( UserRoleFactory_jcls():getInstance_0():f_CUSTOMER )
                                    l_userEntityInterface := UserEntityFactory_jcls():getInstance_0()
                                    l_userInterface := l_userEntityInterface:getUser_1( Self:f_sessionUserName )
                                    IF ( ! l_userInterface:isSessionValid_0():booleanValue_0() )
                                        jvrv := .F.
                                        jvx := "r"
                                        EXIT
                                    ENDIF
                                ENDIF
                                jvrv := .T.
                                jvx := "r"
                                EXIT
                            ENDIF
                        ENDDO
                        IF jvx == "r"
                            Break( JR_Esc() )
                        ENDIF
                        IF jvx == "r"
                            Break( JR_Esc() )
                        ENDIF
                    ENDIF
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                    Self:f_logUtil:putF_3( e"Role Is Not In Session", Self, e"isAuthenticationSessionValid()" )
                ENDIF
            ENDIF
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75850
            IF ValType( jvcN75850 ) != "C"
                jvcN75850 := JR_Caught( jvcN75850 )
                IF JR_InstanceOf( jvcN75850, "Exception" )
                l_e := jvcN75850
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATIONERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isAuthenticatedSessionValid()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75850 )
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

    
METHOD nextAttempt_0() CLASS AuthenticationHelper
        IF ( ( Self:f_attemptsInteger != NIL ) .AND. ( Self:f_attemptsInteger:intValue_0() > 0 ) )
            Self:f_weblisketSession:setAttempts_1( JR_I32( Self:f_attemptsInteger:intValue_0() + 1 ) )
        ELSE
            Self:f_weblisketSession:setAttempts_1( 1 )
        ENDIF
    RETURN NIL

    
METHOD processIfNewLogin_2(l_userName, l_password) CLASS AuthenticationHelper
   LOCAL l_login, l_userEntityInterface, l_userInterface, jvrv, jvx := "", jvcN77079, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATIONERROR )
                Self:f_logUtil:putF_3( ( e"Starting: " + l_userName ), Self, e"processIfNewLogin()" )
            ENDIF
            IF ( ( ( ( l_userName != NIL ) .AND. ( l_userName:compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) != 0 ) ) .AND. ( l_password != NIL ) ) .AND. ( l_password:compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) != 0 ) )
                l_login := NIL
                l_userEntityInterface := UserEntityFactory_jcls():getInstance_0()
                l_login := l_userEntityInterface:login_2( l_userName, l_password )
                IF ( l_login:compareTo_1( GLOBALS2_jcls():f_LOGINSUCCESS ) == 0 )
                    l_userInterface := l_userEntityInterface:getUser_1( l_userName )
                    IF l_userInterface:isSessionValid_0():booleanValue_0()
                        Self:f_weblisketSession:setAttempts_1( 0 )
                        jvrv := .T.
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
                ::nextAttempt_0()
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            ::nextAttempt_0()
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77079
            IF ValType( jvcN77079 ) != "C"
                jvcN77079 := JR_Caught( jvcN77079 )
                IF JR_InstanceOf( jvcN77079, "Exception" )
                l_e := jvcN77079
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATIONERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processIfNewLogin()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN77079 )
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

    
METHOD processInvalidation_0() CLASS AuthenticationHelper
   LOCAL jvrv, jvx := "", jvcN78014, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF BooleanUtil_jcls():getInstance_0():getFromString_1( Self:f_timeout )
                ::invalidateSession_0()
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            // {
                Self:f_weblisketSession:setTimeout_1( BooleanFactory_jcls():getInstance_0():f_TRUE_STRING )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            // }
        RECOVER USING jvcN78014
            IF ValType( jvcN78014 ) != "C"
                jvcN78014 := JR_Caught( jvcN78014 )
                IF JR_InstanceOf( jvcN78014, "Exception" )
                l_e := jvcN78014
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATIONERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processInvalidation()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN78014 )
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

    
METHOD outputSessionInfo_0() CLASS AuthenticationHelper
   LOCAL l_calendar, l_timeCreated, l_stringBuffer, l_lastAccess, jvrv, jvx := "", jvcN78390, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_timeCreated := Self:f_weblisketSession:getCreationTime_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_lastAccess := Self:f_weblisketSession:getLastAccessedTime_0()
            l_stringBuffer:append_1( ( ( e"Time Since Last Access: " + JR_Str( (JR_I64( l_calendar:getTimeInMillis_0() - l_lastAccess )) ) ) + e"<br/>\n" ) )
            IF ( Self:f_role != NIL )
                l_stringBuffer:append_1( e"Auth: " )
                l_stringBuffer:append_1( Self:f_authenticated )
                l_stringBuffer:append_1( e" UserName: " )
                l_stringBuffer:append_1( Self:f_sessionUserName )
                l_stringBuffer:append_1( e" Role: " )
                l_stringBuffer:append_1( Self:f_role:toString_0() )
                l_stringBuffer:append_1( e"<br/>\n" )
                l_stringBuffer:append_1( e"Time Left: " )
                l_stringBuffer:appendlong_1( (JR_I64( Self:f_role:getSessionTimeout_0() - (JR_I64( l_calendar:getTimeInMillis_0() - l_timeCreated )) )) )
                l_stringBuffer:append_1( e"<br/>\n" )
                l_stringBuffer:append_1( e"Inactivity Time Allowed: " )
                l_stringBuffer:appendlong_1( Self:f_role:getSessionTimeout_0() )
                l_stringBuffer:append_1( e"<br/>\n" )
                l_stringBuffer:append_1( e"Inactivity Time Allowed: " )
                l_stringBuffer:appendlong_1( Self:f_role:getSessionInactivityTimeout_0() )
                l_stringBuffer:append_1( e"<br/>\n" )
            ELSE
                l_stringBuffer:append_1( e"Role Is Not Set<br/>\n" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78390
            IF ValType( jvcN78390 ) != "C"
                jvcN78390 := JR_Caught( jvcN78390 )
                IF JR_InstanceOf( jvcN78390, "Exception" )
                l_e := jvcN78390
            RETURN e"Error"
                ELSE
                    Break( jvcN78390 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRole_0() CLASS AuthenticationHelper
        RETURN Self:f_role


METHOD jinit_AuthenticationHelper_2(a1, a2) CLASS AuthenticationHelper
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext")
        RETURN ::jinit_AuthenticationHelper_2_Has_d46a5f9ab3(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HttpServletRequest")
        RETURN ::jinit_AuthenticationHelper_2_Has_d5a3d77d3f(a1, a2)
    ENDIF
    RETURN ::jinit_AuthenticationHelper_2_Has_d46a5f9ab3(a1, a2)


