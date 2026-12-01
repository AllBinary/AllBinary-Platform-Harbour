// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS AuthenticationTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_command
   VAR f_userName
   VAR f_password
   VAR f_newPassword
   VAR f_roles
   VAR f_propertiesHashMap
   METHOD initFields_AuthenticationTag()
   METHOD jinit_AuthenticationTag_0()
   METHOD setCommand_1(l_command)
   METHOD setUserName_1(l_userName)
   METHOD setPassword_1(l_value)
   METHOD setNewPassword_1(l_value)
   METHOD setRoles_1(l_values)
   METHOD changePassword_0()
   METHOD newPassword_0()
   METHOD invalidateSession_0()
   METHOD isSessionOld_0()
   METHOD isRoleValid_0()
   METHOD validRole_0()
   METHOD invalidRole_0()
   METHOD isAuthenticationSessionValid_0()
   METHOD processIfNewLogin_0()
   METHOD processInvalidation_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS AuthenticationTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AuthenticationTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationTag_jstatics
   RETURN Self

METHOD initFields_AuthenticationTag() CLASS AuthenticationTag
   AuthenticationTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AuthenticationTag_0() CLASS AuthenticationTag
   LOCAL l_stringUtil
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_AuthenticationTag()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        Self:f_userName := l_stringUtil:f_EMPTY_STRING
        Self:f_password := l_stringUtil:f_EMPTY_STRING
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS AuthenticationTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setUserName_1(l_userName) CLASS AuthenticationTag
        Self:f_userName := l_userName
    RETURN NIL

    
METHOD setPassword_1(l_value) CLASS AuthenticationTag
        Self:f_password := l_value
    RETURN NIL

    
METHOD setNewPassword_1(l_value) CLASS AuthenticationTag
        Self:f_newPassword := l_value
    RETURN NIL

    
METHOD setRoles_1(l_values) CLASS AuthenticationTag
        Self:f_roles := l_values
    RETURN NIL

    
