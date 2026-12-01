// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request.session
#include "hbclass.ch"

CREATE CLASS BasicWeblisketSession INHERIT JObject
   VAR f_session
   VAR f_pageContext
   METHOD initFields_BasicWeblisketSession()
   METHOD jinit_BasicWeblisketSession_1(l_pageContext)
   METHOD setRole_1(l_aRole)
   METHOD getRole_0()
   METHOD setPassword_1(l_password)
   METHOD setUserName_1(l_userName)
   METHOD setPaymentMethod_1(l_value)
   METHOD setAuthenticated_0()
   METHOD setAttempts_1(l_value)
   METHOD setTimeout_1(l_value)
   METHOD setStoreName_1(l_value)
   METHOD getWebAppPath_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD getPaymentMethod_0()
   METHOD getAuthentication_0()
   METHOD getAttempts_0()
   METHOD getTimeout_0()
   METHOD getStoreName_0()
   METHOD setAuthenticated_1(l_value)
   METHOD clear_0()
   METHOD getCreationTime_0()
   METHOD getLastAccessedTime_0()
ENDCLASS

CREATE CLASS BasicWeblisketSession_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWeblisketSession_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWeblisketSession_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWeblisketSession_jstatics
   RETURN Self

METHOD initFields_BasicWeblisketSession() CLASS BasicWeblisketSession
   BasicWeblisketSession_jcls()
   RETURN Self

    
METHOD jinit_BasicWeblisketSession_1(l_pageContext) CLASS BasicWeblisketSession
   LOCAL l_request
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWeblisketSession()
        Self:f_pageContext := l_pageContext
        l_request := l_pageContext:getRequest_0()
        Self:f_session := l_request:getSession_1( .T. )
   RETURN Self

    
METHOD setRole_1(l_aRole) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( BasicUserRoleData_jcls():f_NAME:toString_0(), l_aRole )
    RETURN NIL

    
METHOD getRole_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( BasicUserRoleData_jcls():f_NAME:toString_0() )

    
METHOD setPassword_1(l_password) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( UserData_jcls():f_PASSWORD, l_password )
    RETURN NIL

    
METHOD setUserName_1(l_userName) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( UserData_jcls():f_USERNAME, l_userName )
    RETURN NIL

    
METHOD setPaymentMethod_1(l_value) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( PaymentGatewayData_jcls():f_NAME:toString_0(), l_value )
    RETURN NIL

    
METHOD setAuthenticated_0() CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_AUTHENTICATED, BooleanFactory_jcls():getInstance_0():f_TRUE_STRING )
    RETURN NIL

    
METHOD setAttempts_1(l_value) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_ATTEMPTS, l_value )
    RETURN NIL

    
METHOD setTimeout_1(l_value) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_TIMEOUT, l_value )
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_value )
    RETURN NIL

    
METHOD getWebAppPath_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( GLOBALS2_jcls():f_WEBAPPPATH )

    
METHOD getUserName_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( UserData_jcls():f_USERNAME )

    
METHOD getPassword_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( UserData_jcls():f_PASSWORD )

    
METHOD getPaymentMethod_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( PaymentGatewayData_jcls():f_NAME:toString_0() )

    
METHOD getAuthentication_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( WeblisketSessionData_jcls():f_AUTHENTICATED )

    
METHOD getAttempts_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( WeblisketSessionData_jcls():f_ATTEMPTS )

    
METHOD getTimeout_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( WeblisketSessionData_jcls():f_TIMEOUT )

    
METHOD getStoreName_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getAttribute_1( StoreFrontData_jcls():getInstance_0():f_NAME )

    
METHOD setAuthenticated_1(l_value) CLASS BasicWeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_AUTHENTICATED, BooleanFactory_jcls():getInstance_0():f_FALSE_STRING )
    RETURN NIL

    
METHOD clear_0() CLASS BasicWeblisketSession
        Self:f_session:removeAttribute_1( WeblisketSessionData_jcls():f_AUTHENTICATED )
        Self:f_session:removeAttribute_1( WeblisketSessionData_jcls():f_TIMEOUT )
        Self:f_session:removeAttribute_1( BasicUserRoleData_jcls():f_NAME:toString_0() )
        Self:f_session:removeAttribute_1( UserData_jcls():f_USERNAME )
    RETURN NIL

    
METHOD getCreationTime_0() CLASS BasicWeblisketSession
        RETURN Self:f_session:getCreationTime_0()

    
METHOD getLastAccessedTime_0() CLASS BasicWeblisketSession
   LOCAL l_lastAccessedTime
        l_lastAccessedTime := Self:f_session:getLastAccessedTime_0()
        RETURN l_lastAccessedTime



