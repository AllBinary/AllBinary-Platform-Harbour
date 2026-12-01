// Generated Code Do Not Modify
// package org.allbinary.business.user.modules
#include "hbclass.ch"

CREATE CLASS UserFactory INHERIT JObject
   METHOD initFields_UserFactory()
   METHOD jifaces()
   METHOD jinit_UserFactory_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS UserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserFactory_jstatics
   RETURN Self

METHOD initFields_UserFactory() CLASS UserFactory
   UserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS UserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_UserFactory_0() CLASS UserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UserFactory()
   RETURN Self

    
METHOD getInstance_1(l_hashMap) CLASS UserFactory
        RETURN User():jinit_User_1( l_hashMap )



