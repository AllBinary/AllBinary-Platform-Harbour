// Generated Code Do Not Modify
// package org.allbinary.data.tables
#include "hbclass.ch"

CREATE CLASS BasicDataTableInterface INHERIT JObject
   METHOD jinit_BasicDataTableInterface_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS BasicDataTableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicDataTableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicDataTableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicDataTableInterface_jstatics
   RETURN Self

METHOD jinit_BasicDataTableInterface_0() CLASS BasicDataTableInterface
   RETURN Self

    
METHOD createTable_0() CLASS BasicDataTableInterface
   Break( JR_AbstractMethod( "createTable" ) )
   RETURN NIL

    
METHOD dropTable_0() CLASS BasicDataTableInterface
   Break( JR_AbstractMethod( "dropTable" ) )
   RETURN NIL



