// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.users
#include "hbclass.ch"

CREATE CLASS StoreFrontUsersStatistics INHERIT JObject
   VAR f_totalNumberOfUsers
   VAR f_totalUsersByRoleHashMap
   METHOD initFields_StoreFrontUsersStatistics()
   METHOD jifaces()
   METHOD jinit_StoreFrontUsersStatistics_1(l_storeFrontInterface)
   METHOD getNewTotal_1(l_userRole)
   METHOD getNumberOfUsers_0()
   METHOD getNumberOfUsersByRole_1(l_role)
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS StoreFrontUsersStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontUsersStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontUsersStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontUsersStatistics_jstatics
   RETURN Self

METHOD initFields_StoreFrontUsersStatistics() CLASS StoreFrontUsersStatistics
   StoreFrontUsersStatistics_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontUsersStatistics
   RETURN " StoreFrontUsersStatisticsInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreFrontUsersStatistics_1(l_storeFrontInterface) CLASS StoreFrontUsersStatistics
   LOCAL l_userEntityInterface, l_userVector, l_size, l_index, jvforN70033, l_userInterface, l_nextUserRole, l_currentNumberOfUsersForRole
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontUsersStatistics()
        Self:f_totalUsersByRoleHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_userEntityInterface := UserEntityFactory_jcls():getInstance_0()
        l_userVector := l_userEntityInterface:getCustomers_0()
        Self:f_totalNumberOfUsers := l_userVector:size_0()
        l_size := l_userVector:size_0()
        l_index := 0
        jvforN70033 := .T.
        DO WHILE IIF( jvforN70033, ( jvforN70033 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_userInterface := l_userVector:get_1( l_index )
            l_nextUserRole := l_userInterface:getRole_0()
            l_currentNumberOfUsersForRole := ::getNewTotal_1( l_nextUserRole )
            Self:f_totalUsersByRoleHashMap:put_2( l_nextUserRole, l_currentNumberOfUsersForRole )
        ENDDO
   RETURN Self

    
METHOD getNewTotal_1(l_userRole) CLASS StoreFrontUsersStatistics
   LOCAL l_numberOfUsersForRoleLong
        l_numberOfUsersForRoleLong := Self:f_totalUsersByRoleHashMap:get_1( l_userRole )
        IF ( l_numberOfUsersForRoleLong == NIL )
            l_numberOfUsersForRoleLong := 0
        ENDIF
        RETURN JR_I64( l_numberOfUsersForRoleLong:longValue_0() + 1 )

    
METHOD getNumberOfUsers_0() CLASS StoreFrontUsersStatistics
        RETURN Self:f_totalNumberOfUsers

    
METHOD getNumberOfUsersByRole_1(l_role) CLASS StoreFrontUsersStatistics
   LOCAL l_totalForRole
        l_totalForRole := Self:f_totalUsersByRoleHashMap:get_1( l_role )
        RETURN l_totalForRole

    
METHOD toHashMap_0() CLASS StoreFrontUsersStatistics
   LOCAL l_hashMap, l_setOfUserRoles, l_nextUserRole, l_userRoleArray, l_size, l_index, jvforN71057, l_totalForRole
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( StoreFrontUsersStatisticsData_jcls():getInstance_0():f_NUMBEROFUSERS, ::getNumberOfUsers_0():toString_0() )
        l_setOfUserRoles := Self:f_totalUsersByRoleHashMap:keySet_0()
        l_nextUserRole := NIL
        l_userRoleArray := l_setOfUserRoles:toArray_0()
        l_size := Len( l_userRoleArray )
        l_index := 0
        jvforN71057 := .T.
        DO WHILE IIF( jvforN71057, ( jvforN71057 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextUserRole := l_userRoleArray[ l_index + 1 ]
            l_totalForRole := Self:f_totalUsersByRoleHashMap:get_1( l_nextUserRole )
            l_hashMap:put_2( l_nextUserRole:toString_0(), l_totalForRole:toString_0() )
        ENDDO
        RETURN l_hashMap

    
METHOD toVector_0() CLASS StoreFrontUsersStatistics
        RETURN NIL

    
METHOD getKey_0() CLASS StoreFrontUsersStatistics
        RETURN NIL



