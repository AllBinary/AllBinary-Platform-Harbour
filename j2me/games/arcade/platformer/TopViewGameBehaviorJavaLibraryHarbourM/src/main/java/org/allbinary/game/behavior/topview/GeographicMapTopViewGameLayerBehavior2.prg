// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS GeographicMapTopViewGameLayerBehavior2 INHERIT GeographicMapTopViewLayerBehavior
   VAR f_gravityUtil
   VAR f_geographicMapBehavior
   VAR f_autoStepBlocks INIT .F.
   VAR f_offsetY INIT 0
   VAR f_previousGeographicMapCellPosition
   MESSAGE initFields_GeographicMapTopViewG_208b7059a7 METHOD jm1()
   MESSAGE jinit_GeographicMapTopViewGameLa_3d649a1154 METHOD jm2(l_maxGravityActionIndex, l_autoStepBlocks, l_offsetY)
   METHOD gravity_4(l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition)
   METHOD getPositionTopLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
   METHOD getPositionTopRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
   METHOD getPositionBottomLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
   METHOD getPositionBottomRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
   METHOD getLeftPosition_2(l_geographicMapInterfaceArray, l_layer)
   METHOD getRightPosition_2(l_geographicMapInterfaceArray, l_layer)
   MESSAGE getGeographicMapCellPositionIfNo_60fa03eab5 METHOD jm3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y)
   MESSAGE getGeographicMapCellPositionIfNo_02b6ff011f METHOD jm4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer)
   METHOD moveAndLand_7(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y)
   METHOD move_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y)
   METHOD left_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer)
   METHOD right_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer)
ENDCLASS

CREATE CLASS GeographicMapTopViewGameLayerBehavior2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapTopViewGameLayerBehavior2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapTopViewGameLayerBehavior2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapTopViewGameLayerBehavior2_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapTopViewGameLayerBehavior2
   GeographicMapTopViewGameLayerBehavior2_jcls()
    ::f_gravityUtil := GravityUtil_jcls():getInstance_0()
    ::f_geographicMapBehavior := MultiGeographicMapBehavior():jinit_MultiGeographicMapBehavior_0()
    ::f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
   RETURN Self

    
METHOD jm2(l_maxGravityActionIndex, l_autoStepBlocks, l_offsetY) CLASS GeographicMapTopViewGameLayerBehavior2
        ::GeographicMapTopViewLayerBehavior:jinit_GeographicMapTopViewLayerBehavior_1( l_maxGravityActionIndex )
        ::initFields_GeographicMapTopViewG_208b7059a7()
        Self:f_autoStepBlocks := l_autoStepBlocks
        Self:f_offsetY := l_offsetY
   RETURN Self

    
