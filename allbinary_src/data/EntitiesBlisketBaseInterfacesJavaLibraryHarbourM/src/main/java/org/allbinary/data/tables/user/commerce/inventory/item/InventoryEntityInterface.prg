// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS InventoryEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_InventoryEntityInterface_0()
   METHOD getItem_1(l_id)
   METHOD getItems_1(l_storeFrontInterface)
   METHOD getWeight_1(l_id)
   METHOD deleteWhere_2(l_key, l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS InventoryEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS InventoryEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_InventoryEntityInterface_0() CLASS InventoryEntityInterface
   RETURN Self

    
METHOD getItem_1(l_id) CLASS InventoryEntityInterface
   Break( JR_AbstractMethod( "getItem" ) )
   RETURN NIL

    
METHOD getItems_1(l_storeFrontInterface) CLASS InventoryEntityInterface
   Break( JR_AbstractMethod( "getItems" ) )
   RETURN NIL

    
METHOD getWeight_1(l_id) CLASS InventoryEntityInterface
   Break( JR_AbstractMethod( "getWeight" ) )
   RETURN NIL

    
METHOD deleteWhere_2(l_key, l_value) CLASS InventoryEntityInterface
   Break( JR_AbstractMethod( "deleteWhere" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS InventoryEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS InventoryEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



