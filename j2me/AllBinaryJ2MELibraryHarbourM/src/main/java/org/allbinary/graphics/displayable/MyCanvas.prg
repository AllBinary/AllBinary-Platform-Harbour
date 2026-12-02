// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS MyCanvas INHERIT Canvas
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_canvasStrings
   VAR f_stringUtil
   VAR f_displayInfo
   VAR f_name
   VAR f_childNameList
   VAR f_commandStack
   VAR f_commandListener
   VAR f_paused INIT .F.
   VAR f_touchME
   METHOD initFields_MyCanvas()
   METHOD jifaces()
   METHOD jinit_MyCanvas_2(l_name, l_childNameList)
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD setFullScreenMode_1(l_mode)
   METHOD sizeChanged_2(l_w, l_h)
   METHOD getCommandStack_0()
   METHOD isCommand_1(l_command)
   METHOD addCommand_1(l_command)
   METHOD removeCommand_1(l_command)
   METHOD removeAllCommands_0()
   METHOD setCommandListener_1(l_l)
   METHOD getCustomCommandListener_0()
   METHOD isPaused_0()
   METHOD removePauseCommand_0()
   METHOD pause_0()
   METHOD unPause_0()
   METHOD process_0()
   METHOD paint_1(l_graphics)
   METHOD draw_1_Graphics(l_graphics)
   METHOD hasChild_1(l_displayable)
   METHOD destroy_0()
   METHOD setPaused_1(l_isPaused)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId)
   METHOD pointerDragged_2(l_x, l_y)
   METHOD pointerPressed_2(l_x, l_y)
   METHOD pointerReleased_2(l_x, l_y)
   METHOD nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume)
   METHOD draw_1_GL(a1)
   METHOD draw_1(a1)
ENDCLASS

CREATE CLASS MyCanvas_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyCanvas_jstatics
   RETURN Self

METHOD initFields_MyCanvas() CLASS MyCanvas
   MyCanvas_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_canvasStrings := CanvasStrings_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_commandListener := NullCommandListener_jcls():f_NULL_COMMAND_LISTENER
    ::f_touchME := TouchJ2ME():jinit_TouchJ2ME_0()
   RETURN Self

METHOD jifaces() CLASS MyCanvas
   RETURN " DisplayableInterface MyCommandInterface " + ::Canvas:jifaces()

    
METHOD jinit_MyCanvas_2(l_name, l_childNameList) CLASS MyCanvas
   ::Canvas:jinit_Canvas_0()
   ::initFields_MyCanvas()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_displayInfo:update_2( Self, Self:f_canvasStrings:f_CONSTRUCTOR )
        Self:f_name := l_name
        Self:f_childNameList := l_childNameList
        Self:f_commandStack := StdUtil_jcls():getInstance_0():createStack_0()
   RETURN Self

    
METHOD getWidth_0() CLASS MyCanvas
        RETURN ::Canvas:getWidth_0()

    
METHOD getHeight_0() CLASS MyCanvas
        RETURN ::Canvas:getHeight_0()

    
METHOD setFullScreenMode_1(l_mode) CLASS MyCanvas
        ::Canvas:setFullScreenMode_1( l_mode )
        Self:f_displayInfo:update_2( Self, Self:f_canvasStrings:f_SET_FULL_SCREEN_MODE )
    RETURN NIL

    
METHOD sizeChanged_2(l_w, l_h) CLASS MyCanvas
        Self:f_displayInfo:update_2( Self, Self:f_canvasStrings:f_SIZE_CHANGED )
    RETURN NIL

    
METHOD getCommandStack_0() CLASS MyCanvas
        RETURN Self:f_commandStack

    
METHOD isCommand_1(l_command) CLASS MyCanvas
        RETURN Self:f_commandStack:contains_1( l_command )

    
METHOD addCommand_1(l_command) CLASS MyCanvas
        IF ( ! Self:f_commandStack:contains_1( l_command ) )
            Self:f_commandStack:push_1( l_command )
            ::Canvas:addCommand_1( l_command )
        ENDIF
    RETURN NIL

    
