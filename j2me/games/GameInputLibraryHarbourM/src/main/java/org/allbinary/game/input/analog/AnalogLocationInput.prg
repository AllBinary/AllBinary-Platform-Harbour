// Generated Code Do Not Modify
// package org.allbinary.game.input.analog
#include "hbclass.ch"

CREATE CLASS AnalogLocationInput INHERIT JObject
   VAR f_playerId INIT 0
   VAR f_customGPoint
   VAR f_rz INIT 0
   VAR f_rightTrigger INIT 0
   VAR f_leftTrigger INIT 0
   METHOD initFields_AnalogLocationInput()
   METHOD jinit_AnalogLocationInput_1(l_playerId)
   METHOD getPlayerId_0()
   METHOD getCustomGPoint_0()
   METHOD getRz_0()
   METHOD setRz_1(l_rz)
   METHOD getRightTrigger_0()
   METHOD setRightTrigger_1(l_rightTrigger)
   METHOD getLeftTrigger_0()
   METHOD setLeftTrigger_1(l_leftTrigger)
ENDCLASS

CREATE CLASS AnalogLocationInput_jstatics
   VAR f_NULL_ANALOG_LOCATION_INPUT
   METHOD jclinit()
ENDCLASS

FUNCTION AnalogLocationInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogLocationInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogLocationInput_jstatics
    ::f_NULL_ANALOG_LOCATION_INPUT := AnalogLocationInput():jinit_AnalogLocationInput_1( JR_I32( - ( 1 ) ) )
   RETURN Self

METHOD initFields_AnalogLocationInput() CLASS AnalogLocationInput
   AnalogLocationInput_jcls()
   RETURN Self

    
METHOD jinit_AnalogLocationInput_1(l_playerId) CLASS AnalogLocationInput
   ::JObject:jinit_JObject_0()
   ::initFields_AnalogLocationInput()
        Self:f_playerId := l_playerId
        Self:f_customGPoint := CustomGPoint():jinit_CustomGPoint_3( 0, 0, 0 )
   RETURN Self

    
METHOD getPlayerId_0() CLASS AnalogLocationInput
        RETURN Self:f_playerId

    
METHOD getCustomGPoint_0() CLASS AnalogLocationInput
        RETURN Self:f_customGPoint

    
METHOD getRz_0() CLASS AnalogLocationInput
        RETURN Self:f_rz

    
METHOD setRz_1(l_rz) CLASS AnalogLocationInput
        Self:f_rz := l_rz
    RETURN NIL

    
METHOD getRightTrigger_0() CLASS AnalogLocationInput
        RETURN Self:f_rightTrigger

    
METHOD setRightTrigger_1(l_rightTrigger) CLASS AnalogLocationInput
        Self:f_rightTrigger := l_rightTrigger
    RETURN NIL

    
METHOD getLeftTrigger_0() CLASS AnalogLocationInput
        RETURN Self:f_leftTrigger

    
METHOD setLeftTrigger_1(l_leftTrigger) CLASS AnalogLocationInput
        Self:f_leftTrigger := l_leftTrigger
    RETURN NIL