METHOD gravity_4(l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_hasSolidBlock
        IF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            Self:f_geographicMapBehavior:getCellTypeAt_3( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition )
            l_hasSolidBlock := ::hasSolidBlock_2( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray )
            IF ( ! l_hasSolidBlock )
                Self:f_gravityUtil:process_2( l_velocityProperties, Self:f_gravityUtil:f_GAME_GRAVITY_VELOCITY )
                l_velocityProperties:limitXYToForwardAndReverseMaxVelocity_0()
                ::gravity_0()
            ELSE
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getPositionTopLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_xCellPosition, l_yCellPosition
        l_xCellPosition := JR_I32( l_layer:getXP_0() + JR_I32( - ( l_x ) ) )
        l_yCellPosition := JR_I32( l_layer:getYP_0() + JR_I32( - ( l_y ) ) )
        RETURN l_geographicMapInterfaceArray[ 1 ]:getCellPositionAtXYNoThrow_2( l_xCellPosition, l_yCellPosition )

    
METHOD getPositionTopRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_xCellPosition, l_yCellPosition
        l_xCellPosition := JR_I32( JR_I32( l_layer:getXP_0() + JR_I32( - ( l_x ) ) ) + l_layer:getWidth_0() )
        l_yCellPosition := JR_I32( l_layer:getYP_0() + JR_I32( - ( l_y ) ) )
        RETURN l_geographicMapInterfaceArray[ 1 ]:getCellPositionAtXYNoThrow_2( l_xCellPosition, l_yCellPosition )

    
METHOD getPositionBottomLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_xCellPosition, l_yCellPosition
        l_xCellPosition := JR_I32( l_layer:getXP_0() + JR_I32( - ( l_x ) ) )
        l_yCellPosition := JR_I32( JR_I32( l_layer:getYP_0() + JR_I32( - ( l_y ) ) ) + l_layer:getHeight_0() )
        RETURN l_geographicMapInterfaceArray[ 1 ]:getCellPositionAtXYNoThrow_2( l_xCellPosition, l_yCellPosition )

    
METHOD getPositionBottomRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_xCellPosition, l_yCellPosition
        l_xCellPosition := JR_I32( JR_I32( l_layer:getXP_0() + JR_I32( - ( l_x ) ) ) + l_layer:getWidth_0() )
        l_yCellPosition := JR_I32( JR_I32( l_layer:getYP_0() + JR_I32( - ( l_y ) ) ) + l_layer:getHeight_0() )
        RETURN l_geographicMapInterfaceArray[ 1 ]:getCellPositionAtXYNoThrow_2( l_xCellPosition, l_yCellPosition )

    
METHOD getLeftPosition_2(l_geographicMapInterfaceArray, l_layer) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_xCellPosition, l_yCellPosition
        l_xCellPosition := l_layer:getXP_0()
        l_yCellPosition := JR_I32( l_layer:getYP_0() + l_layer:getHeight_0() )
        RETURN l_geographicMapInterfaceArray[ 1 ]:getCellPositionAtXYNoThrow_2( l_xCellPosition, l_yCellPosition )

    
METHOD getRightPosition_2(l_geographicMapInterfaceArray, l_layer) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_xCellPosition, l_yCellPosition
        l_xCellPosition := JR_I32( l_layer:getXP_0() + l_layer:getWidth_0() )
        l_yCellPosition := JR_I32( l_layer:getYP_0() + l_layer:getHeight_0() )
        RETURN l_geographicMapInterfaceArray[ 1 ]:getCellPositionAtXYNoThrow_2( l_xCellPosition, l_yCellPosition )

    
METHOD jm3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_geographicMapCellPosition, l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition, l_bottomLeftGeographicMapCellPosition, l_bottomRightGeographicMapCellPosition
        l_geographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        l_topLeftGeographicMapCellPosition := ::getPositionTopLeft_4( l_geographicMapInterfaceArray, l_layer, l_x, l_y )
        l_geographicMapCellPosition := ::getGeographicMapCellPositionIfNo_02b6ff011f( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_topLeftGeographicMapCellPosition, l_velocityProperties, l_layer )
        IF ( JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        ENDIF
        l_topRightGeographicMapCellPosition := ::getPositionTopRight_4( l_geographicMapInterfaceArray, l_layer, l_x, l_y )
        l_geographicMapCellPosition := ::getGeographicMapCellPositionIfNo_02b6ff011f( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_topRightGeographicMapCellPosition, l_velocityProperties, l_layer )
        IF ( JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        ENDIF
        l_bottomLeftGeographicMapCellPosition := ::getPositionBottomLeft_4( l_geographicMapInterfaceArray, l_layer, l_x, l_y )
        l_geographicMapCellPosition := ::getGeographicMapCellPositionIfNo_02b6ff011f( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_bottomLeftGeographicMapCellPosition, l_velocityProperties, l_layer )
        IF ( JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        ENDIF
        l_bottomRightGeographicMapCellPosition := ::getPositionBottomRight_4( l_geographicMapInterfaceArray, l_layer, l_x, l_y )
        l_geographicMapCellPosition := ::getGeographicMapCellPositionIfNo_02b6ff011f( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_bottomRightGeographicMapCellPosition, l_velocityProperties, l_layer )
        IF ( JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
        ELSE
        ENDIF
        RETURN l_geographicMapCellPosition

    
METHOD jm4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_possibleStepGeographicMapCellPosition, l_tiledLayer, l_hasSolidBlock, l_hasOffMap
        IF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_possibleStepGeographicMapCellPosition := l_geographicMapCellPosition
            l_tiledLayer := l_geographicMapInterfaceArray[ 1 ]:getAllBinaryTiledLayer_0()
            IF ( ( ( ( l_possibleStepGeographicMapCellPosition:getColumn_0() > 0 ) .AND. ( l_possibleStepGeographicMapCellPosition:getRow_0() > 0 ) ) .AND. ( l_possibleStepGeographicMapCellPosition:getColumn_0() < l_tiledLayer:getColumns_0() ) ) .AND. ( l_possibleStepGeographicMapCellPosition:getRow_0() < l_tiledLayer:getRows_0() ) )
                Self:f_geographicMapBehavior:getCellTypeAt_3( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition )
                l_hasSolidBlock := ::hasSolidBlock_2( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray )
                l_hasOffMap := ::isOffMap_2( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray )
                IF ( l_hasSolidBlock .OR. l_hasOffMap )
                    Self:f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                ELSE
                    Self:f_previousGeographicMapCellPosition := l_possibleStepGeographicMapCellPosition
                    RETURN l_possibleStepGeographicMapCellPosition
                ENDIF
            ENDIF
        ELSE
        ENDIF
        Self:f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION

    
METHOD moveAndLand_7(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_topViewCharacterInterface
        IF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_topViewCharacterInterface := (l_layer)
            l_topViewCharacterInterface:terrainMove_4( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y )
        ELSE
        ENDIF
    RETURN NIL

    
METHOD move_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_geographicMapCellPosition
        l_geographicMapCellPosition := ::getGeographicMapCellPositionIfNo_60fa03eab5( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y )
        ::moveAndLand_7( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y )
        IF ( JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD left_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_geographicMapCellPosition, l_possibleStepGeographicMapCellPosition, l_hasSolidBlock, l_topViewCharacterInterface
        l_geographicMapCellPosition := ::getLeftPosition_2( l_geographicMapInterfaceArray, l_layer )
        IF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_possibleStepGeographicMapCellPosition := l_geographicMapInterfaceArray[ 1 ]:getGeographicMapCellPositionFactory_0():getAt_2( l_geographicMapCellPosition:getColumn_0(), JR_I32( l_geographicMapCellPosition:getRow_0() - 1 ) )
            Self:f_geographicMapBehavior:getCellTypeAt_3( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition )
            l_hasSolidBlock := ::hasSolidBlock_2( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray )
            IF l_hasSolidBlock
                IF Self:f_autoStepBlocks
                    l_topViewCharacterInterface := (l_layer)
                    l_topViewCharacterInterface:leftp_0()
                ELSE
                    l_velocityProperties:getVelocityXBasicDecimalP_0():setint_1( 0 )
                ENDIF
            ELSE
                l_topViewCharacterInterface := (l_layer)
                l_topViewCharacterInterface:leftp_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD right_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) CLASS GeographicMapTopViewGameLayerBehavior2
   LOCAL l_geographicMapCellPosition, l_possibleStepGeographicMapCellPosition, l_hasSolidBlock, l_topViewCharacterInterface
        l_geographicMapCellPosition := ::getRightPosition_2( l_geographicMapInterfaceArray, l_layer )
        IF ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_possibleStepGeographicMapCellPosition := l_geographicMapInterfaceArray[ 1 ]:getGeographicMapCellPositionFactory_0():getAt_2( l_geographicMapCellPosition:getColumn_0(), JR_I32( l_geographicMapCellPosition:getRow_0() - 1 ) )
            Self:f_geographicMapBehavior:getCellTypeAt_3( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition )
            l_hasSolidBlock := ::hasSolidBlock_2( l_geographicMapInterfaceArray, l_geographicMapCellTypeArray )
            IF l_hasSolidBlock
                IF Self:f_autoStepBlocks
                    l_topViewCharacterInterface := (l_layer)
                    l_topViewCharacterInterface:rightp_0()
                ELSE
                    l_velocityProperties:getVelocityXBasicDecimalP_0():setint_1( 0 )
                ENDIF
            ELSE
                l_topViewCharacterInterface := (l_layer)
                l_topViewCharacterInterface:rightp_0()
            ENDIF
        ENDIF
    RETURN NIL



