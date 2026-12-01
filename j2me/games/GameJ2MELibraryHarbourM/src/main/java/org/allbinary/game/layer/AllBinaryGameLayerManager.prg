// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryGameLayerManager INHERIT AllBinaryLayerManager
   VAR f_backgroundBasicColor
   VAR f_foregroundBasicColor
   VAR f_gameInfo
   VAR f_playerGameInputCompositeInterface
   METHOD initFields_AllBinaryGameLayerManager()
   METHOD jinit_AllBinaryGameLayerManager_3(l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo)
   METHOD getLayerManager_0()
   METHOD init_0()
   METHOD getBackgroundBasicColor_0()
   METHOD setBackgroundBasicColor_1(l_backgroundBasicColor)
   METHOD getForegroundBasicColor_0()
   METHOD setForegroundBasicColor_1(l_foregroundBasicColor)
   METHOD getGameInfo_0()
   METHOD setGameInfo_1(l_gameInfo)
   METHOD setLayerProcessorList_1(l_list)
   MESSAGE setPlayerGameInputCompositeInterface_1 METHOD jm1(l_playerGameInputCompositeInterface)
   MESSAGE getPlayerGameInputCompositeInterface_0 METHOD jm2()
ENDCLASS

CREATE CLASS AllBinaryGameLayerManager_jstatics
   VAR f_NULL_ALLBINARY_LAYER_MANAGER
   VAR f_ID
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION AllBinaryGameLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryGameLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryGameLayerManager_jstatics
    ::f_NULL_ALLBINARY_LAYER_MANAGER := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    ::f_ID := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 22 )
   RETURN Self

METHOD initFields_AllBinaryGameLayerManager() CLASS AllBinaryGameLayerManager
   AllBinaryGameLayerManager_jcls()
    ::f_playerGameInputCompositeInterface := NullPlayerGameInputComposite_jcls():f_NULL_PLAYER_GAME_INPUT_COMPOSITE
   RETURN Self

    
METHOD getNullInstance_0() CLASS AllBinaryGameLayerManager_jstatics
        IF ( JR_Eq( AllBinaryGameLayerManager_jcls():f_NULL_ALLBINARY_LAYER_MANAGER, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            AllBinaryGameLayerManager_jcls():f_NULL_ALLBINARY_LAYER_MANAGER := AllBinaryGameLayerManager():jinit_AllBinaryGameLayerManager_3( BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE, GameInfo_jcls():f_NONE )
        ENDIF
        RETURN AllBinaryGameLayerManager_jcls():f_NULL_ALLBINARY_LAYER_MANAGER

    
METHOD jinit_AllBinaryGameLayerManager_3(l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo) CLASS AllBinaryGameLayerManager
   LOCAL l_itemColorFactory
   ::AllBinaryLayerManager:jinit_AllBinaryLayerManager_0()
   ::initFields_AllBinaryGameLayerManager()
        Self:f_backgroundBasicColor := l_backgroundBasicColor
        Self:f_foregroundBasicColor := l_foregroundBasicColor
        l_itemColorFactory := ItemColorFactory_jcls():getInstance_0()
        l_itemColorFactory:f_INVERT_PAINT := Self:f_backgroundBasicColor:intValue_0()
        l_itemColorFactory:f_PAINT := Self:f_foregroundBasicColor:intValue_0()
        Self:f_gameInfo := l_gameInfo
   RETURN Self

    
METHOD getLayerManager_0() CLASS AllBinaryGameLayerManager
        RETURN Self

    
METHOD init_0() CLASS AllBinaryGameLayerManager
    RETURN NIL

    
METHOD getBackgroundBasicColor_0() CLASS AllBinaryGameLayerManager
        RETURN Self:f_backgroundBasicColor

    
METHOD setBackgroundBasicColor_1(l_backgroundBasicColor) CLASS AllBinaryGameLayerManager
        Self:f_backgroundBasicColor := l_backgroundBasicColor
        ItemColorFactory_jcls():getInstance_0():f_INVERT_PAINT := Self:f_backgroundBasicColor:intValue_0()
    RETURN NIL

    
METHOD getForegroundBasicColor_0() CLASS AllBinaryGameLayerManager
        RETURN Self:f_foregroundBasicColor

    
METHOD setForegroundBasicColor_1(l_foregroundBasicColor) CLASS AllBinaryGameLayerManager
        Self:f_foregroundBasicColor := l_foregroundBasicColor
        ItemColorFactory_jcls():getInstance_0():f_PAINT := Self:f_foregroundBasicColor:intValue_0()
    RETURN NIL

    
METHOD getGameInfo_0() CLASS AllBinaryGameLayerManager
        RETURN Self:f_gameInfo

    
METHOD setGameInfo_1(l_gameInfo) CLASS AllBinaryGameLayerManager
        Self:f_gameInfo := l_gameInfo
    RETURN NIL

    
METHOD setLayerProcessorList_1(l_list) CLASS AllBinaryGameLayerManager
   LOCAL l_layerProcessorInterfaceArray, l_size, l_index, jvforN71337
        l_layerProcessorInterfaceArray := JR_NewArray( l_list:size_0(), NIL )
        l_size := Len( l_layerProcessorInterfaceArray )
        l_index := 0
        jvforN71337 := .T.
        DO WHILE IIF( jvforN71337, ( jvforN71337 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerProcessorInterfaceArray[ l_index + 1 ] := l_list:f_objectArray[ l_index + 1 ]
        ENDDO
        ::setLayerProcessorArray_1( l_layerProcessorInterfaceArray )
    RETURN NIL

    
METHOD jm1(l_playerGameInputCompositeInterface) CLASS AllBinaryGameLayerManager
        Self:f_playerGameInputCompositeInterface := l_playerGameInputCompositeInterface
    RETURN NIL

    
METHOD jm2() CLASS AllBinaryGameLayerManager
        RETURN Self:f_playerGameInputCompositeInterface



