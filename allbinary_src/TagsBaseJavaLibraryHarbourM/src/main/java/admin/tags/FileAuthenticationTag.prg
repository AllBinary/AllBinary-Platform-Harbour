// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS FileAuthenticationTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_attemptsInteger
   VAR f_weblisketSession
   VAR f_request
   VAR f_command
   VAR f_userName
   VAR f_password
   VAR f_newPassword
   VAR f_authenticated
   VAR f_sessionUserName
   VAR f_role
   VAR f_timeout
   VAR f_roles
   METHOD initFields_FileAuthenticationTag()
   METHOD jinit_FileAuthenticationTag_0()
   METHOD setCommand_1(l_command)
   METHOD setUserName_1(l_userName)
   METHOD setPassword_1(l_value)
   METHOD setNewPassword_1(l_value)
   METHOD setRoles_1(l_values)
   METHOD makeSessionValid_2(l_storedRole, l_userName)
   METHOD getFormData_0()
   METHOD nextAttempt_0()
   METHOD changePassword_0()
   METHOD invalidateSession_0()
   METHOD isSessionOld_0()
   METHOD isRarelyUsedSession_0()
   METHOD isRoleValid_0()
   METHOD validRole_0()
   METHOD invalidRole_0()
   METHOD isAuthenticationSessionValid_0()
   METHOD processIfNewLogin_0()
   METHOD processInvalidation_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS FileAuthenticationTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FileAuthenticationTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileAuthenticationTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileAuthenticationTag_jstatics
   RETURN Self

METHOD initFields_FileAuthenticationTag() CLASS FileAuthenticationTag
   FileAuthenticationTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_FileAuthenticationTag_0() CLASS FileAuthenticationTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_FileAuthenticationTag()
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS FileAuthenticationTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setUserName_1(l_userName) CLASS FileAuthenticationTag
        Self:f_userName := l_userName
    RETURN NIL

    
METHOD setPassword_1(l_value) CLASS FileAuthenticationTag
        Self:f_password := l_value
    RETURN NIL

    
METHOD setNewPassword_1(l_value) CLASS FileAuthenticationTag
        Self:f_newPassword := l_value
    RETURN NIL

    
METHOD setRoles_1(l_values) CLASS FileAuthenticationTag
        Self:f_roles := l_values
    RETURN NIL

    
METHOD makeSessionValid_2(l_storedRole, l_userName) CLASS FileAuthenticationTag
        Self:f_weblisketSession:setAuthenticated_0()
        Self:f_weblisketSession:setRole_1( l_storedRole )
        Self:f_weblisketSession:setUserName_1( l_userName )
        Self:f_request:removeAttribute_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME )
        Self:f_request:removeAttribute_1( WeblisketSessionData_jcls():f_REMOVABLEPASSWORD )
    RETURN NIL

    
METHOD getFormData_0() CLASS FileAuthenticationTag
        Self:f_authenticated := Self:f_weblisketSession:getAuthentication_0()
        Self:f_sessionUserName := Self:f_weblisketSession:getUserName_0()
        Self:f_role := Self:f_weblisketSession:getRole_0()
        Self:f_attemptsInteger := Self:f_weblisketSession:getAttempts_0()
        Self:f_timeout := Self:f_weblisketSession:getTimeout_0()
    RETURN NIL

    
METHOD nextAttempt_0() CLASS FileAuthenticationTag
        IF ( ( Self:f_attemptsInteger != NIL ) .AND. ( Self:f_attemptsInteger:intValue_0() > 0 ) )
            Self:f_weblisketSession:setAttempts_1( JR_I32( Self:f_attemptsInteger:intValue_0() + 1 ) )
        ELSE
            Self:f_weblisketSession:setAttempts_1( 1 )
        ENDIF
    RETURN NIL

    
