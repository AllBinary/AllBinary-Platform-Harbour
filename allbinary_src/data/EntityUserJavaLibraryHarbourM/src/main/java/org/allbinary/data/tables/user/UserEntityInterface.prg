// Generated Code Do Not Modify
// package org.allbinary.data.tables.user
#include "hbclass.ch"

CREATE CLASS UserEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_UserEntityInterface_0()
   METHOD getAdministrators_0()
   METHOD getStoreManagers_1(l_storeFrontInterface)
   METHOD getCustomers_0()
   METHOD getUsersWithRole_1(l_userRole)
   METHOD getUsers_1(l_storeFrontInterface)
   METHOD getUser_1(l_userName)
   METHOD login_2(l_userName, l_password)
   METHOD deleteWhere_2(l_key, l_value)
   METHOD insert_1(l_values)
   METHOD update_2(l_userName, l_updatedValues)
ENDCLASS

CREATE CLASS UserEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS UserEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_UserEntityInterface_0() CLASS UserEntityInterface
   RETURN Self

    
METHOD getAdministrators_0() CLASS UserEntityInterface
   Break( JR_AbstractMethod( "getAdministrators" ) )
   RETURN NIL

    
METHOD getStoreManagers_1(l_storeFrontInterface) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "getStoreManagers" ) )
   RETURN NIL

    
METHOD getCustomers_0() CLASS UserEntityInterface
   Break( JR_AbstractMethod( "getCustomers" ) )
   RETURN NIL

    
METHOD getUsersWithRole_1(l_userRole) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "getUsersWithRole" ) )
   RETURN NIL

    
METHOD getUsers_1(l_storeFrontInterface) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "getUsers" ) )
   RETURN NIL

    
METHOD getUser_1(l_userName) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "getUser" ) )
   RETURN NIL

    
METHOD login_2(l_userName, l_password) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "login" ) )
   RETURN NIL

    
METHOD deleteWhere_2(l_key, l_value) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "deleteWhere" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_2(l_userName, l_updatedValues) CLASS UserEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



