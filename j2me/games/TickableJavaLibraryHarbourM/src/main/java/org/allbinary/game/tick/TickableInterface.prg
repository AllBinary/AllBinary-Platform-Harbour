// Generated Code Do Not Modify
// package org.allbinary.game.tick
#include "hbclass.ch"

CREATE CLASS TickableInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_TickableInterface_0()
   METHOD processTick_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS TickableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TickableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TickableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TickableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TickableInterface
   RETURN " NamedInterface " + ::JObject:jifaces()

METHOD jinit_TickableInterface_0() CLASS TickableInterface
   RETURN Self

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS TickableInterface
   Break( JR_AbstractMethod( "processTick" ) )
   RETURN NIL



