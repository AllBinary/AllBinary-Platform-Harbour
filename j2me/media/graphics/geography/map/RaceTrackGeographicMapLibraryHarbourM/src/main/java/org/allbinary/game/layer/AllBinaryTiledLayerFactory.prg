// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryTiledLayerFactory INHERIT JObject
   MESSAGE initFields_AllBinaryTiledLayerFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_AllBinaryTiledLayerFactory_0()
   METHOD getInstance_2(l_raceTrackInfo, l_raceTrackData)
   METHOD getMiniInstance_1(l_raceTrackData)
ENDCLASS

CREATE CLASS AllBinaryTiledLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryTiledLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryTiledLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryTiledLayerFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryTiledLayerFactory
   AllBinaryTiledLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AllBinaryTiledLayerFactory
   RETURN " AllBinaryTiledLayerFactoryInterface " + ::JObject:jifaces()

METHOD jinit_AllBinaryTiledLayerFactory_0() CLASS AllBinaryTiledLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryTiledLayerFactory()
   RETURN Self

    
METHOD getInstance_2(l_raceTrackInfo, l_raceTrackData) CLASS AllBinaryTiledLayerFactory
   LOCAL l_allbinaryTiledLayer, l_tiledLayer
        l_allbinaryTiledLayer := NIL
        l_tiledLayer := TiledLayerFactory():jinit_TiledLayerFactory_0():getInstance_1( l_raceTrackData )
        l_allbinaryTiledLayer := AllBinaryJ2METiledLayer():jinit_AllBinaryJ2METiledLayer_4( l_raceTrackData:getId_0(), l_tiledLayer, l_raceTrackData:getMapArray_0(), BasicColorFactory_jcls():getInstance_0():f_RED:intValue_0() )
        l_allbinaryTiledLayer:setCells_1( l_raceTrackData:getMapArray_0() )
        RETURN l_allbinaryTiledLayer

    
METHOD getMiniInstance_1(l_raceTrackData) CLASS AllBinaryTiledLayerFactory
   LOCAL l_smallIntegerSingletonFactory, l_tiledLayer, l_allbinaryTiledLayer
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_tiledLayer := TiledLayerFactory():jinit_TiledLayerFactory_0():getMiniInstance_1( l_raceTrackData )
        l_allbinaryTiledLayer := AllBinaryJ2METiledLayer():jinit_AllBinaryJ2METiledLayer_4( l_smallIntegerSingletonFactory:getAt_1( JR_I32( JR_I32( l_raceTrackData:getId_0():intValue_0() + 100 ) + 1 ) ), l_tiledLayer, l_raceTrackData:getMapArray_0(), BasicColorFactory_jcls():getInstance_0():f_RED:intValue_0() )
        l_allbinaryTiledLayer:setCells_1( l_raceTrackData:getMapArray_0() )
        RETURN l_allbinaryTiledLayer



