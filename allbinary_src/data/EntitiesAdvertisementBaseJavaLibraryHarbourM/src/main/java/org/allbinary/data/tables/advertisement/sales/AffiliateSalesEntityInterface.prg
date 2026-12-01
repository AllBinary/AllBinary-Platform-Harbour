// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.sales
#include "hbclass.ch"

CREATE CLASS AffiliateSalesEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AffiliateSalesEntityInterface_0 METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS AffiliateSalesEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AffiliateSalesEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AffiliateSalesEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AffiliateSalesEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AffiliateSalesEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AffiliateSalesEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS AffiliateSalesEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS AffiliateSalesEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS AffiliateSalesEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



