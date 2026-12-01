// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin
#include "hbclass.ch"

CREATE CLASS AdminUserFactory INHERIT JObject
   METHOD initFields_AdminUserFactory()
   METHOD jifaces()
   METHOD jinit_AdminUserFactory_0()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS AdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminUserFactory_jstatics
   RETURN Self

METHOD initFields_AdminUserFactory() CLASS AdminUserFactory
   AdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_AdminUserFactory_0() CLASS AdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AdminUserFactory
        RETURN AdminUser():jinit_AdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS AdminUserFactory
        RETURN AdminUser():jinit_AdminUser_1( l_hashMap )



