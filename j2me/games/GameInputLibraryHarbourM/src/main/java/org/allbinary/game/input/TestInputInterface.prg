// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS TestInputInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_TestInputInterface_0()
   METHOD up_0()
   METHOD down_0()
   METHOD left_0()
   METHOD right_0()
   METHOD strafeLeft_0()
   METHOD strafeRight_0()
ENDCLASS

CREATE CLASS TestInputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestInputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestInputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestInputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TestInputInterface
   RETURN " PaintableInterface " + ::JObject:jifaces()

METHOD jinit_TestInputInterface_0() CLASS TestInputInterface
   RETURN Self

    
METHOD up_0() CLASS TestInputInterface
   Break( JR_AbstractMethod( "up" ) )
   RETURN NIL

    
METHOD down_0() CLASS TestInputInterface
   Break( JR_AbstractMethod( "down" ) )
   RETURN NIL

    
METHOD left_0() CLASS TestInputInterface
   Break( JR_AbstractMethod( "left" ) )
   RETURN NIL

    
METHOD right_0() CLASS TestInputInterface
   Break( JR_AbstractMethod( "right" ) )
   RETURN NIL

    
METHOD strafeLeft_0() CLASS TestInputInterface
   Break( JR_AbstractMethod( "strafeLeft" ) )
   RETURN NIL

    
METHOD strafeRight_0() CLASS TestInputInterface
   Break( JR_AbstractMethod( "strafeRight" ) )
   RETURN NIL



