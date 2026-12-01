// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS BasicUserRole INHERIT JObject
   VAR f_m_int_RoleId INIT 0
   VAR f_role
   VAR f_displayValue
   VAR f_sessionTimeout INIT 0
   VAR f_sessionInactivityTimeout INIT 0
   METHOD initFields_BasicUserRole()
   METHOD jifaces()
   METHOD jinit_BasicUserRole_4(l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout)
   METHOD jinit_BasicUserRole_5(l_aRole, l_aDisplayValue, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout)
   METHOD getRoleId_0()
   METHOD getRole_0()
   METHOD getSessionTimeout_0()
   METHOD getSessionInactivityTimeout_0()
   METHOD equals_1(l_basicUserRole)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicUserRole_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicUserRole_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicUserRole_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicUserRole_jstatics
   RETURN Self

METHOD initFields_BasicUserRole() CLASS BasicUserRole
   BasicUserRole_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicUserRole
   RETURN " Serializable " + ::JObject:jifaces()

    
METHOD jinit_BasicUserRole_4(l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout) CLASS BasicUserRole
        ::jinit_BasicUserRole_5( l_aRole, l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout )
   RETURN Self

    
METHOD jinit_BasicUserRole_5(l_aRole, l_aDisplayValue, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout) CLASS BasicUserRole
   ::JObject:jinit_JObject_0()
   ::initFields_BasicUserRole()
        Self:f_m_int_RoleId := l_a_int_RoleId
        Self:f_role := l_aRole
        Self:f_displayValue := l_aDisplayValue
        Self:f_sessionTimeout := l_aSessionTimeout
        Self:f_sessionInactivityTimeout := l_aSessionInactivityTimeout
        BasicUserRoles_jcls():getInstance_0():f_roleVector:add_1( Self )
   RETURN Self

    
METHOD getRoleId_0() CLASS BasicUserRole
        RETURN Self:f_m_int_RoleId

    
METHOD getRole_0() CLASS BasicUserRole
        RETURN Self:f_role

    
METHOD getSessionTimeout_0() CLASS BasicUserRole
        RETURN Self:f_sessionTimeout

    
METHOD getSessionInactivityTimeout_0() CLASS BasicUserRole
        RETURN Self:f_sessionInactivityTimeout

    
METHOD equals_1(l_basicUserRole) CLASS BasicUserRole
        IF ( ::getRoleId_0() == l_basicUserRole:getRoleId_0() )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toString_0() CLASS BasicUserRole
        RETURN ::getRole_0()



