// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS UserRole INHERIT JObject
   VAR f_basicUserRole
   VAR f_userFactoryInterface
   METHOD initFields_UserRole()
   METHOD jifaces()
   METHOD jinit_UserRole_2(l_aBasicUserRole, l_aUserFactoryInterface)
   METHOD toString_0()
   METHOD getBasicUserRole_0()
   METHOD getUserFactory_0()
   METHOD getSessionTimeout_0()
   METHOD getSessionInactivityTimeout_0()
ENDCLASS

CREATE CLASS UserRole_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserRole_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserRole_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserRole_jstatics
   RETURN Self

METHOD initFields_UserRole() CLASS UserRole
   UserRole_jcls()
   RETURN Self

METHOD jifaces() CLASS UserRole
   RETURN " Serializable " + ::JObject:jifaces()

    
METHOD jinit_UserRole_2(l_aBasicUserRole, l_aUserFactoryInterface) CLASS UserRole
   ::JObject:jinit_JObject_0()
   ::initFields_UserRole()
        Self:f_basicUserRole := l_aBasicUserRole
        Self:f_userFactoryInterface := l_aUserFactoryInterface
   RETURN Self

    
METHOD toString_0() CLASS UserRole
        RETURN Self:f_basicUserRole:toString_0()

    
METHOD getBasicUserRole_0() CLASS UserRole
        RETURN Self:f_basicUserRole

    
METHOD getUserFactory_0() CLASS UserRole
        RETURN Self:f_userFactoryInterface

    
METHOD getSessionTimeout_0() CLASS UserRole
        RETURN Self:f_basicUserRole:getSessionTimeout_0()

    
METHOD getSessionInactivityTimeout_0() CLASS UserRole
        RETURN Self:f_basicUserRole:getSessionInactivityTimeout_0()



