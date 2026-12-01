// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request.session
#include "hbclass.ch"

CREATE CLASS WeblisketSession INHERIT JObject
   VAR f_session
   METHOD initFields_WeblisketSession()
   METHOD jifaces()
   METHOD jinit_WeblisketSession_2_HashMap_PageContext(l_hashMap, l_pageContext)
   METHOD jinit_WeblisketSession_2_HashMap_ab3f0a6c67(l_hashMap, l_httpServletRequest)
   METHOD getId_0()
   METHOD setPassword_1(l_password)
   METHOD setUserName_1(l_userName)
   METHOD setPaymentMethod_1(l_value)
   METHOD setAuthenticated_0()
   METHOD setRole_1(l_aRole)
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
   METHOD getRole_0()
   METHOD getOrder_0()
   METHOD setAuthenticated_1(l_value)
   METHOD clear_0()
   METHOD getCreationTime_0()
   METHOD getLastAccessedTime_0()
   METHOD removeBasket_0()
   METHOD jinit_WeblisketSession_2(a1, a2)
ENDCLASS

CREATE CLASS WeblisketSession_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WeblisketSession_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeblisketSession_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeblisketSession_jstatics
   RETURN Self

METHOD initFields_WeblisketSession() CLASS WeblisketSession
   WeblisketSession_jcls()
   RETURN Self

METHOD jifaces() CLASS WeblisketSession
   RETURN " WeblisketSessionInterface " + ::JObject:jifaces()

    
METHOD jinit_WeblisketSession_2_HashMap_PageContext(l_hashMap, l_pageContext) CLASS WeblisketSession
        ::jinit_WeblisketSession_2( l_hashMap, l_pageContext:getRequest_0() )
   RETURN Self

    
METHOD jinit_WeblisketSession_2_HashMap_ab3f0a6c67(l_hashMap, l_httpServletRequest) CLASS WeblisketSession
   LOCAL l_propertiesHashMap, l_request
   ::JObject:jinit_JObject_0()
   ::initFields_WeblisketSession()
        l_propertiesHashMap := l_hashMap
        l_request := l_httpServletRequest
        Self:f_session := l_request:getSession_1( .T. )
        IF ( ::getStoreName_0() == NIL )
            ::setStoreName_1( l_propertiesHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME ) )
        ENDIF
   RETURN Self

    
METHOD getId_0() CLASS WeblisketSession
        RETURN Self:f_session:getId_0()

    
METHOD setPassword_1(l_password) CLASS WeblisketSession
        Self:f_session:setAttribute_2( UserData_jcls():f_PASSWORD, l_password )
    RETURN NIL

    
METHOD setUserName_1(l_userName) CLASS WeblisketSession
        Self:f_session:setAttribute_2( UserData_jcls():f_USERNAME, l_userName )
    RETURN NIL

    
METHOD setPaymentMethod_1(l_value) CLASS WeblisketSession
        Self:f_session:setAttribute_2( PaymentGatewayData_jcls():f_NAME:toString_0(), l_value )
    RETURN NIL

    
METHOD setAuthenticated_0() CLASS WeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_AUTHENTICATED, BooleanFactory_jcls():getInstance_0():f_TRUE_STRING )
    RETURN NIL

    
METHOD setRole_1(l_aRole) CLASS WeblisketSession
        Self:f_session:setAttribute_2( UserRoleData_jcls():f_NAME:toString_0(), l_aRole )
    RETURN NIL

    
METHOD setAttempts_1(l_value) CLASS WeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_ATTEMPTS, l_value )
    RETURN NIL

    
METHOD setTimeout_1(l_value) CLASS WeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_TIMEOUT, l_value )
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS WeblisketSession
        Self:f_session:setAttribute_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_value )
    RETURN NIL

    
METHOD getWebAppPath_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( GLOBALS2_jcls():f_WEBAPPPATH )

    
METHOD getUserName_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( UserData_jcls():f_USERNAME )

    
METHOD getPassword_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( UserData_jcls():f_PASSWORD )

    
METHOD getPaymentMethod_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( PaymentGatewayData_jcls():f_NAME:toString_0() )

    
METHOD getAuthentication_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( WeblisketSessionData_jcls():f_AUTHENTICATED )

    
METHOD getAttempts_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( WeblisketSessionData_jcls():f_ATTEMPTS )

    
METHOD getTimeout_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( WeblisketSessionData_jcls():f_TIMEOUT )

    
METHOD getStoreName_0() CLASS WeblisketSession
        RETURN Self:f_session:getAttribute_1( StoreFrontData_jcls():getInstance_0():f_NAME )

    
METHOD getRole_0() CLASS WeblisketSession
   LOCAL l_userRole
        l_userRole := Self:f_session:getAttribute_1( UserRoleData_jcls():f_NAME:toString_0() )
        IF ( l_userRole != NIL )
            RETURN UserRoleB_jcls():getRole_1( l_userRole:getBasicUserRole_0():getRole_0() )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD getOrder_0() CLASS WeblisketSession
   LOCAL l_storeFrontInterface, l_basketName, l_orderInterface
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getStoreName_0() )
        l_basketName := l_storeFrontInterface:getBasketName_0()
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_basketName ) )
            l_orderInterface := Self:f_session:getAttribute_1( l_basketName )
            IF ( l_orderInterface == NIL )
                l_orderInterface := Order():jinit_Order_1( Basket():jinit_Basket_0() )
            ENDIF
            Self:f_session:setAttribute_2( l_basketName, l_orderInterface )
            RETURN l_orderInterface
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Basket Name Not Found" ) ) )
        ENDIF
    RETURN NIL

    
METHOD setAuthenticated_1(l_value) CLASS WeblisketSession
        Self:f_session:setAttribute_2( WeblisketSessionData_jcls():f_AUTHENTICATED, BooleanFactory_jcls():getInstance_0():f_FALSE_STRING )
    RETURN NIL

    
METHOD clear_0() CLASS WeblisketSession
        Self:f_session:removeAttribute_1( WeblisketSessionData_jcls():f_AUTHENTICATED )
        Self:f_session:removeAttribute_1( WeblisketSessionData_jcls():f_TIMEOUT )
        Self:f_session:removeAttribute_1( UserRoleData_jcls():f_NAME:toString_0() )
        Self:f_session:removeAttribute_1( UserData_jcls():f_USERNAME )
    RETURN NIL

    
METHOD getCreationTime_0() CLASS WeblisketSession
        RETURN Self:f_session:getCreationTime_0()

    
METHOD getLastAccessedTime_0() CLASS WeblisketSession
        RETURN Self:f_session:getLastAccessedTime_0()

    
METHOD removeBasket_0() CLASS WeblisketSession
   LOCAL l_storeFrontInterface, l_basketName
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getStoreName_0() )
        l_basketName := l_storeFrontInterface:getBasketName_0()
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_basketName ) )
            Self:f_session:removeAttribute_1( l_basketName )
        ENDIF
    RETURN NIL


METHOD jinit_WeblisketSession_2(a1, a2) CLASS WeblisketSession
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext")
        RETURN ::jinit_WeblisketSession_2_HashMap_PageContext(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HttpServletRequest")
        RETURN ::jinit_WeblisketSession_2_HashMap_ab3f0a6c67(a1, a2)
    ENDIF
    RETURN ::jinit_WeblisketSession_2_HashMap_PageContext(a1, a2)