METHOD changePassword_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN72236, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationRequestHelperFactory():jinit_AuthenticationRequestHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"changePassword", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72236
            IF ValType( jvcN72236 ) != "C"
                jvcN72236 := JR_Caught( jvcN72236 )
                IF JR_InstanceOf( jvcN72236, "LicensingException" )
                l_e := jvcN72236
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN72236, "Exception" )
                l_e := jvcN72236
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"changePassword()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72236 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD newPassword_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN72743, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationRequestHelperFactory():jinit_AuthenticationRequestHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"newPassword", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72743
            IF ValType( jvcN72743 ) != "C"
                jvcN72743 := JR_Caught( jvcN72743 )
                IF JR_InstanceOf( jvcN72743, "LicensingException" )
                l_e := jvcN72743
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN72743, "Exception" )
                l_e := jvcN72743
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"newPassword()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72743 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD invalidateSession_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_resultInteger, jvrv, jvx := "", jvcN73250, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"invalidateSession", NIL )
            l_resultInteger := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_resultInteger:intValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73250
            IF ValType( jvcN73250 ) != "C"
                jvcN73250 := JR_Caught( jvcN73250 )
                IF JR_InstanceOf( jvcN73250, "LicensingException" )
                l_e := jvcN73250
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN73250, "Exception" )
                l_e := jvcN73250
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"invalidateSession()", l_e )
            ENDIF
            RETURN TagSupport_jcls():f_SKIP_BODY
                ELSE
                    Break( jvcN73250 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isSessionOld_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_helperClass, l_method, l_resultBoolean, jvrv, jvx := "", jvcN73769, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"isSessionOld", NIL )
            l_resultBoolean := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_resultBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73769
            IF ValType( jvcN73769 ) != "C"
                jvcN73769 := JR_Caught( jvcN73769 )
                IF JR_InstanceOf( jvcN73769, "LicensingException" )
                l_e := jvcN73769
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN73769, "Exception" )
                l_e := jvcN73769
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isSessionOld()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73769 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isRoleValid_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_methodParams, l_method, l_methodArgs, l_resultBoolean, jvrv, jvx := "", jvcN74276, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationRequestHelperFactory():jinit_AuthenticationRequestHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_methodParams := { JR_GetClass( Self:f_userName ), JR_GetClass( Self:f_password ), JR_GetClass( Self:f_roles ) }
            l_method := l_addressHelperClass:getMethod_2( e"isRoleValid", l_methodParams )
            l_methodArgs := { Self:f_userName, Self:f_password, Self:f_roles }
            l_resultBoolean := l_method:invoke_2( l_anyType, l_methodArgs )
            jvrv := l_resultBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74276
            IF ValType( jvcN74276 ) != "C"
                jvcN74276 := JR_Caught( jvcN74276 )
                IF JR_InstanceOf( jvcN74276, "LicensingException" )
                l_e := jvcN74276
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN74276, "Exception" )
                l_e := jvcN74276
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isRoleValid()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN74276 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validRole_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN74961, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"validRole", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74961
            IF ValType( jvcN74961 ) != "C"
                jvcN74961 := JR_Caught( jvcN74961 )
                IF JR_InstanceOf( jvcN74961, "LicensingException" )
                l_e := jvcN74961
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN74961, "Exception" )
                l_e := jvcN74961
            l_error := e"Failed to set valid role"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"validRole()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74961 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD invalidRole_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN75499, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"invalidRole", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75499
            IF ValType( jvcN75499 ) != "C"
                jvcN75499 := JR_Caught( jvcN75499 )
                IF JR_InstanceOf( jvcN75499, "LicensingException" )
                l_e := jvcN75499
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN75499, "Exception" )
                l_e := jvcN75499
            l_error := e"Failed to set role invalid"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"invalidRole()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75499 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isAuthenticationSessionValid_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_methodParams, l_method, l_methodArgs, l_resultBoolean, jvrv, jvx := "", jvcN76037, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_methodParams := { JR_GetClass( Self:f_roles ) }
            l_method := l_addressHelperClass:getMethod_2( e"isAuthenticationSessionValid", l_methodParams )
            l_methodArgs := { Self:f_roles }
            l_resultBoolean := l_method:invoke_2( l_anyType, l_methodArgs )
            jvrv := l_resultBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76037
            IF ValType( jvcN76037 ) != "C"
                jvcN76037 := JR_Caught( jvcN76037 )
                IF JR_InstanceOf( jvcN76037, "LicensingException" )
                l_e := jvcN76037
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN76037, "Exception" )
                l_e := jvcN76037
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isAuthenticationSessionValid()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN76037 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD processIfNewLogin_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_helperClass, l_methodParams, l_method, l_methodArgs, l_resultBoolean, jvrv, jvx := "", jvcN76662, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_methodParams := { JR_GetClass( Self:f_userName ), JR_GetClass( Self:f_password ) }
            l_method := l_helperClass:getMethod_2( e"processIfNewLogin", l_methodParams )
            l_methodArgs := { Self:f_userName, Self:f_password }
            l_resultBoolean := l_method:invoke_2( l_anyType, l_methodArgs )
            jvrv := l_resultBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76662
            IF ValType( jvcN76662 ) != "C"
                jvcN76662 := JR_Caught( jvcN76662 )
                IF JR_InstanceOf( jvcN76662, "LicensingException" )
                l_e := jvcN76662
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN76662, "Exception" )
                l_e := jvcN76662
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processIfNewLogin()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN76662 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD processInvalidation_0() CLASS AuthenticationTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_resultBoolean, jvrv, jvx := "", jvcN77317, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"processInvalidation", NIL )
            l_resultBoolean := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_resultBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77317
            IF ValType( jvcN77317 ) != "C"
                jvcN77317 := JR_Caught( jvcN77317 )
                IF JR_InstanceOf( jvcN77317, "LicensingException" )
                l_e := jvcN77317
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN77317, "Exception" )
                l_e := jvcN77317
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isSetToInvalidate()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN77317 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS AuthenticationTag
   LOCAL l_stringUtil, l_request, l_stringBuffer, jvrv, jvx := "", jvcN77824, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringUtil := StringUtil_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                l_request := Self:f_pageContext:getRequest_0()
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e" Request URI: " )
                l_stringBuffer:append_1( l_request:getRequestURI_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF ( Self:f_command != NIL )
                Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_NEWPASSWORD ) == 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                        Self:f_logUtil:putF_3( e"New Password", Self, ::f_tagStrings:f_DO_START_TAG )
                    ENDIF
                    IF ( ! ::newPassword_0() )
                        ::f_pageContext:getOut_0():print_1( e"New Password Request Failed.<p/>" )
                        jvrv := JR_GetStatic( "AuthenticationTag", "f_EVAL_BODY_INCLUDE" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSE
                        ::f_pageContext:getOut_0():print_1( e"New Password Was Sent.<p/>" )
                        jvrv := JR_GetStatic( "AuthenticationTag", "f_SKIP_BODY" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ELSEIF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_CHANGEPASSWORD ) == 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                        Self:f_logUtil:putF_3( e"Change Password", Self, ::f_tagStrings:f_DO_START_TAG )
                    ENDIF
                    IF ( ! ::changePassword_0() )
                        ::f_pageContext:getOut_0():print_1( e"Password Change Attempt Failed.<p/>" )
                        jvrv := JR_GetStatic( "AuthenticationTag", "f_EVAL_BODY_INCLUDE" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSE
                        ::f_pageContext:getOut_0():print_1( e"Password Changed Successfully.<p/>" )
                        jvrv := JR_GetStatic( "AuthenticationTag", "f_SKIP_BODY" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ELSEIF ( Self:f_command:compareTo_1( WeblisketSessionData_jcls():f_INVALIDATESESSION ) == 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                        Self:f_logUtil:putF_3( e"INVALIDATESESSION", Self, ::f_tagStrings:f_DO_START_TAG )
                    ENDIF
                    jvrv := ::invalidateSession_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    IF ::isSessionOld_0()
                        IF ::processInvalidation_0()
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                                Self:f_logUtil:putF_3( e"Processing Invalidation", Self, ::f_tagStrings:f_DO_START_TAG )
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
                                Self:f_logUtil:putF_3( e"Preparing session for invalidation", Self, ::f_tagStrings:f_DO_START_TAG )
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
                            Self:f_logUtil:putF_3( e"Authenticated session is valid", Self, ::f_tagStrings:f_DO_START_TAG )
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
                            Self:f_logUtil:putF_3( e"Processing new login.", Self, ::f_tagStrings:f_DO_START_TAG )
                        ENDIF
                        IF ::isRoleValid_0()
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                                Self:f_logUtil:putF_3( e"Role is valid - Processing new login", Self, ::f_tagStrings:f_DO_START_TAG )
                            ENDIF
                            ::f_pageContext:getOut_0():print_1( ::validRole_0() )
                            IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                                jvrv := JR_GetStatic( "AuthenticationTag", "f_EVAL_BODY_INCLUDE" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ELSE
                                jvrv := JR_GetStatic( "AuthenticationTag", "f_SKIP_BODY" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ENDIF
                        ELSE
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                                Self:f_logUtil:putF_3( e"Role is not valid - Processing new login", Self, ::f_tagStrings:f_DO_START_TAG )
                            ENDIF
                            ::f_pageContext:getOut_0():print_1( ::invalidRole_0() )
                            IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESSBODYIFAUTHENTICATED ) == 0 )
                                jvrv := JR_GetStatic( "AuthenticationTag", "f_SKIP_BODY" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ELSE
                                jvrv := JR_GetStatic( "AuthenticationTag", "f_EVAL_BODY_INCLUDE" )
                                jvx := "r"
                                Break( JR_Esc() )
                            ENDIF
                        ENDIF
                    ELSE
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                            Self:f_logUtil:putF_3( e"Invalid Login", Self, ::f_tagStrings:f_DO_START_TAG )
                        ENDIF
                        IF ( ( ( ( Self:f_userName != NIL ) .AND. ( Self:f_userName:compareTo_1( l_stringUtil:f_EMPTY_STRING ) != 0 ) ) .AND. ( Self:f_password != NIL ) ) .AND. ( Self:f_password:compareTo_1( l_stringUtil:f_EMPTY_STRING ) != 0 ) )
                            ::f_pageContext:getOut_0():print_1( e"Sorry your username and/or password is invalid.<p/>" )
                        ENDIF
                    ENDIF
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Major authentication error - userName: " ):append_1( Self:f_userName ):append_1( e" Password: " ):append_1( Self:f_password ):append_1( e" Command: " ):append_1( Self:f_command ):toString_0(), Self, ::f_tagStrings:f_DO_START_TAG )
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
            jvrv := JR_GetStatic( "AuthenticationTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77824
            IF ValType( jvcN77824 ) != "C"
                jvcN77824 := JR_Caught( jvcN77824 )
                IF JR_InstanceOf( jvcN77824, "LicensingException" )
                l_e := jvcN77824
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "AuthenticationTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN77824, "Exception" )
                l_e := jvcN77824
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "AuthenticationTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN77824 )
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
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



