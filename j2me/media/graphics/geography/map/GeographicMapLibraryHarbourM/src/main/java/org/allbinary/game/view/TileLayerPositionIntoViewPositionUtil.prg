// Generated Code Do Not Modify
// package org.allbinary.game.view
#include "hbclass.ch"

CREATE CLASS TileLayerPositionIntoViewPositionUtil INHERIT JObject
   MESSAGE initFields_TileLayerPositionInto_bf2bc5f82b METHOD jm1()
   MESSAGE jinit_TileLayerPositionIntoViewP_d572cc9043 METHOD jm2()
ENDCLASS

CREATE CLASS TileLayerPositionIntoViewPositionUtil_jstatics
   METHOD jclinit()
   METHOD init_2(l_gameCanvasInterface, l_viewPosition)
ENDCLASS

FUNCTION TileLayerPositionIntoViewPositionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TileLayerPositionIntoViewPositionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TileLayerPositionIntoViewPositionUtil_jstatics
   RETURN Self

METHOD jm1() CLASS TileLayerPositionIntoViewPositionUtil
   TileLayerPositionIntoViewPositionUtil_jcls()
   RETURN Self

METHOD jm2() CLASS TileLayerPositionIntoViewPositionUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TileLayerPositionInto_bf2bc5f82b()
   RETURN Self

    
METHOD init_2(l_gameCanvasInterface, l_viewPosition) CLASS TileLayerPositionIntoViewPositionUtil_jstatics
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface, l_tiledLayer
        l_geographicMapCompositeInterface := l_gameCanvasInterface:getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_viewPosition:setTiledLayer_1( l_tiledLayer )
    RETURN NIL



