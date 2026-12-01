// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS LayerPositionFinderInterface INHERIT JObject
   MESSAGE jinit_LayerPositionFinderInterface_0 METHOD jm1()
   METHOD getLayerInterface_1(l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS LayerPositionFinderInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerPositionFinderInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerPositionFinderInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerPositionFinderInterface_jstatics
   RETURN Self

METHOD jm1() CLASS LayerPositionFinderInterface
   RETURN Self

    
METHOD getLayerInterface_1(l_geographicMapCellPosition) CLASS LayerPositionFinderInterface
   Break( JR_AbstractMethod( "getLayerInterface" ) )
   RETURN NIL



