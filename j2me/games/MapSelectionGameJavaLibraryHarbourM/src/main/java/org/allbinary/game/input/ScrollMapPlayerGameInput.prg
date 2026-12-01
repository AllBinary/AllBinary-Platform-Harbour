// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS ScrollMapPlayerGameInput INHERIT PlayerGameInput
   VAR f_inputProcessorArray
   VAR f_border INIT 0
   VAR f_inputList
   VAR f_isSingleKeyProcessing INIT .F.
   VAR f_geographicMapInterface
   VAR f_maxBottom INIT 0
   VAR f_maxRight INIT 0
   VAR f_scrollMapEvent
   METHOD initFields_ScrollMapPlayerGameInput()
   METHOD jinit_ScrollMapPlayerGameInput_3(l_geographicMapInterface, l_list, l_playerInputId)
   METHOD move_2(l_dx, l_dy)
   METHOD init_0()
   METHOD scrollMiddleX_0()
   METHOD scrollY_1(l_anchor)
   METHOD up_0()
   METHOD down_0()
   METHOD right_0()
   METHOD left_0()
   METHOD initInputProcessors_0()
   METHOD processInputKey_1(l_key)
   METHOD processInput_1(l_layerManager)
   METHOD getSpecialHeight_0()
   METHOD getSpecialWidth_0()
   METHOD keepOnMapMaxY_1(l_newY)
   METHOD keepOnMapMinY_1(l_newY)
   METHOD keepOnMapMaxX_1(l_newX)
   METHOD keepOnMapMinX_1(l_newX)
ENDCLASS

CREATE CLASS ScrollMapPlayerGameInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapPlayerGameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapPlayerGameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapPlayerGameInput_jstatics
   RETURN Self

METHOD initFields_ScrollMapPlayerGameInput() CLASS ScrollMapPlayerGameInput
   ScrollMapPlayerGameInput_jcls()
    ::f_inputProcessorArray := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
    ::f_border := 150
    ::f_isSingleKeyProcessing := ( Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_REPEAT_PRESS ) .OR. Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_PRESS ) )
    ::f_scrollMapEvent := ScrollMapEvent():jinit_ScrollMapEvent_1( Self )
   RETURN Self

    
METHOD jinit_ScrollMapPlayerGameInput_3(l_geographicMapInterface, l_list, l_playerInputId) CLASS ScrollMapPlayerGameInput
        ::PlayerGameInput:jinit_PlayerGameInput_3( l_list, BasicArrayListD():jinit_BasicArrayListD_0(), l_playerInputId )
        ::initFields_ScrollMapPlayerGameInput()
        ::initInputProcessors_0()
        Self:f_geographicMapInterface := l_geographicMapInterface
        Self:f_inputList := l_list
        ::init_0()
   RETURN Self

    
METHOD move_2(l_dx, l_dy) CLASS ScrollMapPlayerGameInput
   LOCAL l_terrainTiledLayer
        l_terrainTiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_terrainTiledLayer:moveDXY_2( JR_I32( - ( l_dx ) ), JR_I32( - ( l_dy ) ) )
        Self:f_scrollMapEvent:setDxDy_2( JR_I32( - ( l_dx ) ), JR_I32( - ( l_dy ) ) )
        ScrollMapEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_scrollMapEvent )
    RETURN NIL

    
METHOD init_0() CLASS ScrollMapPlayerGameInput
        Self:f_maxBottom := ::getSpecialHeight_0()
        Self:f_maxRight := ::getSpecialWidth_0()
    RETURN NIL

    
METHOD scrollMiddleX_0() CLASS ScrollMapPlayerGameInput
   LOCAL l_terrainTiledLayer, l_displayInfo, l_diffX
        l_terrainTiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        ::move_2( JR_I32( - ( l_terrainTiledLayer:getXP_0() ) ), 0 )
        IF ( l_terrainTiledLayer:getWidth_0() < l_displayInfo:getLastWidth_0() )
            l_diffX := (hb_bitShift( (JR_I32( l_displayInfo:getLastWidth_0() - l_terrainTiledLayer:getWidth_0() )), - hb_bitAnd( 1, 31 ) ))
            ::move_2( JR_I32( - ( l_diffX ) ), 0 )
        ELSE
            l_diffX := (hb_bitShift( (JR_I32( l_terrainTiledLayer:getWidth_0() - l_displayInfo:getLastWidth_0() )), - hb_bitAnd( 1, 31 ) ))
            ::move_2( l_diffX, 0 )
        ENDIF
    RETURN NIL

    
METHOD scrollY_1(l_anchor) CLASS ScrollMapPlayerGameInput
   LOCAL l_terrainTiledLayer, l_displayInfo, l_diffY
        l_terrainTiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( l_anchor == Graphics_jcls():f_TOP )
            Self:f_logUtil:putF_3( e"Top", Self, e"scrollY" )
        ELSEIF ( l_anchor == Graphics_jcls():f_BOTTOM )
            Self:f_logUtil:putF_3( e"Bottom", Self, e"scrollY" )
            l_diffY := (JR_I32( l_terrainTiledLayer:getHeight_0() - l_displayInfo:getLastHeight_0() ))
            ::move_2( 0, l_diffY )
        ELSEIF ( l_anchor == Graphics_jcls():f_VCENTER )
            Self:f_logUtil:putF_3( e"Center", Self, e"scrollY" )
            l_diffY := JR_IDiv( (JR_I32( l_terrainTiledLayer:getHeight_0() - l_displayInfo:getLastHeight_0() )), 2 )
            ::move_2( 0, l_diffY )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such Anchor Supported" ) ) )
        ENDIF
    RETURN NIL

    
