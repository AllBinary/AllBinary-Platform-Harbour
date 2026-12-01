// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.options
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_BasicOptionItemsEntityInterface_0 METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS BasicOptionItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS BasicOptionItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS BasicOptionItemsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS BasicOptionItemsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS BasicOptionItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS BasicOptionItemsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