METHOD removeCommand_1(l_command) CLASS MyCanvas
        Self:f_commandStack:removeElement_1( l_command )
        ::Canvas:removeCommand_1( l_command )
    RETURN NIL

    
METHOD removeAllCommands_0() CLASS MyCanvas
   LOCAL l_size, l_index, jvforN80609
        l_size := Self:f_commandStack:size_0()
        l_index := 0
        jvforN80609 := .T.
        DO WHILE IIF( jvforN80609, ( jvforN80609 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::Canvas:removeCommand_1( Self:f_commandStack:pop_0() )
        ENDDO
    RETURN NIL

    
METHOD setCommandListener_1(l_l) CLASS MyCanvas
        ::Canvas:setCommandListener_1( l_l )
        Self:f_commandListener := l_l
    RETURN NIL

    
METHOD getCustomCommandListener_0() CLASS MyCanvas
        RETURN Self:f_commandListener

    
METHOD isPaused_0() CLASS MyCanvas
        RETURN Self:f_paused

    
METHOD removePauseCommand_0() CLASS MyCanvas
        ::removeCommand_1( MyCommandsFactory_jcls():getInstance_0():f_PAUSE_COMMAND )
    RETURN NIL

    
METHOD pause_0() CLASS MyCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_canvasStrings:f_PAUSE )
        ::removePauseCommand_0()
        ::addCommand_1( MyCommandsFactory_jcls():getInstance_0():f_RESUME_COMMAND )
        ::setPaused_1( .T. )
    RETURN NIL

    
METHOD unPause_0() CLASS MyCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_canvasStrings:f_UN_PAUSE )
        ::removeCommand_1( MyCommandsFactory_jcls():getInstance_0():f_RESUME_COMMAND )
        ::addCommand_1( MyCommandsFactory_jcls():getInstance_0():f_PAUSE_COMMAND )
        ::setPaused_1( .F. )
    RETURN NIL

    
METHOD process_0() CLASS MyCanvas
        Self:f_displayInfo:process_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS MyCanvas
    RETURN NIL

    
METHOD draw_1_Graphics(l_graphics) CLASS MyCanvas
    RETURN NIL

    
METHOD hasChild_1(l_displayable) CLASS MyCanvas
        RETURN Self:f_childNameList:contains_1( l_displayable:f_name )

    
METHOD destroy_0() CLASS MyCanvas
        Self:f_logUtil:putF_3( e"Destroyed MyCanvas", Self, e"destroy" )
    RETURN NIL

    
METHOD setPaused_1(l_isPaused) CLASS MyCanvas
        Self:f_paused := l_isPaused
    RETURN NIL

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS MyCanvas
    RETURN NIL

    
METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId) CLASS MyCanvas
    RETURN NIL

    
METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId) CLASS MyCanvas
    RETURN NIL

    
METHOD pointerDragged_2(l_x, l_y) CLASS MyCanvas
        Self:f_touchME:pointerDragged_2( l_x, l_y )
    RETURN NIL

    
METHOD pointerPressed_2(l_x, l_y) CLASS MyCanvas
        Self:f_touchME:pointerPressed_2( l_x, l_y )
    RETURN NIL

    
METHOD pointerReleased_2(l_x, l_y) CLASS MyCanvas
        Self:f_touchME:pointerReleased_2( l_x, l_y )
    RETURN NIL

    
METHOD nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume) CLASS MyCanvas
    RETURN NIL


METHOD draw_1_GL(a1) CLASS MyCanvas
    RETURN __objSendMsg( ::Canvas, "draw_1", a1 )

METHOD draw_1(a1) CLASS MyCanvas
    IF JR_IsA(a1, "Graphics")
        RETURN ::draw_1_Graphics(a1)
    ENDIF
    RETURN ::draw_1_GL(a1)


