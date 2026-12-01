// Generated Code Do Not Modify
// package org.allbinary.data.tables.context.module.storefronts
#include "hbclass.ch"

CREATE CLASS StoreFrontsEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_StoreFrontsEntityInterface_0()
   METHOD getStoreFrontInterface_1(l_name)
   METHOD getStoreFrontNames_0()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS StoreFrontsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreFrontsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_StoreFrontsEntityInterface_0() CLASS StoreFrontsEntityInterface
   RETURN Self

    
METHOD getStoreFrontInterface_1(l_name) CLASS StoreFrontsEntityInterface
   Break( JR_AbstractMethod( "getStoreFrontInterface" ) )
   RETURN NIL

    
METHOD getStoreFrontNames_0() CLASS StoreFrontsEntityInterface
   Break( JR_AbstractMethod( "getStoreFrontNames" ) )
   RETURN NIL

    
METHOD delete_1(l_value) CLASS StoreFrontsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS StoreFrontsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS StoreFrontsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



