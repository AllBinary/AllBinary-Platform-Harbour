// Generated Code Do Not Modify
// package org.allbinary.business.user
#include "hbclass.ch"

CREATE CLASS CreateUserFactory INHERIT JObject
   METHOD initFields_CreateUserFactory()
   METHOD jinit_CreateUserFactory_0()
ENDCLASS

CREATE CLASS CreateUserFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

FUNCTION CreateUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CreateUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CreateUserFactory_jstatics
   RETURN Self

METHOD initFields_CreateUserFactory() CLASS CreateUserFactory
   CreateUserFactory_jcls()
   RETURN Self

    
METHOD jinit_CreateUserFactory_0() CLASS CreateUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CreateUserFactory()
   RETURN Self

    
METHOD getInstance_1(l_hashMap) CLASS CreateUserFactory_jstatics
   LOCAL l_roleString, l_role
        IF ( l_hashMap != NIL )
            l_roleString := l_hashMap:get_1( UserRoleData_jcls():f_NAME:toString_0() )
            IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_roleString ) )
                l_role := UserRoleB_jcls():getRole_1( l_roleString )
                RETURN l_role:getUserFactory_0():getInstance_1( l_hashMap )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No Role Specified" ) ) )
            ENDIF
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Null HashMap" ) ) )
        ENDIF
    RETURN NIL



