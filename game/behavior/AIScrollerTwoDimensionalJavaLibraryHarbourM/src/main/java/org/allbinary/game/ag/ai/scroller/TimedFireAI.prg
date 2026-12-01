// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS TimedFireAI INHERIT BasicAI
   VAR f_maxFireDelayTimeHelper
   VAR f_delay INIT 0
   METHOD initFields_TimedFireAI()
   METHOD jinit_TimedFireAI_3(l_delay, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS TimedFireAI_jstatics
   VAR f_TIME
   METHOD jclinit()
ENDCLASS

FUNCTION TimedFireAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimedFireAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimedFireAI_jstatics
    ::f_TIME := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 1 )
   RETURN Self

METHOD initFields_TimedFireAI() CLASS TimedFireAI
   TimedFireAI_jcls()
    ::f_maxFireDelayTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
   RETURN Self

    
METHOD jinit_TimedFireAI_3(l_delay, l_ownerLayerInterface, l_gameInput) CLASS TimedFireAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_TimedFireAI()
        Self:f_delay := l_delay
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS TimedFireAI
   LOCAL l_timeFiredInterface
        l_timeFiredInterface := ::getOwnerLayerInterface_0()
        IF ( Self:f_maxFireDelayTimeHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime ) .AND. ( ( l_timeFiredInterface:getLastFireTime_0() + Self:f_maxFireDelayTimeHelper:f_delay ) < Self:f_maxFireDelayTimeHelper:getStartTime_0() ) )
            ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM1 )
            Self:f_maxFireDelayTimeHelper:f_delay := Self:f_delay
        ENDIF
    RETURN NIL



