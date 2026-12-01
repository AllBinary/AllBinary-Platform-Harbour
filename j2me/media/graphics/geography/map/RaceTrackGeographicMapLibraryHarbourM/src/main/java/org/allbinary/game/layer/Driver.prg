// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS Driver INHERIT JObject
   VAR f_turnSpeed
   VAR f_trackPathSelectionSkill
   VAR f_aggression
   METHOD initFields_Driver()
   METHOD jinit_Driver_3(l_turnSpeed, l_trackPathSelectionSkill, l_aggression)
   METHOD getTurnSpeed_0()
   METHOD setTurnSpeed_1(l_turnSpeed)
   METHOD getTrackPathSelectionSkill_0()
   METHOD setTrackPathSelectionSkill_1(l_trackPathSelectionSkill)
   METHOD getAggression_0()
   METHOD setAggression_1(l_aggression)
ENDCLASS

CREATE CLASS Driver_jstatics
   VAR f_NULL_DRIVER
   METHOD jclinit()
ENDCLASS

FUNCTION Driver_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Driver_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Driver_jstatics
    ::f_NULL_DRIVER := Driver():jinit_Driver_3( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 ), SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 ), Aggression():jinit_Aggression_3( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 ), SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 ), SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 ) ) )
   RETURN Self

METHOD initFields_Driver() CLASS Driver
   Driver_jcls()
    ::f_turnSpeed := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
    ::f_trackPathSelectionSkill := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
   RETURN Self

    
METHOD jinit_Driver_3(l_turnSpeed, l_trackPathSelectionSkill, l_aggression) CLASS Driver
   ::JObject:jinit_JObject_0()
   ::initFields_Driver()
        ::setTurnSpeed_1( l_turnSpeed )
        ::setTrackPathSelectionSkill_1( l_trackPathSelectionSkill )
        Self:f_aggression := l_aggression
   RETURN Self

    
METHOD getTurnSpeed_0() CLASS Driver
        RETURN Self:f_turnSpeed

    
METHOD setTurnSpeed_1(l_turnSpeed) CLASS Driver
        Self:f_turnSpeed := l_turnSpeed
    RETURN NIL

    
METHOD getTrackPathSelectionSkill_0() CLASS Driver
        RETURN Self:f_trackPathSelectionSkill

    
METHOD setTrackPathSelectionSkill_1(l_trackPathSelectionSkill) CLASS Driver
        Self:f_trackPathSelectionSkill := l_trackPathSelectionSkill
    RETURN NIL

    
METHOD getAggression_0() CLASS Driver
        RETURN Self:f_aggression

    
METHOD setAggression_1(l_aggression) CLASS Driver
        Self:f_aggression := l_aggression
    RETURN NIL



