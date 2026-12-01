// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AuthenticationHelperUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_AuthenticationHelperUtil()
   METHOD jinit_AuthenticationHelperUtil_0()
   METHOD isAuthorized_2(l_authenticationHelper, l_filePath)
ENDCLASS

CREATE CLASS AuthenticationHelperUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AuthenticationHelperUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationHelperUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationHelperUtil_jstatics
    ::f_instance := AuthenticationHelperUtil():jinit_AuthenticationHelperUtil_0()
   RETURN Self

METHOD initFields_AuthenticationHelperUtil() CLASS AuthenticationHelperUtil
   AuthenticationHelperUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_AuthenticationHelperUtil_0() CLASS AuthenticationHelperUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AuthenticationHelperUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AuthenticationHelperUtil_jstatics
        RETURN AuthenticationHelperUtil_jcls():f_instance

    
METHOD isAuthorized_2(l_authenticationHelper, l_filePath) CLASS AuthenticationHelperUtil
   LOCAL l_endIndex, l_fullPath, l_downloadFilePermissions, l_userRoles, l_userRole, l_basicUserRole
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + l_filePath ), Self, e"isAuthorized()" )
        ENDIF
        l_endIndex := HttpRequestUtil_jcls():getInstance_0():getLastSeparatorIndex_1( l_filePath )
        l_fullPath := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getWebappPath_0() + l_filePath:substring_2( 0, l_endIndex ) ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_downloadFilePermissions := HttpFilePermissions():jinit_HttpFilePermissions_1( l_fullPath )
        l_userRoles := l_downloadFilePermissions:getUserRoles_0()
        l_userRole := l_authenticationHelper:getRole_0()
        l_basicUserRole := l_userRole:getBasicUserRole_0()
        IF l_userRoles:contains_1( l_basicUserRole )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Authorized", Self, e"isAuthorized()" )
            ENDIF
            RETURN .T.
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Not Authorized: " + l_basicUserRole:toString_0() ), Self, e"isAuthorized()" )
            ENDIF
            RETURN .F.
        ENDIF
    RETURN NIL



