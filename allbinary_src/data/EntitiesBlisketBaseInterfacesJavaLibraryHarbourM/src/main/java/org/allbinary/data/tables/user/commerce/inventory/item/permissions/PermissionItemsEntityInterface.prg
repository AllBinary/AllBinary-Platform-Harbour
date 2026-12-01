// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.permissions
#include "hbclass.ch"

CREATE CLASS PermissionItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_PermissionItemsEntityInterface_0 METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS PermissionItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PermissionItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PermissionItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PermissionItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PermissionItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS PermissionItemsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS PermissionItemsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS PermissionItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS PermissionItemsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



