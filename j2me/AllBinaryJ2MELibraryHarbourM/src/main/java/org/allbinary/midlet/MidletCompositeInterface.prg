// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS MidletCompositeInterface INHERIT JObject
   METHOD jinit_MidletCompositeInterface_0()
   METHOD setMidlet_1(l_midlet)
   METHOD getMidlet_0()
   METHOD getDisplayable_0()
ENDCLASS

CREATE CLASS MidletCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MidletCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MidletCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MidletCompositeInterface_jstatics
   RETURN Self

METHOD jinit_MidletCompositeInterface_0() CLASS MidletCompositeInterface
   RETURN Self

    
METHOD setMidlet_1(l_midlet) CLASS MidletCompositeInterface
   Break( JR_AbstractMethod( "setMidlet" ) )
   RETURN NIL

    
METHOD getMidlet_0() CLASS MidletCompositeInterface
   Break( JR_AbstractMethod( "getMidlet" ) )
   RETURN NIL

    
METHOD getDisplayable_0() CLASS MidletCompositeInterface
   Break( JR_AbstractMethod( "getDisplayable" ) )
   RETURN NIL



