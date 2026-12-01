// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LayerPlacementInterface INHERIT JObject
   METHOD jinit_LayerPlacementInterface_0()
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD getLayerType_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS LayerPlacementInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerPlacementInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerPlacementInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerPlacementInterface_jstatics
   RETURN Self

METHOD jinit_LayerPlacementInterface_0() CLASS LayerPlacementInterface
   RETURN Self

    
METHOD getWidth_0() CLASS LayerPlacementInterface
   Break( JR_AbstractMethod( "getWidth" ) )
   RETURN NIL

    
METHOD getHeight_0() CLASS LayerPlacementInterface
   Break( JR_AbstractMethod( "getHeight" ) )
   RETURN NIL

    
METHOD getLayerType_0() CLASS LayerPlacementInterface
   Break( JR_AbstractMethod( "getLayerType" ) )
   RETURN NIL

    
METHOD getInstance_0() CLASS LayerPlacementInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



