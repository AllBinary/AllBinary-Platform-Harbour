// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS PlayerGameInputGameLayer INHERIT AllBinaryGameLayer
   VAR f_playerGameInput
   METHOD initFields_PlayerGameInputGameLayer()
   METHOD jifaces()
   METHOD jinit_PlayerGameInputGameLayer_1(l_playerInputId)
   METHOD getPlayerGameInput_0()
   METHOD initInputProcessors_0()
   METHOD processInput_1(l_myManager)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS PlayerGameInputGameLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerGameInputGameLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerGameInputGameLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerGameInputGameLayer_jstatics
   RETURN Self

METHOD initFields_PlayerGameInputGameLayer() CLASS PlayerGameInputGameLayer
   PlayerGameInputGameLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS PlayerGameInputGameLayer
   RETURN " PlayerGameInputCompositeInterface " + ::AllBinaryGameLayer:jifaces()

    
METHOD jinit_PlayerGameInputGameLayer_1(l_playerInputId) CLASS PlayerGameInputGameLayer
   LOCAL l_canvasStrings
        ::AllBinaryGameLayer:jinit_AllBinaryGameLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 0, 0 ), StaticViewPosition():jinit_StaticViewPosition_3( 0, 0, 0 ) )
        ::initFields_PlayerGameInputGameLayer()
        Self:f_playerGameInput := PlayerGameInput():jinit_PlayerGameInput_3( ::getGameKeyEventList_0(), BasicArrayListD():jinit_BasicArrayListD_0(), l_playerInputId )
        l_canvasStrings := CanvasStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( e"Danger Danger Danger: Should Not Be Called Except For Testing Input", Self, l_canvasStrings:f_PAINT )
   RETURN Self

    
METHOD getPlayerGameInput_0() CLASS PlayerGameInputGameLayer
        RETURN Self:f_playerGameInput

    
METHOD initInputProcessors_0() CLASS PlayerGameInputGameLayer
    RETURN NIL

    
METHOD processInput_1(l_myManager) CLASS PlayerGameInputGameLayer
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS PlayerGameInputGameLayer
    RETURN NIL



