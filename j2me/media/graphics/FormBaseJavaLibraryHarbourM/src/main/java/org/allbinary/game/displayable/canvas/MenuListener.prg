// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS MenuListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_MenuListener_0()
   METHOD open_0()
   METHOD close_0()
ENDCLASS

CREATE CLASS MenuListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MenuListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MenuListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MenuListener_jstatics
   RETURN Self

METHOD jifaces() CLASS MenuListener
   RETURN " GameKeyEventSourceInterface " + ::JObject:jifaces()

METHOD jinit_MenuListener_0() CLASS MenuListener
   RETURN Self

    
METHOD open_0() CLASS MenuListener
   Break( JR_AbstractMethod( "open" ) )
   RETURN NIL

    
METHOD close_0() CLASS MenuListener
   Break( JR_AbstractMethod( "close" ) )
   RETURN NIL



