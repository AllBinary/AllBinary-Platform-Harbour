// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS UserRoleB INHERIT UserRole
   METHOD initFields_UserRoleB()
   METHOD jinit_UserRoleB_2(l_aBasicUserRole, l_aUserFactoryInterface)
ENDCLASS

CREATE CLASS UserRoleB_jstatics
   VAR f_roleVector
   METHOD jclinit()
   METHOD getRole_1(l_role)
   METHOD getAll_0()
ENDCLASS

FUNCTION UserRoleB_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserRoleB_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserRoleB_jstatics
    ::f_roleVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD initFields_UserRoleB() CLASS UserRoleB
   UserRoleB_jcls()
   RETURN Self

    
METHOD jinit_UserRoleB_2(l_aBasicUserRole, l_aUserFactoryInterface) CLASS UserRoleB
        ::UserRole:jinit_UserRole_2( l_aBasicUserRole, l_aUserFactoryInterface )
        ::initFields_UserRoleB()
        UserRoleB_jcls():f_roleVector:add_1( Self )
   RETURN Self

    
METHOD getRole_1(l_role) CLASS UserRoleB_jstatics
   LOCAL l_roleVector, l_size, l_index, jvforN68740, l_userRole
        UserRoleFactory_jcls():getInstance_0()
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_role ) )
            l_roleVector := UserRoleB_jcls():getAll_0()
            l_size := l_roleVector:size_0()
            l_index := 0
            jvforN68740 := .T.
            DO WHILE IIF( jvforN68740, ( jvforN68740 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_userRole := l_roleVector:get_1( l_index )
                IF ( l_role:compareTo_1( l_userRole:toString_0() ) == 0 )
                    RETURN l_userRole
                ENDIF
            ENDDO
        ENDIF
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Unable to get role - Unknown Role = " + l_role ) ) ) )

    
METHOD getAll_0() CLASS UserRoleB_jstatics
        UserRoleFactory_jcls():getInstance_0()
        RETURN UserRoleB_jcls():f_roleVector



