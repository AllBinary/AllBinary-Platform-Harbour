// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.special
#include "hbclass.ch"

CREATE CLASS SpecialItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_SpecialItemsEntityInterface_0()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS SpecialItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS SpecialItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_SpecialItemsEntityInterface_0() CLASS SpecialItemsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS SpecialItemsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS SpecialItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS SpecialItemsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



