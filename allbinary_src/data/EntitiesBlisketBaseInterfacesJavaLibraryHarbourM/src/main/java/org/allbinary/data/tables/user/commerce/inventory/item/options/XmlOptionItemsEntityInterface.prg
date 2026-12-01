// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.options
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_XmlOptionItemsEntityInterface_0 METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS XmlOptionItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS XmlOptionItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS XmlOptionItemsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS XmlOptionItemsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS XmlOptionItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS XmlOptionItemsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



