// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
#include "hbclass.ch"

CREATE CLASS MiniMapLayer INHERIT AllBinaryLayer
   VAR f_allBinaryTiledLayer
   VAR f_geographicMapCellPositionFactory
   VAR f_list
   VAR f_basicColorList
   VAR f_positionList
   VAR f_animationInterface
   METHOD initFields_MiniMapLayer()
   METHOD jifaces()
   METHOD jinit_MiniMapLayer_2(l_geographicMapInterface, l_viewPosition)
   METHOD init_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onRemoveGeographicMapCellPositionEvent_1(l_geographicMapCellPositionEvent)
   METHOD onGeographicMapCellPositionEvent_1(l_geographicMapCellPositionEvent)
   METHOD paintDots_1(l_graphics)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS MiniMapLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MiniMapLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MiniMapLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MiniMapLayer_jstatics
   RETURN Self

METHOD initFields_MiniMapLayer() CLASS MiniMapLayer
   MiniMapLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS MiniMapLayer
   RETURN " GeographicMapCellPositionEventListenerInterface " + ::AllBinaryLayer:jifaces()

    
METHOD jinit_MiniMapLayer_2(l_geographicMapInterface, l_viewPosition) CLASS MiniMapLayer
        ::AllBinaryLayer:jinit_AllBinaryLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():createXY_2( 0, l_viewPosition:getY_0() ), l_geographicMapInterface:getAllBinaryTiledLayer_0():getWidth_0(), l_geographicMapInterface:getAllBinaryTiledLayer_0():getHeight_0() ), l_viewPosition )
        ::initFields_MiniMapLayer()
        Self:f_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        Self:f_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        Self:f_animationInterface := CircleFilledAnimation():jinit_CircleFilledAnimation_3( Self:f_allBinaryTiledLayer:getCellWidth_0(), Self:f_allBinaryTiledLayer:getCellHeight_0(), BasicColorFactory_jcls():getInstance_0():f_WHITE )
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_basicColorList := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_positionList := BasicArrayListD():jinit_BasicArrayListD_0()
        GeographicMapCellPositionEventHandler_jcls():getInstance_0():addListener_1( Self )
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS MiniMapLayer
        Self:f_allBinaryTiledLayer:setPosition_3( Self:f_x, Self:f_y, Self:f_z )
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS MiniMapLayer
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onRemoveGeographicMapCellPositionEvent_1(l_geographicMapCellPositionEvent) CLASS MiniMapLayer
   LOCAL l_colorCompositeInterface, l_index
        l_colorCompositeInterface := l_geographicMapCellPositionEvent:getSource_0()
        l_index := Self:f_list:indexOf_1( l_colorCompositeInterface )
        IF ( l_index >= 0 )
            Self:f_list:removeAt_1( l_index )
            Self:f_basicColorList:removeAt_1( l_index )
            Self:f_positionList:removeAt_1( l_index )
        ENDIF
    RETURN NIL

    
METHOD onGeographicMapCellPositionEvent_1(l_geographicMapCellPositionEvent) CLASS MiniMapLayer
   LOCAL l_colorCompositeInterface, l_layerIndex, l_size, l_nextColorCompositeInterface, l_index, jvforN73847, l_geographicMapCellPosition, l_point, l_basicColor
        l_colorCompositeInterface := l_geographicMapCellPositionEvent:getSource_0()
        l_layerIndex := JR_I32( - ( 1 ) )
        l_size := Self:f_list:size_0()
        l_nextColorCompositeInterface := NIL
        l_index := 0
        jvforN73847 := .T.
        DO WHILE IIF( jvforN73847, ( jvforN73847 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextColorCompositeInterface := Self:f_list:get_1( l_index )
            IF ( JR_Eq( l_nextColorCompositeInterface, l_colorCompositeInterface ) )
                l_layerIndex := l_index
                EXIT
            ENDIF
        ENDDO
        l_geographicMapCellPosition := Self:f_geographicMapCellPositionFactory:getInstance_1( l_geographicMapCellPositionEvent:getGeographicMapCellPosition_0() )
        l_point := l_geographicMapCellPosition:getPoint_0()
        IF ( l_layerIndex == JR_I32( - ( 1 ) ) )
            Self:f_list:add_1( l_colorCompositeInterface )
            l_basicColor := l_colorCompositeInterface:getBasicColorP_0()
            Self:f_basicColorList:add_1( l_basicColor )
            Self:f_positionList:add_1( l_point )
            l_layerIndex := JR_I32( Self:f_basicColorList:size_0() - 1 )
        ELSE
            Self:f_positionList:set_2( l_layerIndex, l_point )
        ENDIF
    RETURN NIL

    
METHOD paintDots_1(l_graphics) CLASS MiniMapLayer
   LOCAL l_localPositionList, l_localBasicColorList, l_length, l_point, l_basicColor, l_index
        l_localPositionList := Self:f_positionList
        l_localBasicColorList := Self:f_basicColorList
        l_length := l_localPositionList:size_0()
        l_point := NIL
        l_basicColor := NIL
        l_index := l_length
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_point := l_localPositionList:get_1( l_index )
            l_basicColor := l_localBasicColorList:get_1( l_index )
            l_graphics:setColor_1( l_basicColor:intValue_0() )
            Self:f_animationInterface:setBasicColorP_1( l_basicColor )
            Self:f_animationInterface:paintXY_3( l_graphics, ( l_point:getX_0() + Self:f_x ), ( l_point:getY_0() + Self:f_y ) )
        ENDDO
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS MiniMapLayer
        Self:f_allBinaryTiledLayer:paint_1( l_graphics )
        ::paintDots_1( l_graphics )
    RETURN NIL



