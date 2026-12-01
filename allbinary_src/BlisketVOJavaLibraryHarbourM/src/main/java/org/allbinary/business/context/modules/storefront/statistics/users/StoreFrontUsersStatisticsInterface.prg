// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.users
#include "hbclass.ch"

CREATE CLASS StoreFrontUsersStatisticsInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_StoreFrontUsersStatisticsInterface_0 METHOD jm1()
   METHOD getNumberOfUsers_0()
   METHOD getNumberOfUsersByRole_1(l_role)
ENDCLASS

CREATE CLASS StoreFrontUsersStatisticsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontUsersStatisticsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontUsersStatisticsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontUsersStatisticsInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreFrontUsersStatisticsInterface
   RETURN " TableMappingInterface " + ::JObject:jifaces()

METHOD jm1() CLASS StoreFrontUsersStatisticsInterface
   RETURN Self

    
METHOD getNumberOfUsers_0() CLASS StoreFrontUsersStatisticsInterface
   Break( JR_AbstractMethod( "getNumberOfUsers" ) )
   RETURN NIL

    
METHOD getNumberOfUsersByRole_1(l_role) CLASS StoreFrontUsersStatisticsInterface
   Break( JR_AbstractMethod( "getNumberOfUsersByRole" ) )
   RETURN NIL



