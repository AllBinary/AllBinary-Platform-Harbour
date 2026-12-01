// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS BasicUserRoles INHERIT JObject
   VAR f_roleVector
   METHOD initFields_BasicUserRoles()
   METHOD jinit_BasicUserRoles_0()
   METHOD getRole_1(l_role)
   METHOD getAll_0()
ENDCLASS

CREATE CLASS BasicUserRoles_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicUserRoles_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicUserRoles_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicUserRoles_jstatics
    ::f_instance := BasicUserRoles():jinit_BasicUserRoles_0()
   RETURN Self

METHOD initFields_BasicUserRoles() CLASS BasicUserRoles
   BasicUserRoles_jcls()
    ::f_roleVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_BasicUserRoles_0() CLASS BasicUserRoles
   ::JObject:jinit_JObject_0()
   ::initFields_BasicUserRoles()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicUserRoles_jstatics
        RETURN BasicUserRoles_jcls():f_instance

    
METHOD getRole_1(l_role) CLASS BasicUserRoles
   LOCAL l_roleVector, l_size, l_index, jvforN66696, l_userRole
        l_roleVector := ::getAll_0()
        l_size := l_roleVector:size_0()
        l_index := 0
        jvforN66696 := .T.
        DO WHILE IIF( jvforN66696, ( jvforN66696 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_userRole := l_roleVector:get_1( l_index )
            IF ( l_role:compareTo_1( l_userRole:toString_0() ) == 0 )
                RETURN l_userRole
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Unable to get role - Unknown Role" ) ) )

    
METHOD getAll_0() CLASS BasicUserRoles
        RETURN Self:f_roleVector



