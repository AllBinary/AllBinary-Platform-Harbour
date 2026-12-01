// Generated Code Do Not Modify
// package org.allbinary.game.view
#include "hbclass.ch"

CREATE CLASS TileLayerPositionIntoViewPosition INHERIT ViewPosition
   VAR f_tiledLayer
   MESSAGE initFields_TileLayerPositionIntoViewPosition METHOD jm1()
   MESSAGE jinit_TileLayerPositionIntoViewPosition_0 METHOD jm2()
   METHOD getX_0()
   METHOD getY_0()
   METHOD getZ_0()
   METHOD setTiledLayer_1(l_tiledLayer)
ENDCLASS

CREATE CLASS TileLayerPositionIntoViewPosition_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TileLayerPositionIntoViewPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TileLayerPositionIntoViewPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TileLayerPositionIntoViewPosition_jstatics
   RETURN Self

METHOD jm1() CLASS TileLayerPositionIntoViewPosition
   TileLayerPositionIntoViewPosition_jcls()
    ::f_tiledLayer := NullLayer_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS TileLayerPositionIntoViewPosition
        ::ViewPosition:jinit_ViewPosition_3( 0, 0, 0 )
        ::initFields_TileLayerPositionIntoViewPosition()
   RETURN Self

    
METHOD getX_0() CLASS TileLayerPositionIntoViewPosition
        RETURN ( ::ViewPosition:getX_0() - Self:f_tiledLayer:getXP_0() )

    
METHOD getY_0() CLASS TileLayerPositionIntoViewPosition
        RETURN ( ::ViewPosition:getY_0() - Self:f_tiledLayer:getYP_0() )

    
METHOD getZ_0() CLASS TileLayerPositionIntoViewPosition
        RETURN ( ::ViewPosition:getZ_0() - Self:f_tiledLayer:getZP_0() )

    
METHOD setTiledLayer_1(l_tiledLayer) CLASS TileLayerPositionIntoViewPosition
        Self:f_tiledLayer := l_tiledLayer
    RETURN NIL



