// Generated Code Do Not Modify
// package org.allbinary.game.layer.drop
#include "hbclass.ch"

CREATE CLASS DropLayerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_DropLayerInterface_0()
   METHOD getDroppedLayer_0()
ENDCLASS

CREATE CLASS DropLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DropLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DropLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DropLayerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS DropLayerInterface
   RETURN " LayerInterface " + ::JObject:jifaces()

METHOD jinit_DropLayerInterface_0() CLASS DropLayerInterface
   RETURN Self

    
METHOD getDroppedLayer_0() CLASS DropLayerInterface
   Break( JR_AbstractMethod( "getDroppedLayer" ) )
   RETURN NIL



