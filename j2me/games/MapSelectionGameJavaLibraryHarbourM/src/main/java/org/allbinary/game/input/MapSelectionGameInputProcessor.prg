// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS MapSelectionGameInputProcessor INHERIT Processor
   VAR f_logUtil
   VAR f_gameCanvas
   VAR f_raceTrackGeographicMapInterfac_2a77959d3f
   VAR f_preGameSelectorPaintable
   VAR f_inputTimeHelper
   VAR f_playerGameInput
   VAR f_lockedIndex INIT 0
   VAR f_abRunnable
   MESSAGE initFields_MapSelectionGameInputProcessor METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MapSelectionGameInputProcessor_4 METHOD jm2(l_gameCanvas, l_raceTrackGeographicMapInterfac_2274cf3945, l_mapSelectorPaintable, l_lockedIndex)
   METHOD process_0()
   METHOD onInput_1(l_list)
   METHOD processInput_1(l_layerManager)
   METHOD initInputProcessors_0()
   METHOD getName_0()
   METHOD getPlayerGameInput_0()
ENDCLASS

CREATE CLASS MapSelectionGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MapSelectionGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MapSelectionGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MapSelectionGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS MapSelectionGameInputProcessor
   MapSelectionGameInputProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_inputTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 650 )
    ::f_abRunnable := MapSelectionGameInputProcessor_M_2ec1349bbd():jinit_MapSelectionGameInputProce_662cd051ea( Self )
   RETURN Self

METHOD jifaces() CLASS MapSelectionGameInputProcessor
   RETURN " GameInputProcessorInterface PlayerGameInputCompositeInterface " + ::Processor:jifaces()

    
METHOD jm2(l_gameCanvas, l_raceTrackGeographicMapInterfac_2274cf3945, l_mapSelectorPaintable, l_lockedIndex) CLASS MapSelectionGameInputProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_MapSelectionGameInputProcessor()
        Self:f_gameCanvas := l_gameCanvas
        Self:f_raceTrackGeographicMapInterfac_2a77959d3f := l_raceTrackGeographicMapInterfac_2274cf3945
        Self:f_preGameSelectorPaintable := l_mapSelectorPaintable
        Self:f_playerGameInput := GameInputProcessorComposite():jinit_GameInputProcessorComposite_2( e"Map Selection", Self )
        Self:f_lockedIndex := l_lockedIndex
   RETURN Self

    
METHOD process_0() CLASS MapSelectionGameInputProcessor
        ::getPlayerGameInput_0():update_0()
    RETURN NIL

    
METHOD onInput_1(l_list) CLASS MapSelectionGameInputProcessor
   LOCAL l_size, l_index, jvforN85970, l_anyType, l_key, l_selectedIndex
        l_size := l_list:size_0()
        l_index := 0
        jvforN85970 := .T.
        DO WHILE IIF( jvforN85970, ( jvforN85970 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_list:get_1( l_index )
            l_key := GameKeyEventUtil_jcls():getKey_1( l_anyType )
            IF ( ( ( ( JR_Eq( l_key, Canvas_jcls():f_LEFT ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_RIGHT ) ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_UP ) ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_DOWN ) ) )
                IF Self:f_inputTimeHelper:isTimeTNT_0()
                    SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
                    Self:f_preGameSelectorPaintable:getPreGameSelectionForm_0():processInputKey_1( l_key )
                    EXIT
                ENDIF
            ELSEIF ( l_key == Canvas_jcls():f_KEY_NUM0 )
                l_selectedIndex := Self:f_preGameSelectorPaintable:getPreGameSelectionForm_0():getSelectedIndex_0()
                IF ( ( l_selectedIndex < Self:f_lockedIndex ) .OR. ( ! LockedUtil_jcls():getInstance_0():isLocked_0() ) )
                    IF ( ! ::f_abRunnable:isRunning_0() )
                        ::f_abRunnable:setRunning_1( .T. )
                        ThreadObjectUtil_jcls():getInstance_0():processThread_1( ::f_abRunnable )
                    ENDIF
                    EXIT
                ELSE
                    LockedFeatureNotificationUtil_jcls():getInstance_0():fire_0()
                ENDIF
            ENDIF
            l_list:clear_0()
        ENDDO
    RETURN NIL

    
METHOD processInput_1(l_layerManager) CLASS MapSelectionGameInputProcessor
    RETURN NIL

    
METHOD initInputProcessors_0() CLASS MapSelectionGameInputProcessor
    RETURN NIL

    
METHOD getName_0() CLASS MapSelectionGameInputProcessor
        RETURN ::toString_0()

    
METHOD getPlayerGameInput_0() CLASS MapSelectionGameInputProcessor
        RETURN Self:f_playerGameInput


CREATE CLASS MapSelectionGameInputProcessor_M_2ec1349bbd INHERIT ABRunnable
   VAR f_inputProcessor
   MESSAGE initFields_MapSelectionGameInput_88610b0b91 METHOD jm1()
   MESSAGE jinit_MapSelectionGameInputProce_662cd051ea METHOD jm2(l_inputProcessor)
   METHOD run_0()
ENDCLASS

CREATE CLASS MapSelectionGameInputProcessor_M_2ec1349bbd_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MapSelectionGameInputProcessor_M_2ec1349bbd_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MapSelectionGameInputProcessor_M_2ec1349bbd_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MapSelectionGameInputProcessor_M_2ec1349bbd_jstatics
   RETURN Self

METHOD jm1() CLASS MapSelectionGameInputProcessor_M_2ec1349bbd
   MapSelectionGameInputProcessor_M_2ec1349bbd_jcls()
   RETURN Self

        
METHOD jm2(l_inputProcessor) CLASS MapSelectionGameInputProcessor_M_2ec1349bbd
   ::ABRunnable:jinit_ABRunnable_0()
   ::initFields_MapSelectionGameInput_88610b0b91()
            Self:f_inputProcessor := l_inputProcessor
   RETURN Self

        
METHOD run_0() CLASS MapSelectionGameInputProcessor_M_2ec1349bbd
   LOCAL l_track, l_wave, jvcN84908, l_e, l_logUtil, l_commonStrings
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::setRunning_1( .T. )
                SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
                l_track := JR_I32( Self:f_inputProcessor:f_preGameSelectorPaintable:getPreGameSelectionForm_0():getSelectedIndex_0() + 1 )
                l_wave := Self:f_inputProcessor:f_raceTrackGeographicMapInterfac_2a77959d3f:getFirstWaveWithTrack_1( l_track )
                Self:f_inputProcessor:f_gameCanvas:getLayerManager_0():getGameInfo_0():setCurrentLevel_1( l_wave )
                Self:f_inputProcessor:f_gameCanvas:buildGameInit_1( .F. )
                GameKeyEventHandler_jcls():getInstance_0():removeListener_1( Self:f_inputProcessor:getPlayerGameInput_0() )
                ::setRunning_1( .F. )
            RECOVER USING jvcN84908
                IF ValType( jvcN84908 ) != "C"
                    jvcN84908 := JR_Caught( jvcN84908 )
                    IF JR_InstanceOf( jvcN84908, "Exception" )
                    l_e := jvcN84908
                ::setRunning_1( .F. )
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN84908 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



