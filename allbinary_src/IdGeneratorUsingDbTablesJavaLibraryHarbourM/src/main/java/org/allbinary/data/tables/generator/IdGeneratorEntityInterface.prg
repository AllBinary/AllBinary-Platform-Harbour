// Generated Code Do Not Modify
// package org.allbinary.data.tables.generator
#include "hbclass.ch"

CREATE CLASS IdGeneratorEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_IdGeneratorEntityInterface_0()
   METHOD get_1(l_name)
   METHOD deleteWhere_2(l_key, l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS IdGeneratorEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IdGeneratorEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IdGeneratorEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IdGeneratorEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS IdGeneratorEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_IdGeneratorEntityInterface_0() CLASS IdGeneratorEntityInterface
   RETURN Self

    
METHOD get_1(l_name) CLASS IdGeneratorEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD deleteWhere_2(l_key, l_value) CLASS IdGeneratorEntityInterface
   Break( JR_AbstractMethod( "deleteWhere" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS IdGeneratorEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS IdGeneratorEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



