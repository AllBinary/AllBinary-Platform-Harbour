// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PreGameSelectionGameInputProcessor INHERIT Processor
   VAR f_logUtil
   VAR f_gameCanvas
   VAR f_preGameSelectorPaintable
   VAR f_inputTimeHelper
   VAR f_nextGameState
   VAR f_playerGameInput
   VAR f_lockedIndex INIT 0
   VAR f_abRunnable
   MESSAGE initFields_PreGameSelectionGameI_1b0b7aa922 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PreGameSelectionGameInputProcessor_4 METHOD jm2(l_gameCanvas, l_preGameSelectorPaintable, l_nextGameState, l_lockedIndex)
   METHOD process_0()
   METHOD onInput_1(l_list)
   MESSAGE getPreGameSelectorPaintable_0 METHOD jm3()
   METHOD processInput_1(l_layerManager)
   METHOD initInputProcessors_0()
   METHOD getName_0()
   METHOD getPlayerGameInput_0()
ENDCLASS

CREATE CLASS PreGameSelectionGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreGameSelectionGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreGameSelectionGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreGameSelectionGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS PreGameSelectionGameInputProcessor
   PreGameSelectionGameInputProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_inputTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 650 )
    ::f_abRunnable := PreGameSelectionGameInputProcess_efe32c00dd():jinit_PreGameSelectionGameInputP_ef150b040a( Self )
   RETURN Self

METHOD jifaces() CLASS PreGameSelectionGameInputProcessor
   RETURN " GameInputProcessorInterface PlayerGameInputCompositeInterface " + ::Processor:jifaces()

    
METHOD jm2(l_gameCanvas, l_preGameSelectorPaintable, l_nextGameState, l_lockedIndex) CLASS PreGameSelectionGameInputProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_PreGameSelectionGameI_1b0b7aa922()
        Self:f_gameCanvas := l_gameCanvas
        Self:f_preGameSelectorPaintable := l_preGameSelectorPaintable
        Self:f_nextGameState := l_nextGameState
        Self:f_playerGameInput := GameInputProcessorComposite():jinit_GameInputProcessorComposite_2( e"Pre Game Selection", Self )
        Self:f_lockedIndex := l_lockedIndex
   RETURN Self

    
METHOD process_0() CLASS PreGameSelectionGameInputProcessor
        ::getPlayerGameInput_0():update_0()
    RETURN NIL

    
METHOD onInput_1(l_list) CLASS PreGameSelectionGameInputProcessor
   LOCAL l_size, l_index, jvforN85188, l_anyType, l_key, l_selectedIndex
        l_size := l_list:size_0()
        l_index := 0
        jvforN85188 := .T.
        DO WHILE IIF( jvforN85188, ( jvforN85188 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_list:get_1( l_index )
            l_key := GameKeyEventUtil_jcls():getKey_1( l_anyType )
            IF ( ( ( ( JR_Eq( l_key, Canvas_jcls():f_LEFT ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_RIGHT ) ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_UP ) ) ) .OR. ( JR_Eq( l_key, Canvas_jcls():f_DOWN ) ) )
                IF Self:f_inputTimeHelper:isTimeTNT_0()
                    SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
                    ::getPreGameSelectorPaintable_0():getPreGameSelectionForm_0():processInputKey_1( l_key )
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
        ENDDO
        l_list:clear_0()
    RETURN NIL

    
METHOD jm3() CLASS PreGameSelectionGameInputProcessor
        RETURN Self:f_preGameSelectorPaintable

    
METHOD processInput_1(l_layerManager) CLASS PreGameSelectionGameInputProcessor
    RETURN NIL

    
METHOD initInputProcessors_0() CLASS PreGameSelectionGameInputProcessor
    RETURN NIL

    
METHOD getName_0() CLASS PreGameSelectionGameInputProcessor
        RETURN ::toString_0()

    
METHOD getPlayerGameInput_0() CLASS PreGameSelectionGameInputProcessor
        RETURN Self:f_playerGameInput


CREATE CLASS PreGameSelectionGameInputProcess_efe32c00dd INHERIT ABRunnable
   VAR f_inputProcessor
   MESSAGE initFields_PreGameSelectionGameI_2bc1cf5cb1 METHOD jm1()
   MESSAGE jinit_PreGameSelectionGameInputP_ef150b040a METHOD jm2(l_inputProcessor)
   METHOD run_0()
ENDCLASS

CREATE CLASS PreGameSelectionGameInputProcess_efe32c00dd_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreGameSelectionGameInputProcess_efe32c00dd_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreGameSelectionGameInputProcess_efe32c00dd_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreGameSelectionGameInputProcess_efe32c00dd_jstatics
   RETURN Self

METHOD jm1() CLASS PreGameSelectionGameInputProcess_efe32c00dd
   PreGameSelectionGameInputProcess_efe32c00dd_jcls()
   RETURN Self

        
METHOD jm2(l_inputProcessor) CLASS PreGameSelectionGameInputProcess_efe32c00dd
   ::ABRunnable:jinit_ABRunnable_0()
   ::initFields_PreGameSelectionGameI_2bc1cf5cb1()
            Self:f_inputProcessor := l_inputProcessor
   RETURN Self

        
METHOD run_0() CLASS PreGameSelectionGameInputProcess_efe32c00dd
   LOCAL jvcN84319, l_e, l_logUtil, l_commonStrings
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::setRunning_1( .T. )
                SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
                Self:f_inputProcessor:f_gameCanvas:setGameState_1( Self:f_inputProcessor:f_nextGameState )
                GameKeyEventHandler_jcls():getInstance_0():removeListener_1( Self:f_inputProcessor:getPlayerGameInput_0() )
                ::setRunning_1( .F. )
            RECOVER USING jvcN84319
                IF ValType( jvcN84319 ) != "C"
                    jvcN84319 := JR_Caught( jvcN84319 )
                    IF JR_InstanceOf( jvcN84319, "Exception" )
                    l_e := jvcN84319
                ::setRunning_1( .F. )
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN84319 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