METHOD up_0() CLASS ScrollMapPlayerGameInput
   LOCAL l_y
        l_y := JR_I32( Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getYP_0() - 10 )
        IF ::keepOnMapMinY_1( l_y )
            ::move_2( 0, JR_I32( - ( 10 ) ) )
        ENDIF
    RETURN NIL

    
METHOD down_0() CLASS ScrollMapPlayerGameInput
   LOCAL l_y
        l_y := JR_I32( JR_I32( - ( Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getYP_0() ) ) + 10 )
        IF ::keepOnMapMaxY_1( l_y )
            ::move_2( 0, 10 )
        ENDIF
    RETURN NIL

    
METHOD right_0() CLASS ScrollMapPlayerGameInput
   LOCAL l_x
        l_x := JR_I32( Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getYP_0() + 10 )
        IF ::keepOnMapMinX_1( l_x )
            ::move_2( 10, 0 )
        ENDIF
    RETURN NIL

    
METHOD left_0() CLASS ScrollMapPlayerGameInput
   LOCAL l_x
        l_x := JR_I32( JR_I32( - ( Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getYP_0() ) ) - 10 )
        IF ::keepOnMapMaxX_1( l_x )
            ::move_2( JR_I32( - ( 10 ) ), 0 )
        ENDIF
    RETURN NIL

    
METHOD initInputProcessors_0() CLASS ScrollMapPlayerGameInput
        Self:f_inputProcessorArray[ Canvas_jcls():f_UP + 1 ] := ScrollMapUpGameInputProcessor():jinit_ScrollMapUpGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_DOWN + 1 ] := ScrollMapDownGameInputProcessor():jinit_ScrollMapDownGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM9 + 1 ] := ScrollMapRightGameInputProcessor():jinit_ScrollMapRightGameInputProcessor_1( Self )
        Self:f_inputProcessorArray[ Canvas_jcls():f_KEY_NUM7 + 1 ] := ScrollMapLeftGameInputProcessor():jinit_ScrollMapLeftGameInputProcessor_1( Self )
        GameInputProcessorUtil_jcls():init_1( Self:f_inputProcessorArray )
    RETURN NIL

    
METHOD processInputKey_1(l_key) CLASS ScrollMapPlayerGameInput
        Self:f_inputProcessorArray[ l_key + 1 ]:processEvent_2( AllBinaryGameLayerManager_jcls():getNullInstance_0(), GameKeyEvent_jcls():f_NONE )
    RETURN NIL

    
METHOD processInput_1(l_layerManager) CLASS ScrollMapPlayerGameInput
   LOCAL l_size, l_key, l_index, jvforN81955, l_gameKeyEvent, jvcN81878, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_size := Self:f_inputList:size_0()
            l_key := 0
            l_index := 0
            jvforN81955 := .T.
            DO WHILE IIF( jvforN81955, ( jvforN81955 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_gameKeyEvent := Self:f_inputList:get_1( l_index )
                l_key := l_gameKeyEvent:getKey_0()
                ::processInputKey_1( l_key )
            ENDDO
            IF Self:f_isSingleKeyProcessing
                ::clear_0()
            ELSE
                ::update_0()
            ENDIF
        RECOVER USING jvcN81878
            IF ValType( jvcN81878 ) != "C"
                jvcN81878 := JR_Caught( jvcN81878 )
                IF JR_InstanceOf( jvcN81878, "Exception" )
                l_e := jvcN81878
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_PROCESS_INPUT, l_e )
                ELSE
                    Break( jvcN81878 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getSpecialHeight_0() CLASS ScrollMapPlayerGameInput
   LOCAL l_terrainTiledLayer, l_displayInfo
        l_terrainTiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( l_terrainTiledLayer:getHeight_0() > l_displayInfo:getLastHeight_0() )
            RETURN JR_I32( l_terrainTiledLayer:getHeight_0() - l_displayInfo:getLastHeight_0() )
        ELSE
            RETURN JR_I32( JR_I32( l_displayInfo:getLastHeight_0() - l_terrainTiledLayer:getHeight_0() ) + l_terrainTiledLayer:getCellHeight_0() )
        ENDIF
    RETURN NIL

    
METHOD getSpecialWidth_0() CLASS ScrollMapPlayerGameInput
   LOCAL l_terrainTiledLayer, l_displayInfo
        l_terrainTiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( l_terrainTiledLayer:getWidth_0() > l_displayInfo:getLastWidth_0() )
            RETURN JR_I32( l_terrainTiledLayer:getWidth_0() - l_displayInfo:getLastWidth_0() )
        ELSE
            RETURN JR_I32( JR_I32( l_displayInfo:getLastWidth_0() - l_terrainTiledLayer:getWidth_0() ) + l_terrainTiledLayer:getCellWidth_0() )
        ENDIF
    RETURN NIL

    
METHOD keepOnMapMaxY_1(l_newY) CLASS ScrollMapPlayerGameInput
   LOCAL l_y
        l_y := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getYP_0()
        IF ( l_y > JR_I32( Self:f_maxBottom + Self:f_border ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD keepOnMapMinY_1(l_newY) CLASS ScrollMapPlayerGameInput
   LOCAL l_y
        l_y := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getYP_0()
        IF ( l_y < JR_I32( - ( Self:f_border ) ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD keepOnMapMaxX_1(l_newX) CLASS ScrollMapPlayerGameInput
   LOCAL l_x
        l_x := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getXP_0()
        IF ( l_x < JR_I32( JR_I32( - ( Self:f_maxRight ) ) - Self:f_border ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD keepOnMapMinX_1(l_newX) CLASS ScrollMapPlayerGameInput
   LOCAL l_x
        l_x := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0():getXP_0()
        IF ( l_x > Self:f_border )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL



