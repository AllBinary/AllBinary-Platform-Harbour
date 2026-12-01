// Generated Code Do Not Modify
// package org.allbinary.game.view
#include "hbclass.ch"

CREATE CLASS StaticTileLayerIntoPositionViewPosition INHERIT ViewPosition
   MESSAGE initFields_StaticTileLayerIntoPo_6042bc34fb METHOD jm1()
   MESSAGE jinit_StaticTileLayerIntoPositio_870bd8ab53 METHOD jm2()
   METHOD getX_0()
   METHOD getY_0()
   METHOD getZ_0()
ENDCLASS

CREATE CLASS StaticTileLayerIntoPositionViewPosition_jstatics
   VAR f_tiledLayer
   VAR f_layer
   METHOD jclinit()
   MESSAGE setTiledLayer_1 METHOD jm1(l_tiledLayer)
ENDCLASS

FUNCTION StaticTileLayerIntoPositionViewPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticTileLayerIntoPositionViewPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticTileLayerIntoPositionViewPosition_jstatics
    ::f_tiledLayer := NullLayer_jcls():getInstance_0()
    ::f_layer := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
   RETURN Self

METHOD jm1() CLASS StaticTileLayerIntoPositionViewPosition
   StaticTileLayerIntoPositionViewPosition_jcls()
   RETURN Self

    
METHOD jm2() CLASS StaticTileLayerIntoPositionViewPosition
        ::ViewPosition:jinit_ViewPosition_3( 0, 0, 0 )
        ::initFields_StaticTileLayerIntoPo_6042bc34fb()
   RETURN Self

    
METHOD getX_0() CLASS StaticTileLayerIntoPositionViewPosition
        RETURN ( ::ViewPosition:getX_0() - StaticTileLayerIntoPositionViewPosition_jcls():f_tiledLayer:getXP_0() )

    
METHOD getY_0() CLASS StaticTileLayerIntoPositionViewPosition
        RETURN ( ::ViewPosition:getY_0() - StaticTileLayerIntoPositionViewPosition_jcls():f_tiledLayer:getYP_0() )

    
METHOD getZ_0() CLASS StaticTileLayerIntoPositionViewPosition
        RETURN ( ::ViewPosition:getZ_0() - StaticTileLayerIntoPositionViewPosition_jcls():f_tiledLayer:getZP_0() )

    
METHOD jm1(l_tiledLayer) CLASS StaticTileLayerIntoPositionViewPosition_jstatics
        StaticTileLayerIntoPositionViewPosition_jcls():f_tiledLayer := l_tiledLayer
    RETURN NIL



