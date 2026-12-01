// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameInputMappingInstructionsCanvas INHERIT GameCommandCanvas
   VAR f_drawStringUtil
   VAR f_TITLE
   VAR f_instructions
   VAR f_colorFillPaintable
   VAR f_anchor INIT 0
   MESSAGE initFields_GameInputMappingInstr_8ff54cb924 METHOD jm1()
   MESSAGE jinit_GameInputMappingInstructionsCanvas_2 METHOD jm2(l_commandListener, l_allBinaryGameLayerManager)
   METHOD initCommands_1(l_cmdListener)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS GameInputMappingInstructionsCanvas_jstatics
   VAR f_DISPLAY
   VAR f_CLOSE
   VAR f_NAME INIT e"GameInputMappingInstructionsCanvas"
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputMappingInstructionsCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMappingInstructionsCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMappingInstructionsCanvas_jstatics
    ::f_DISPLAY := Command():jinit_Command_4( e"Help", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_CLOSE := Command():jinit_Command_4( e"Close", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
   RETURN Self

METHOD jm1() CLASS GameInputMappingInstructionsCanvas
   GameInputMappingInstructionsCanvas_jcls()
    ::f_drawStringUtil := DrawStringUtil_jcls():getInstance_0()
    ::f_TITLE := e"Input Instructions"
    ::f_instructions := { e"Add Input Mapping:", e"1. Select the desired action by generating a currently defined input for a given action.", e"(Example: Press the '1' key to select the Fire action)", e"2. Make the newly desired input for the selected action.", e"(Example: Press 'f' to add it to the selected action)", e"Note: If the input is already mapped to another action then it will not be added. You", e"will need to deleted from the other action before adding it to another.", e"Warning: Not all keys map for a given platform and show as Unknown.", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, e"Remove Input Mapping:", e"1. Select the desired action by generating a currently defined input for a given action.", e"(Example: Press the key '1' to select the Fire action)", e"2. Select a mapped input for the selected action.", e"(Example: Press the key '1' to select the '1' key input for the selected Fire action)", e"3. Press the Delete Key." }
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jm2(l_commandListener, l_allBinaryGameLayerManager) CLASS GameInputMappingInstructionsCanvas
        ::GameCommandCanvas:jinit_GameCommandCanvas_4( l_commandListener, GameInputMappingInstructionsCanvas_jcls():f_NAME, l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), l_allBinaryGameLayerManager:getForegroundBasicColor_0() )
        ::initFields_GameInputMappingInstr_8ff54cb924()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_colorFillPaintable := ColorFillPaintableFactory_jcls():getInstance_0():getInstance_2( l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), .F. )
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS GameInputMappingInstructionsCanvas
        ::removeAllCommands_0()
        ::addCommand_1( GameInputMappingInstructionsCanvas_jcls():f_CLOSE )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS GameInputMappingInstructionsCanvas
   LOCAL l_halfWidth, l_beginWidth
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_colorFillPaintable:paint_1( l_graphics )
        l_halfWidth := Self:f_displayInfo:getLastHalfWidth_0()
        l_beginWidth := (hb_bitShift( l_graphics:getFont_0():stringWidth_1( Self:f_TITLE ), - hb_bitAnd( 1, 31 ) ))
        l_graphics:setColor_1( Self:f_foregroundColor )
        l_graphics:drawString_4( Self:f_TITLE, JR_I32( l_halfWidth - l_beginWidth ), Self:f_fontHeight, Self:f_anchor )
        Self:f_drawStringUtil:drawCenterStrings_6( l_graphics, Self:f_instructions, Self:f_displayInfo:getLastWidth_0(), Self:f_fontHeight, l_halfWidth, ( 3 * Self:f_fontHeight ) )
        ::GameCommandCanvas:paint_1( l_graphics )
    RETURN NIL



