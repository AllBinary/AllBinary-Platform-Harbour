// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS Bundle INHERIT JObject
   METHOD jinit_Bundle_0()
   METHOD getSymbolicName_0()
   METHOD start_0()
   METHOD start_1(l_options)
ENDCLASS

CREATE CLASS Bundle_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Bundle_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Bundle_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Bundle_jstatics
   RETURN Self

METHOD jinit_Bundle_0() CLASS Bundle
   RETURN Self

    
METHOD getSymbolicName_0() CLASS Bundle
   Break( JR_AbstractMethod( "getSymbolicName" ) )
   RETURN NIL

    
METHOD start_0() CLASS Bundle
   Break( JR_AbstractMethod( "start" ) )
   RETURN NIL

    
METHOD start_1(l_options) CLASS Bundle
   Break( JR_AbstractMethod( "start" ) )
   RETURN NIL



