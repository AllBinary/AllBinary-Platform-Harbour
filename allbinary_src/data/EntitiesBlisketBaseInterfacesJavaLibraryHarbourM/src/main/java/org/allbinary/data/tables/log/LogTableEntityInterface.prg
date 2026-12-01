// Generated Code Do Not Modify
// package org.allbinary.data.tables.log
#include "hbclass.ch"

CREATE CLASS LogTableEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_LogTableEntityInterface_0()
   METHOD deleteWhere_2(l_key, l_value)
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS LogTableEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogTableEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogTableEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogTableEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS LogTableEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_LogTableEntityInterface_0() CLASS LogTableEntityInterface
   RETURN Self

    
METHOD deleteWhere_2(l_key, l_value) CLASS LogTableEntityInterface
   Break( JR_AbstractMethod( "deleteWhere" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS LogTableEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL



