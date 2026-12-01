// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS BasicGeographicMapFactory INHERIT JObject
   METHOD initFields_BasicGeographicMapFactory()
   METHOD jinit_BasicGeographicMapFactory_0()
   METHOD getInstance_5(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory)
ENDCLASS

CREATE CLASS BasicGeographicMapFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGeographicMapFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGeographicMapFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGeographicMapFactory_jstatics
   RETURN Self

METHOD initFields_BasicGeographicMapFactory() CLASS BasicGeographicMapFactory
   BasicGeographicMapFactory_jcls()
   RETURN Self

METHOD jinit_BasicGeographicMapFactory_0() CLASS BasicGeographicMapFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGeographicMapFactory()
   RETURN Self

    
METHOD getInstance_5(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory) CLASS BasicGeographicMapFactory
        RETURN BasicGeographicMap():jinit_BasicGeographicMap_9( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( JR_I32( JR_I32( l_raceTrackInfo:getId_0():intValue_0() + 100 ) + 1 ) ), l_raceTrackInfo:getName_0(), l_raceTrackData:getCellTypeIdToGeographicMapCellTypeArray_0(), l_tiledLayerFactoryInterface:getMiniInstance_1( l_raceTrackData ), BasicColorFactory_jcls():getInstance_0():f_CLEAR_COLOR, BasicColorFactory_jcls():getInstance_0():f_CLEAR_COLOR, l_geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory():jinit_GeographicMapCellPositionBaseFactory_0(), l_geographicMapCellTypeFactory )



