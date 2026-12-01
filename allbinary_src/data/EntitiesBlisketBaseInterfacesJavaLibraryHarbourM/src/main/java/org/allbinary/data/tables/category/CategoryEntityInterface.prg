// Generated Code Do Not Modify
// package org.allbinary.data.tables.category
#include "hbclass.ch"

CREATE CLASS CategoryEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CategoryEntityInterface_0()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS CategoryEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CategoryEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_CategoryEntityInterface_0() CLASS CategoryEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS CategoryEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS CategoryEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS CategoryEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



