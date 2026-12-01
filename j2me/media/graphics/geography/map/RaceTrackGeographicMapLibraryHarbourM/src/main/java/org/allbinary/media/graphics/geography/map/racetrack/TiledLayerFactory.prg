// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS TiledLayerFactory INHERIT JObject
   METHOD initFields_TiledLayerFactory()
   METHOD jinit_TiledLayerFactory_0()
   METHOD getInstance_1(l_raceTrackData)
   METHOD getMiniInstance_1(l_raceTrackData)
ENDCLASS

CREATE CLASS TiledLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TiledLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TiledLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TiledLayerFactory_jstatics
   RETURN Self

METHOD initFields_TiledLayerFactory() CLASS TiledLayerFactory
   TiledLayerFactory_jcls()
   RETURN Self

METHOD jinit_TiledLayerFactory_0() CLASS TiledLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TiledLayerFactory()
   RETURN Self

    
METHOD getInstance_1(l_raceTrackData) CLASS TiledLayerFactory
   LOCAL l_mapArray
        l_mapArray := l_raceTrackData:getMapArray_0()
        RETURN TiledLayer():jinit_TiledLayer_5( Len( l_mapArray[ 1 ] ), Len( l_mapArray ), l_raceTrackData:getTileSetImage_0(), l_raceTrackData:getCellWidth_0(), l_raceTrackData:getCellHeight_0() )

    
METHOD getMiniInstance_1(l_raceTrackData) CLASS TiledLayerFactory
   LOCAL l_mapArray
        l_mapArray := l_raceTrackData:getMapArray_0()
        RETURN TiledLayer():jinit_TiledLayer_5( Len( l_mapArray[ 1 ] ), Len( l_mapArray ), l_raceTrackData:getMiniTileSetImage_0(), l_raceTrackData:getMiniCellWidth_0(), l_raceTrackData:getMiniCellHeight_0() )



