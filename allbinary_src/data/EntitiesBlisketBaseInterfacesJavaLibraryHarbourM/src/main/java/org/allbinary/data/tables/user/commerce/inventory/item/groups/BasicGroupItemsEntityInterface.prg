// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.groups
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_BasicGroupItemsEntityInterface_0 METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS BasicGroupItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS BasicGroupItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS BasicGroupItemsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS BasicGroupItemsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS BasicGroupItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS BasicGroupItemsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



