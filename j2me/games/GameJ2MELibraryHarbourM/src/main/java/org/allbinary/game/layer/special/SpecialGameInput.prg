// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialGameInput INHERIT JObject
   METHOD initFields_SpecialGameInput()
   METHOD jifaces()
   METHOD jinit_SpecialGameInput_0()
   METHOD up_0()
   METHOD down_0()
   METHOD right_0()
   METHOD left_0()
   METHOD strafeLeft_0()
   METHOD strafeRight_0()
   METHOD fire_2(l_layerManager, l_gameKeyEvent)
   METHOD special1_2(l_layerManager, l_gameKeyEvent)
   METHOD special2_2(l_layerManager, l_gameKeyEvent)
   METHOD special3_2(l_layerManager, l_gameKeyEvent)
   METHOD special4_2(l_layerManager, l_gameKeyEvent)
   METHOD special5_2(l_layerManager, l_gameKeyEvent)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS SpecialGameInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialGameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialGameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialGameInput_jstatics
   RETURN Self

METHOD initFields_SpecialGameInput() CLASS SpecialGameInput
   SpecialGameInput_jcls()
   RETURN Self

METHOD jifaces() CLASS SpecialGameInput
   RETURN " SpecialGameInputInterface " + ::JObject:jifaces()

METHOD jinit_SpecialGameInput_0() CLASS SpecialGameInput
   ::JObject:jinit_JObject_0()
   ::initFields_SpecialGameInput()
   RETURN Self

    
METHOD up_0() CLASS SpecialGameInput
    RETURN NIL

    
METHOD down_0() CLASS SpecialGameInput
    RETURN NIL

    
METHOD right_0() CLASS SpecialGameInput
    RETURN NIL

    
METHOD left_0() CLASS SpecialGameInput
    RETURN NIL

    
METHOD strafeLeft_0() CLASS SpecialGameInput
    RETURN NIL

    
METHOD strafeRight_0() CLASS SpecialGameInput
    RETURN NIL

    
METHOD fire_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInput
    RETURN NIL

    
METHOD special1_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInput
    RETURN NIL

    
METHOD special2_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInput
    RETURN NIL

    
METHOD special3_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInput
    RETURN NIL

    
METHOD special4_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInput
    RETURN NIL

    
METHOD special5_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInput
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS SpecialGameInput
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS SpecialGameInput
    RETURN NIL



