// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.users
#include "hbclass.ch"

CREATE CLASS StoreFrontUsersStatisticsData INHERIT JObject
   VAR f_NAME
   VAR f_NUMBEROFUSERS
   MESSAGE initFields_StoreFrontUsersStatisticsData METHOD jm1()
   MESSAGE jinit_StoreFrontUsersStatisticsData_0 METHOD jm2()
ENDCLASS

CREATE CLASS StoreFrontUsersStatisticsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontUsersStatisticsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontUsersStatisticsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontUsersStatisticsData_jstatics
    ::f_instance := StoreFrontUsersStatisticsData():jinit_StoreFrontUsersStatisticsData_0()
   RETURN Self

METHOD jm1() CLASS StoreFrontUsersStatisticsData
   StoreFrontUsersStatisticsData_jcls()
    ::f_NAME := e"STOREFRONT_USERS_STATISTICS_NAME"
    ::f_NUMBEROFUSERS := e"STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS"
   RETURN Self

    
METHOD jm2() CLASS StoreFrontUsersStatisticsData
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontUsersStatisticsData()
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontUsersStatisticsData_jstatics
        RETURN StoreFrontUsersStatisticsData_jcls():f_instance



