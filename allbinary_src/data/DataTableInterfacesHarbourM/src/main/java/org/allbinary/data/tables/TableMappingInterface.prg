// Generated Code Do Not Modify
// package org.allbinary.data.tables
#include "hbclass.ch"

CREATE CLASS TableMappingInterface INHERIT JObject
   METHOD jinit_TableMappingInterface_0()
   METHOD getKey_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
ENDCLASS

CREATE CLASS TableMappingInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TableMappingInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TableMappingInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TableMappingInterface_jstatics
   RETURN Self

METHOD jinit_TableMappingInterface_0() CLASS TableMappingInterface
   RETURN Self

    
METHOD getKey_0() CLASS TableMappingInterface
   Break( JR_AbstractMethod( "getKey" ) )
   RETURN NIL

    
METHOD toVector_0() CLASS TableMappingInterface
   Break( JR_AbstractMethod( "toVector" ) )
   RETURN NIL

    
METHOD toHashMap_0() CLASS TableMappingInterface
   Break( JR_AbstractMethod( "toHashMap" ) )
   RETURN NIL



