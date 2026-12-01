// Generated Code Do Not Modify
// package org.allbinary.game.combat.canvas
#include "hbclass.ch"

CREATE CLASS CombatGameCanvas INHERIT AllBinaryGameCanvas
   METHOD initFields_CombatGameCanvas()
   METHOD jinit_CombatGameCanvas_5(l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFac_58fedd3a7e, l_buffered)
   METHOD CombatGameCanvas_init_0()
   METHOD initApp_1(l_abeClientInformation)
   METHOD initConfigurablePortion_1(l_portion)
   METHOD processPlayingGame_0()
   METHOD cleanupGame_0()
   METHOD cleanupManager_0()
ENDCLASS

CREATE CLASS CombatGameCanvas_jstatics
   VAR f_basicLayerProcessor
   METHOD jclinit()
ENDCLASS

FUNCTION CombatGameCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CombatGameCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CombatGameCanvas_jstatics
    ::f_basicLayerProcessor := JR_NewArray( 0, NIL )
   RETURN Self

METHOD initFields_CombatGameCanvas() CLASS CombatGameCanvas
   CombatGameCanvas_jcls()
   RETURN Self

    
METHOD jinit_CombatGameCanvas_5(l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFac_58fedd3a7e, l_buffered) CLASS CombatGameCanvas
        ::AllBinaryGameCanvas:jinit_AllBinaryGameCanvas_5( l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFac_58fedd3a7e, l_buffered )
        ::initFields_CombatGameCanvas()
   RETURN Self

    
METHOD CombatGameCanvas_init_0() CLASS CombatGameCanvas
        DestroyEventCircularStaticPool_jcls():getInstance_0():init_1( Self )
        ProgressCanvasFactory_jcls():getInstance_0():addNormalPortion_2( 50, e"Destroy Events" )
    RETURN NIL

    
METHOD initApp_1(l_abeClientInformation) CLASS CombatGameCanvas
        ::CombatGameCanvas_init_0()
        ::AllBinaryGameCanvas:initApp_1( l_abeClientInformation )
    RETURN NIL

    
METHOD initConfigurablePortion_1(l_portion) CLASS CombatGameCanvas
   LOCAL l_features, l_gameFeatureFactory
        DestroyedLayerProcessor_jcls():init_0()
        ProgressCanvasFactory_jcls():getInstance_0():addNormalPortion_2( l_portion, e"Basic Processors" )
        l_features := Features_jcls():getInstance_0()
        l_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
        IF ( l_features:isFeature_1( l_gameFeatureFactory:f_DROPPED_ITEMS ) .AND. l_features:isFeature_1( l_gameFeatureFactory:f_DROPPED_ITEMS_FROM_DEATH ) )
            CombatGameCanvas_jcls():f_basicLayerProcessor := JR_NewArray( 2, NIL )
            CombatGameCanvas_jcls():f_basicLayerProcessor[ 1 ] := DestroyedLayerProcessor_jcls():getInstance_0()
            CombatGameCanvas_jcls():f_basicLayerProcessor[ 2 ] := DropLayerProcessor_jcls():getInstance_0()
        ELSE
            CombatGameCanvas_jcls():f_basicLayerProcessor := JR_NewArray( 1, NIL )
            CombatGameCanvas_jcls():f_basicLayerProcessor[ 1 ] := DestroyedLayerProcessor_jcls():getInstance_0()
        ENDIF
    RETURN NIL

    
METHOD processPlayingGame_0() CLASS CombatGameCanvas
   LOCAL l_index
        ::AllBinaryGameCanvas:processPlayingGame_0()
        l_index := Len( CombatGameCanvas_jcls():f_basicLayerProcessor )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            CombatGameCanvas_jcls():f_basicLayerProcessor[ l_index + 1 ]:process_1( Self:f_gameLayerManager )
        ENDDO
    RETURN NIL

    
METHOD cleanupGame_0() CLASS CombatGameCanvas
   LOCAL l_index
        ::AllBinaryGameCanvas:cleanupGame_0()
        l_index := Len( CombatGameCanvas_jcls():f_basicLayerProcessor )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            CombatGameCanvas_jcls():f_basicLayerProcessor[ l_index + 1 ]:getList_0():clear_0()
        ENDDO
        GroupLayerManagerListener_jcls():getInstance_0():clear_0()
        GroupLayerManagerListener_jcls():getInstance_0():log_0()
        DestroyedEventHandler_jcls():getInstance_0():removeAllListeners_0()
        ::cleanupManager_0()
    RETURN NIL

    
METHOD cleanupManager_0() CLASS CombatGameCanvas
        Self:f_gameLayerManager:cleanup_0()
    RETURN NIL



