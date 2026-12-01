// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS TiledLayerUtil INHERIT JObject
   METHOD initFields_TiledLayerUtil()
   METHOD jinit_TiledLayerUtil_0()
   METHOD keepOnBorderdMapX_4(l_terrainTiledLayer, l_x, l_width, l_mapBorderBufferWidth)
   METHOD keepOnBorderdMapY_4(l_terrainTiledLayer, l_y, l_height, l_mapBorderBufferHeight)
   METHOD keepOnMapX_3(l_terrainTiledLayer, l_x, l_width)
   METHOD keepOnMapY_3(l_terrainTiledLayer, l_y, l_height)
ENDCLASS

CREATE CLASS TiledLayerUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TiledLayerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TiledLayerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TiledLayerUtil_jstatics
    ::f_instance := TiledLayerUtil():jinit_TiledLayerUtil_0()
   RETURN Self

METHOD initFields_TiledLayerUtil() CLASS TiledLayerUtil
   TiledLayerUtil_jcls()
   RETURN Self

METHOD jinit_TiledLayerUtil_0() CLASS TiledLayerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TiledLayerUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS TiledLayerUtil_jstatics
        RETURN TiledLayerUtil_jcls():f_instance

    
METHOD keepOnBorderdMapX_4(l_terrainTiledLayer, l_x, l_width, l_mapBorderBufferWidth) CLASS TiledLayerUtil
   LOCAL l_newX, l_maxRight
        l_newX := l_x
        l_maxRight := JR_I32( JR_I32( l_terrainTiledLayer:getWidth_0() - l_width ) - l_mapBorderBufferWidth )
        IF ( JR_I32( l_x + l_width ) > l_maxRight )
            l_newX := l_maxRight
        ENDIF
        IF ( l_x < l_mapBorderBufferWidth )
            l_newX := l_mapBorderBufferWidth
        ENDIF
        RETURN l_newX

    
METHOD keepOnBorderdMapY_4(l_terrainTiledLayer, l_y, l_height, l_mapBorderBufferHeight) CLASS TiledLayerUtil
   LOCAL l_newY, l_maxBottom
        l_newY := l_y
        l_maxBottom := JR_I32( JR_I32( l_terrainTiledLayer:getHeight_0() - l_height ) - l_mapBorderBufferHeight )
        IF ( JR_I32( l_y + l_height ) > l_maxBottom )
            l_newY := l_maxBottom
        ENDIF
        IF ( l_y < l_mapBorderBufferHeight )
            l_newY := l_mapBorderBufferHeight
        ENDIF
        RETURN l_newY

    
METHOD keepOnMapX_3(l_terrainTiledLayer, l_x, l_width) CLASS TiledLayerUtil
   LOCAL l_newX, l_maxRight
        l_newX := l_x
        l_maxRight := JR_I32( l_terrainTiledLayer:getWidth_0() - l_width )
        IF ( l_x >= l_maxRight )
            l_newX := l_maxRight
        ENDIF
        IF ( l_x < 0 )
            l_newX := 0
        ENDIF
        RETURN l_newX

    
METHOD keepOnMapY_3(l_terrainTiledLayer, l_y, l_height) CLASS TiledLayerUtil
   LOCAL l_newY, l_maxBottom
        l_newY := l_y
        l_maxBottom := JR_I32( l_terrainTiledLayer:getHeight_0() - l_height )
        IF ( l_y >= l_maxBottom )
            l_newY := l_maxBottom
        ENDIF
        IF ( l_y < 0 )
            l_newY := 0
        ENDIF
        RETURN l_newY



