// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS HorizontalScreenPatrolAI INHERIT BasicAI
   VAR f_keyDirection INIT 0
   VAR f_displayInfoSingleton
   VAR f_firingX INIT 0
   VAR f_firedIndex INIT 0
   VAR f_MAX_FIRE INIT 0
   VAR f_timeDelayHelper
   VAR f_secondaryPlayerQueue
   VAR f_sound_0
   METHOD initFields_HorizontalScreenPatrolAI()
   METHOD jinit_HorizontalScreenPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD nextDirection_0()
ENDCLASS

CREATE CLASS HorizontalScreenPatrolAI_jstatics
   VAR f_SOUND_5
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontalScreenPatrolAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontalScreenPatrolAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontalScreenPatrolAI_jstatics
    ::f_SOUND_5 := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 433 )
   RETURN Self

METHOD initFields_HorizontalScreenPatrolAI() CLASS HorizontalScreenPatrolAI
   HorizontalScreenPatrolAI_jcls()
    ::f_keyDirection := Canvas_jcls():f_LEFT
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_firingX := Self:f_displayInfoSingleton:getLastHalfWidth_0()
    ::f_firedIndex := 0
    ::f_MAX_FIRE := 28
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 240 )
    ::f_secondaryPlayerQueue := SecondaryPlayerQueueFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_HorizontalScreenPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS HorizontalScreenPatrolAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_HorizontalScreenPatrolAI()
        Self:f_sound_0 := l_hashtable:get_1( HorizontalScreenPatrolAI_jcls():f_SOUND_5 )
        IF ( Self:f_sound_0 == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Sound Provided!!" ) ) )
        ENDIF
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS HorizontalScreenPatrolAI
   LOCAL l_layerInterface, l_currentOwnerLayerX, l_y, l_gameLayerManager, l_FIRE
        ::BasicAI:processKeyAI_1( Self:f_keyDirection )
        IF Self:f_timeDelayHelper:isTimeTNT_0()
            l_layerInterface := ::getOwnerLayerInterface_0()
            l_currentOwnerLayerX := l_layerInterface:getXP_0()
            IF ( l_currentOwnerLayerX < JR_I32( - ( l_layerInterface:getWidth_0() ) ) )
                l_y := MyRandomFactory_jcls():getInstance_0():getAbsoluteNextIntAllowZero_1( 50 )
                l_layerInterface:setPosition_3( JR_I32( JR_I32( Self:f_displayInfoSingleton:getLastWidth_0() + l_layerInterface:getWidth_0() ) + 50 ), l_y, l_layerInterface:getZP_0() )
                Self:f_firedIndex := 0
                Self:f_firingX := JR_I32( Self:f_displayInfoSingleton:getLastHalfWidth_0() + MyRandomFactory_jcls():getInstance_0():getNextInt_1( Self:f_displayInfoSingleton:getLastHalfWidth_0() ) )
                Self:f_secondaryPlayerQueue:add_1( Self:f_sound_0 )
            ENDIF
            IF ( ( l_currentOwnerLayerX < Self:f_firingX ) .AND. ( l_currentOwnerLayerX > JR_I32( - ( l_layerInterface:getWidth_0() ) ) ) )
                ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM1 )
                l_gameLayerManager := l_allBinaryLayerManager
                l_FIRE := hb_bitShift( (JR_I32( l_gameLayerManager:getGameInfo_0():getCurrentLevel_0() + 12 )), - hb_bitAnd( 2, 31 ) )
                IF ( l_FIRE > Self:f_MAX_FIRE )
                    l_FIRE := Self:f_MAX_FIRE
                ENDIF
                IF ( Self:f_firedIndex > l_FIRE )
                    Self:f_firedIndex := 0
                    Self:f_firingX := Integer_jcls():f_MIN_VALUE
                ENDIF
                Self:f_firedIndex++
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD nextDirection_0() CLASS HorizontalScreenPatrolAI
    RETURN NIL



