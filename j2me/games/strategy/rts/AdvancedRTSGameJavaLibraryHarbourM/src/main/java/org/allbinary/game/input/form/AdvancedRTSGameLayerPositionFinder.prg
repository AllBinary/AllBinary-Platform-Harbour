// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS AdvancedRTSGameLayerPositionFinder INHERIT JObject
   MESSAGE initFields_AdvancedRTSGameLayerP_4195268d90 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AdvancedRTSGameLayerPositionFinder_0 METHOD jm2()
   METHOD getLayerInterface_1(l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS AdvancedRTSGameLayerPositionFinder_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvancedRTSGameLayerPositionFinder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvancedRTSGameLayerPositionFinder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvancedRTSGameLayerPositionFinder_jstatics
    ::f_instance := AdvancedRTSGameLayerPositionFinder():jinit_AdvancedRTSGameLayerPositionFinder_0()
   RETURN Self

METHOD jm1() CLASS AdvancedRTSGameLayerPositionFinder
   AdvancedRTSGameLayerPositionFinder_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvancedRTSGameLayerPositionFinder
   RETURN " LayerPositionFinderInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS AdvancedRTSGameLayerPositionFinder_jstatics
        RETURN AdvancedRTSGameLayerPositionFinder_jcls():f_instance

    
METHOD jm2() CLASS AdvancedRTSGameLayerPositionFinder
   ::JObject:jinit_JObject_0()
   ::initFields_AdvancedRTSGameLayerP_4195268d90()
   RETURN Self

    
METHOD getLayerInterface_1(l_geographicMapCellPosition) CLASS AdvancedRTSGameLayerPositionFinder
   LOCAL l_layerInterface
        l_layerInterface := DropCellPositionHistory_jcls():getInstance_0():getLayerInterface_1( l_geographicMapCellPosition )
        IF ( JR_Eq( l_layerInterface, AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER ) )
            l_layerInterface := WaypointCellPositionHistory_jcls():getInstance_0():getLayerInterface_1( l_geographicMapCellPosition )
        ENDIF
        RETURN l_layerInterface



