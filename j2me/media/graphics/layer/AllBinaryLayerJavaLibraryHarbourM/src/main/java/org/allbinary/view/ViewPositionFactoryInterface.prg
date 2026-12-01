// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS ViewPositionFactoryInterface INHERIT JObject
   MESSAGE jinit_ViewPositionFactoryInterface_0 METHOD jm1()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS ViewPositionFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewPositionFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewPositionFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewPositionFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ViewPositionFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS ViewPositionFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



