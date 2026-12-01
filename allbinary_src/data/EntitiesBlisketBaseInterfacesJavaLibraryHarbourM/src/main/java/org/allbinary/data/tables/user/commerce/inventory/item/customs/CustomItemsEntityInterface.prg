// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.customs
#include "hbclass.ch"

CREATE CLASS CustomItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CustomItemsEntityInterface_0()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS CustomItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CustomItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_CustomItemsEntityInterface_0() CLASS CustomItemsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS CustomItemsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS CustomItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS CustomItemsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



