// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS AnalogInputBuilder INHERIT JObject
   METHOD initFields_AnalogInputBuilder()
   METHOD jinit_AnalogInputBuilder_0()
   METHOD disable_2(l_inputProcessorArray, l_collidableDestroyableDamageableLayer)
   METHOD enable_2(l_inputProcessorArray, l_collidableDestroyableDamageableLayer)
ENDCLASS

CREATE CLASS AnalogInputBuilder_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnalogInputBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogInputBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogInputBuilder_jstatics
    ::f_instance := AnalogInputBuilder():jinit_AnalogInputBuilder_0()
   RETURN Self

METHOD initFields_AnalogInputBuilder() CLASS AnalogInputBuilder
   AnalogInputBuilder_jcls()
   RETURN Self

METHOD jinit_AnalogInputBuilder_0() CLASS AnalogInputBuilder
   ::JObject:jinit_JObject_0()
   ::initFields_AnalogInputBuilder()
   RETURN Self

    
METHOD getInstance_0() CLASS AnalogInputBuilder_jstatics
        RETURN AnalogInputBuilder_jcls():f_instance

    
METHOD disable_2(l_inputProcessorArray, l_collidableDestroyableDamageableLayer) CLASS AnalogInputBuilder
        l_inputProcessorArray[ Canvas_jcls():f_UP + 1 ] := SpecialUpGameInputProcessor():jinit_SpecialUpGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_DOWN + 1 ] := SpecialDownGameInputProcessor():jinit_SpecialDownGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_RIGHT + 1 ] := SpecialRightGameInputProcessor():jinit_SpecialRightGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_LEFT + 1 ] := SpecialLeftGameInputProcessor():jinit_SpecialLeftGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_KEY_NUM0 + 1 ] := Special1GameInputProcessor():jinit_Special1GameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_KEY_NUM5 + 1 ] := Special3GameInputProcessor():jinit_Special3GameInputProcessor_1( l_collidableDestroyableDamageableLayer )
    RETURN NIL

    
METHOD enable_2(l_inputProcessorArray, l_collidableDestroyableDamageableLayer) CLASS AnalogInputBuilder
        l_inputProcessorArray[ Canvas_jcls():f_UP + 1 ] := SpecialAnalogUpGameInputProcessor():jinit_SpecialAnalogUpGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_DOWN + 1 ] := SpecialAnalogDownGameInputProcessor():jinit_SpecialAnalogDownGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_RIGHT + 1 ] := SpecialAnalogRightGameInputProcessor():jinit_SpecialAnalogRightGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_LEFT + 1 ] := SpecialAnalogLeftGameInputProcessor():jinit_SpecialAnalogLeftGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_KEY_NUM0 + 1 ] := SpecialAnalogLeftTriggerGameInputProcessor():jinit_SpecialAnalogLeftTriggerGa_bf30bafb1e( l_collidableDestroyableDamageableLayer )
        l_inputProcessorArray[ Canvas_jcls():f_KEY_NUM5 + 1 ] := SpecialAnalogRightTriggerGameInputProcessor():jinit_SpecialAnalogRightTriggerG_4843ea5fc7( l_collidableDestroyableDamageableLayer )
    RETURN NIL



