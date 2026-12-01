// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS NullRTSGameLayerPositionFinder INHERIT JObject
   MESSAGE initFields_NullRTSGameLayerPositionFinder METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NullRTSGameLayerPositionFinder_0 METHOD jm2()
   METHOD getLayerInterface_1(l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS NullRTSGameLayerPositionFinder_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullRTSGameLayerPositionFinder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRTSGameLayerPositionFinder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRTSGameLayerPositionFinder_jstatics
    ::f_instance := NullRTSGameLayerPositionFinder():jinit_NullRTSGameLayerPositionFinder_0()
   RETURN Self

METHOD jm1() CLASS NullRTSGameLayerPositionFinder
   NullRTSGameLayerPositionFinder_jcls()
   RETURN Self

METHOD jifaces() CLASS NullRTSGameLayerPositionFinder
   RETURN " LayerPositionFinderInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS NullRTSGameLayerPositionFinder_jstatics
        RETURN NullRTSGameLayerPositionFinder_jcls():f_instance

    
METHOD jm2() CLASS NullRTSGameLayerPositionFinder
   ::JObject:jinit_JObject_0()
   ::initFields_NullRTSGameLayerPositionFinder()
   RETURN Self

    
METHOD getLayerInterface_1(l_geographicMapCellPosition) CLASS NullRTSGameLayerPositionFinder
   LOCAL l_layerInterface
        l_layerInterface := DropCellPositionHistory_jcls():getInstance_0():getLayerInterface_1( l_geographicMapCellPosition )
        RETURN l_layerInterface



