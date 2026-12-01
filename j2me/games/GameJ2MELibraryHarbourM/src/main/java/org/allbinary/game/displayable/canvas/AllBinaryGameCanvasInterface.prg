// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS AllBinaryGameCanvasInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AllBinaryGameCanvasInterface_0 METHOD jm1()
   METHOD getLayerManager_0()
ENDCLASS

CREATE CLASS AllBinaryGameCanvasInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryGameCanvasInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryGameCanvasInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryGameCanvasInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AllBinaryGameCanvasInterface
   RETURN " DisplayableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AllBinaryGameCanvasInterface
   RETURN Self

    
METHOD getLayerManager_0() CLASS AllBinaryGameCanvasInterface
   Break( JR_AbstractMethod( "getLayerManager" ) )
   RETURN NIL



