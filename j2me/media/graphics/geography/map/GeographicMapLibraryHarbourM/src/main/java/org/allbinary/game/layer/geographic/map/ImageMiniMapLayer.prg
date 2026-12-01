// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
#include "hbclass.ch"

CREATE CLASS ImageMiniMapLayer INHERIT MiniMapLayer
   VAR f_image
   VAR f_anchor INIT 0
   METHOD initFields_ImageMiniMapLayer()
   METHOD jinit_ImageMiniMapLayer_2(l_geographicMapInterface, l_viewPosition)
   METHOD init_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS ImageMiniMapLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageMiniMapLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageMiniMapLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageMiniMapLayer_jstatics
   RETURN Self

METHOD initFields_ImageMiniMapLayer() CLASS ImageMiniMapLayer
   ImageMiniMapLayer_jcls()
    ::f_image := NullImage_jcls():f_NULL_IMAGE
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_ImageMiniMapLayer_2(l_geographicMapInterface, l_viewPosition) CLASS ImageMiniMapLayer
        ::MiniMapLayer:jinit_MiniMapLayer_2( l_geographicMapInterface, l_viewPosition )
        ::initFields_ImageMiniMapLayer()
   RETURN Self

    
METHOD init_0() CLASS ImageMiniMapLayer
   LOCAL l_aWidth, l_aHeight
        l_aWidth := Self:f_allBinaryTiledLayer:getWidth_0()
        l_aHeight := Self:f_allBinaryTiledLayer:getHeight_0()
        Self:f_image := PaintableToImageUtil_jcls():getImage_3( Self:f_allBinaryTiledLayer, l_aWidth, l_aHeight )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS ImageMiniMapLayer
        l_graphics:drawImage_4( Self:f_image, Self:f_x, Self:f_y, Self:f_anchor )
        ::paintDots_1( l_graphics )
    RETURN NIL



