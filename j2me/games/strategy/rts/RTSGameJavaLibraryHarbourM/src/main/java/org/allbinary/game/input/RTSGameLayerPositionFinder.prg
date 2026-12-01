// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSGameLayerPositionFinder INHERIT JObject
   MESSAGE initFields_RTSGameLayerPositionFinder METHOD jm1()
   METHOD jifaces()
   METHOD jinit_RTSGameLayerPositionFinder_0()
   METHOD getLayerInterface_1(l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS RTSGameLayerPositionFinder_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSGameLayerPositionFinder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSGameLayerPositionFinder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSGameLayerPositionFinder_jstatics
    ::f_instance := RTSGameLayerPositionFinder():jinit_RTSGameLayerPositionFinder_0()
   RETURN Self

METHOD jm1() CLASS RTSGameLayerPositionFinder
   RTSGameLayerPositionFinder_jcls()
   RETURN Self

METHOD jifaces() CLASS RTSGameLayerPositionFinder
   RETURN " LayerPositionFinderInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS RTSGameLayerPositionFinder_jstatics
        RETURN RTSGameLayerPositionFinder_jcls():f_instance

    
METHOD jinit_RTSGameLayerPositionFinder_0() CLASS RTSGameLayerPositionFinder
   ::JObject:jinit_JObject_0()
   ::initFields_RTSGameLayerPositionFinder()
   RETURN Self

    
METHOD getLayerInterface_1(l_geographicMapCellPosition) CLASS RTSGameLayerPositionFinder
        RETURN DropCellPositionHistory_jcls():getInstance_0():getLayerInterface_1( l_geographicMapCellPosition )