METHOD changePassword_0() CLASS FileAuthenticationTag
   LOCAL l_userName, l_password, l_newPassword, l_newReenteredPassword, jvrv, jvx := "", l_installerInfo, jvcN72352, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_userName := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME )
            l_password := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEPASSWORD )
            l_newPassword := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLENEWPASSWORD )
            l_newReenteredPassword := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEREENTERNEWPASSWORD )
            IF ( l_newPassword:compareTo_1( l_newReenteredPassword ) != 0 )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_installerInfo := InstallerInfo():jinit_InstallerInfo_0()
            IF l_installerInfo:isValid_2( l_userName, l_password )
                l_installerInfo:setPassword_1( l_newPassword )
                l_installerInfo:write_0()
                Self:f_weblisketSession:setUserName_1( l_userName )
                Self:f_weblisketSession:setPassword_1( l_newPassword )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72352
            IF ValType( jvcN72352 ) != "C"
                jvcN72352 := JR_Caught( jvcN72352 )
                IF JR_InstanceOf( jvcN72352, "LicensingException" )
                l_e := jvcN72352
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN72352, "Exception" )
                l_e := jvcN72352
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"invalidateSession()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72352 )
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

    
METHOD invalidateSession_0() CLASS FileAuthenticationTag
   LOCAL jvrv, jvx := "", jvcN73145, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_weblisketSession:clear_0()
            jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE:intValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73145
            IF ValType( jvcN73145 ) != "C"
                jvcN73145 := JR_Caught( jvcN73145 )
                IF JR_InstanceOf( jvcN73145, "Exception" )
                l_e := jvcN73145
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"invalidateSession()", l_e )
            ENDIF
            RETURN TagSupport_jcls():f_SKIP_BODY
                ELSE
                    Break( jvcN73145 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isSessionOld_0() CLASS FileAuthenticationTag
   LOCAL l_timeCreated, l_sessionTimout, l_calendar, l_timeFirst, l_stringBuffer, jvrv, jvx := "", jvcN73422, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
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
                    jvrv := .T.:booleanValue_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                    Self:f_logUtil:putF_3( e"Role Is Not In Session", Self, e"isSessionOld()" )
                ENDIF
            ENDIF
            jvrv := ::isRarelyUsedSession_0():booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73422
            IF ValType( jvcN73422 ) != "C"
                jvcN73422 := JR_Caught( jvcN73422 )
                IF JR_InstanceOf( jvcN73422, "Exception" )
                l_e := jvcN73422
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isSessionOld()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73422 )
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

    
METHOD isRarelyUsedSession_0() CLASS FileAuthenticationTag
   LOCAL l_timeCreated, l_lastAccess, l_timePassed, l_calendar, l_timeFirst, l_stringBuffer
        IF ( Self:f_role != NIL )
            l_timeCreated := Self:f_weblisketSession:getCreationTime_0()
            l_lastAccess := Self:f_weblisketSession:getLastAccessedTime_0()
            l_timePassed := Self:f_role:getSessionInactivityTimeout_0()
            l_calendar := Calendar_jcls():getInstance_0()
            l_timeFirst := JR_I64( l_calendar:getTimeInMillis_0() - l_lastAccess )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Session Is Rarely Used - Timeout: " )
                l_stringBuffer:appendlong_1( l_lastAccess )
                l_stringBuffer:append_1( e" Eval: " )
                l_stringBuffer:appendlong_1( l_timeFirst )
                l_stringBuffer:append_1( e" > " )
                l_stringBuffer:appendlong_1( l_timePassed )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"isRarelyUsedSession()" )
            ENDIF
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_AUTHENTICATION )
                Self:f_logUtil:putF_3( e"Role Is Not In Session", Self, e"isRarelyUsedSession()" )
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD isRoleValid_0() CLASS FileAuthenticationTag
   LOCAL jvrv, jvx := "", jvcN75090, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::makeSessionValid_2( BasicUserRoleFactory_jcls():getInstance_0():f_INSTALLER, ::f_userName )
            jvrv := .T.:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75090
            IF ValType( jvcN75090 ) != "C"
                jvcN75090 := JR_Caught( jvcN75090 )
                IF JR_InstanceOf( jvcN75090, "Exception" )
                l_e := jvcN75090
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isRoleValid()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75090 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validRole_0() CLASS FileAuthenticationTag
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN75378, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Trying New login<p>" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75378
            IF ValType( jvcN75378 ) != "C"
                jvcN75378 := JR_Caught( jvcN75378 )
                IF JR_InstanceOf( jvcN75378, "Exception" )
                l_e := jvcN75378
            l_error := e"Failed to set valid role"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"validRole()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75378 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD invalidRole_0() CLASS FileAuthenticationTag
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN75717, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_weblisketSession:setAuthenticated_1( .F. )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Sorry your username and password is invalid on this page." )
            l_stringBuffer:append_1( e"Trying New login<p>" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75717
            IF ValType( jvcN75717 ) != "C"
                jvcN75717 := JR_Caught( jvcN75717 )
                IF JR_InstanceOf( jvcN75717, "Exception" )
                l_e := jvcN75717
            l_error := e"Failed to set role invalid"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"invalidRole()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75717 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isAuthenticationSessionValid_0() CLASS FileAuthenticationTag
   LOCAL l_size, l_index, jvforN76216, l_mustBeOfRole, jvrv, jvx := "", jvcN76109, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF BooleanUtil_jcls():getInstance_0():getFromString_1( Self:f_authenticated )
                l_size := Self:f_roles:size_0()
                l_index := 0
                jvforN76216 := .T.
                DO WHILE IIF( jvforN76216, ( jvforN76216 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_mustBeOfRole := Self:f_roles:get_1( l_index )
                    IF ( ( Self:f_sessionUserName != NIL ) .AND. Self:f_role:equals_1( l_mustBeOfRole ) )
                        jvrv := .T.:booleanValue_0()
                        jvx := "r"
                        EXIT
                    ENDIF
                ENDDO
                IF jvx == "r"
                    Break( JR_Esc() )
                ENDIF
                jvrv := .F.:booleanValue_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .F.:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76109
            IF ValType( jvcN76109 ) != "C"
                jvcN76109 := JR_Caught( jvcN76109 )
                IF JR_InstanceOf( jvcN76109, "Exception" )
                l_e := jvcN76109
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isAuthenticationSessionValid()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN76109 )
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

    
METHOD processIfNewLogin_0() CLASS FileAuthenticationTag
   LOCAL l_login, l_installerInfo, jvrv, jvx := "", jvcN76717, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:putF_3( ( ( ( e"Starting for User: " + Self:f_userName ) + e" Attempt: " ) + JR_Str( Self:f_weblisketSession:getAttempts_0() ) ), Self, e"processIfNewLogin()" )
            ENDIF
            IF ( ( ( ( Self:f_userName != NIL ) .AND. ( Self:f_userName:compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) != 0 ) ) .AND. ( Self:f_password != NIL ) ) .AND. ( Self:f_password:compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) != 0 ) )
                l_login := NIL
                l_installerInfo := InstallerInfo():jinit_InstallerInfo_0()
                IF l_installerInfo:isValid_2( Self:f_userName, Self:f_password )
                    l_login := GLOBALS2_jcls():f_LOGINSUCCESS
                ELSE
                    l_login := GLOBALS2_jcls():f_LOGINFAILED
                ENDIF
                IF ( l_login:compareTo_1( GLOBALS2_jcls():f_LOGINSUCCESS ) == 0 )
                    Self:f_weblisketSession:setAttempts_1( 0 )
                    jvrv := .T.:booleanValue_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
                ::nextAttempt_0()
                jvrv := .F.:booleanValue_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            ::nextAttempt_0()
            jvrv := .F.:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76717
            IF ValType( jvcN76717 ) != "C"
                jvcN76717 := JR_Caught( jvcN76717 )
                IF JR_InstanceOf( jvcN76717, "Exception" )
                l_e := jvcN76717
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processIfNewLogin()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN76717 )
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

    
METHOD processInvalidation_0() CLASS FileAuthenticationTag
   LOCAL jvrv, jvx := "", jvcN77662, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF BooleanUtil_jcls():getInstance_0():getFromString_1( Self:f_timeout )
                ::invalidateSession_0()
                jvrv := .T.:booleanValue_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            // {
                Self:f_weblisketSession:setTimeout_1( BooleanFactory_jcls():getInstance_0():f_TRUE_STRING )
                jvrv := .F.:booleanValue_0()
                jvx := "r"
                Break( JR_Esc() )
            // }
        RECOVER USING jvcN77662
            IF ValType( jvcN77662 ) != "C"
                jvcN77662 := JR_Caught( jvcN77662 )
                IF JR_InstanceOf( jvcN77662, "Exception" )
                l_e := jvcN77662
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isSetToInvalidate()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN77662 )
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

    
METHOD doStartTag_0() CLASS FileAuthenticationTag
   LOCAL l_stringUtil, jvrv, jvx := "", l_stringBuffer, jvcN78053, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringUtil := StringUtil_jcls():getInstance_0()
            Self:f_request := ::f_pageContext:getRequest_0()
            Self:f_weblisketSession := BasicWeblisketSession():jinit_BasicWeblisketSession_1( ::f_pageContext )
            ::getFormData_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( e"Started", Self, Self:f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF ( Self:f_command != NIL )
                IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_CHANGEPASSWORD ) == 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                        Self:f_logUtil:putF_3( e"Change Password", Self, Self:f_tagStrings:f_DO_START_TAG )
                    ENDIF
                    IF ( ! ::changePassword_0() )
                        ::f_pageContext:getOut_0():print_1( e"Password Change Attempt Failed.<p>" )
                        jvrv := JR_GetStatic( "FileAuthenticationTag", "f_EVAL_BODY_INCLUDE" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSE
                        ::f_pageContext:getOut_0():print_1( e"Password Changed Successfully.<p>" )
                        jvrv := JR_GetStatic( "FileAuthenticationTag", "f_SKIP_BODY" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ELSEIF ( Self:f_command:compareTo_1( WeblisketSessionData_jcls():f_INVALIDATESESSION ) == 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                        Self:f_logUtil:putF_3( e"INVALIDATESESSION", Self, Self:f_tagStrings:f_DO_START_TAG )
                    ENDIF
                    jvrv := ::invalidateSession_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    IF ::isSessionOld_0()
                        IF ::processInvalidation_0()
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                                Self:f_logUtil:putF_3( e"Processing Invalidation", Self, Self:f_tagStrings:f_DO_START_TAG )
                            ENDIF
                            ::f_pageContext:getOut_0():print_1( e"Please login again.<p>" )
                            IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                                jvrv := TagSupport_jcls():f_SKIP_BODY
                                jvx := "r"
                                Break( JR_Esc() )
                            ELSE
                                jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE
                                jvx := "r"
                                Break( JR_Esc() )
                            ENDIF
                        ELSE
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                                Self:f_logUtil:putF_3( e"Preparing session for invalidation", Self, Self:f_tagStrings:f_DO_START_TAG )
                            ENDIF
                            IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                                jvrv := TagSupport_jcls():f_SKIP_BODY
                                jvx := "r"
                                Break( JR_Esc() )
                            ELSE
                                jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE
                                jvx := "r"
                                Break( JR_Esc() )
                            ENDIF
                        ENDIF
                    ENDIF
                    IF ( ( ( (( ( Self:f_userName == NIL ) .OR. ( Self:f_userName:compareTo_1( l_stringUtil:f_EMPTY_STRING ) == 0 ) )) .AND. (( ( Self:f_password == NIL ) .OR. ( Self:f_password:compareTo_1( l_stringUtil:f_EMPTY_STRING ) == 0 ) )) ) .AND. ( Self:f_roles != NIL ) ) .AND. ::isAuthenticationSessionValid_0() )
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                            Self:f_logUtil:putF_3( e"Authenticated session is valid", Self, Self:f_tagStrings:f_DO_START_TAG )
                        ENDIF
                        IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                            jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE
                            jvx := "r"
                            Break( JR_Esc() )
                        ELSE
                            jvrv := TagSupport_jcls():f_SKIP_BODY
                            jvx := "r"
                            Break( JR_Esc() )
                        ENDIF
                    ENDIF
                    IF ( ( ( Self:f_userName != NIL ) .AND. ( Self:f_password != NIL ) ) .AND. ::processIfNewLogin_0() )
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                            Self:f_logUtil:putF_3( e"Processing new login.", Self, Self:f_tagStrings:f_DO_START_TAG )
                        ENDIF
                        IF ::isRoleValid_0()
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                                Self:f_logUtil:putF_3( e"Role is valid - Processing new login", Self, Self:f_tagStrings:f_DO_START_TAG )
                            ENDIF
                            ::f_pageContext:getOut_0():print_1( ::validRole_0() )
                            IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                                jvrv := JR_GetStatic( "FileAuthenticationTag", "f_EVAL_BODY_INCLUDE" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ELSE
                                jvrv := JR_GetStatic( "FileAuthenticationTag", "f_SKIP_BODY" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ENDIF
                        ELSE
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                                Self:f_logUtil:putF_3( e"Role is not valid - Processing new login", Self, Self:f_tagStrings:f_DO_START_TAG )
                            ENDIF
                            ::f_pageContext:getOut_0():print_1( ::invalidRole_0() )
                            IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                                jvrv := JR_GetStatic( "FileAuthenticationTag", "f_SKIP_BODY" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ELSE
                                jvrv := JR_GetStatic( "FileAuthenticationTag", "f_EVAL_BODY_INCLUDE" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ENDIF
                        ENDIF
                    ELSE
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                            Self:f_logUtil:putF_3( e"Invalid Login", Self, Self:f_tagStrings:f_DO_START_TAG )
                        ENDIF
                        IF ( ( ( ( Self:f_userName != NIL ) .AND. ( Self:f_userName:compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) != 0 ) ) .AND. ( Self:f_password != NIL ) ) .AND. ( Self:f_password:compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) != 0 ) )
                            ::f_pageContext:getOut_0():print_1( e"Sorry your username and/or password is invalid.<p>" )
                        ENDIF
                    ENDIF
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( e"Major authentication error - userName: " )
                        l_stringBuffer:append_1( Self:f_userName )
                        l_stringBuffer:append_1( e" Password: " )
                        l_stringBuffer:append_1( Self:f_password )
                        l_stringBuffer:append_1( e" Command: " )
                        l_stringBuffer:append_1( Self:f_command )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_tagStrings:f_DO_START_TAG )
                    ENDIF
                    IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                        jvrv := TagSupport_jcls():f_SKIP_BODY
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSE
                        jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "FileAuthenticationTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78053
            IF ValType( jvcN78053 ) != "C"
                jvcN78053 := JR_Caught( jvcN78053 )
                IF JR_InstanceOf( jvcN78053, "LicensingException" )
                l_e := jvcN78053
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "FileAuthenticationTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN78053, "Exception" )
                l_e := jvcN78053
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "FileAuthenticationTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN78053 )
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



