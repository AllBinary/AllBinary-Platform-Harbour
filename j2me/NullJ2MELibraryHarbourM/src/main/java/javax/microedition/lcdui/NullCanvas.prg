// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include "hbclass.ch"

CREATE CLASS NullCanvas INHERIT Canvas
   METHOD initFields_NullCanvas()
   METHOD jinit_NullCanvas_0()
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
   METHOD destroy_0()
   METHOD setPaused_1(l_isPaused)
   METHOD pointerDragged_2(l_x, l_y)
   METHOD pointerPressed_2(l_x, l_y)
   METHOD pointerReleased_2(l_x, l_y)
ENDCLASS

CREATE CLASS NullCanvas_jstatics
   VAR f_NULL_CANVAS
   METHOD jclinit()
ENDCLASS

FUNCTION NullCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullCanvas_jstatics
    ::f_NULL_CANVAS := NullCanvas():jinit_NullCanvas_0()
   RETURN Self

METHOD initFields_NullCanvas() CLASS NullCanvas
   NullCanvas_jcls()
   RETURN Self

    
METHOD jinit_NullCanvas_0() CLASS NullCanvas
   ::Canvas:jinit_Canvas_0()
   ::initFields_NullCanvas()
   RETURN Self

    
METHOD setFullScreenMode_1(l_mode) CLASS NullCanvas
    RETURN NIL

    
METHOD sizeChanged_2(l_w, l_h) CLASS NullCanvas
    RETURN NIL

    
METHOD getCommandStack_0() CLASS NullCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isCommand_1(l_command) CLASS NullCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD addCommand_1(l_command) CLASS NullCanvas
    RETURN NIL

    
METHOD removeCommand_1(l_command) CLASS NullCanvas
    RETURN NIL

    
METHOD removeAllCommands_0() CLASS NullCanvas
    RETURN NIL

    
METHOD setCommandListener_1(l_l) CLASS NullCanvas
    RETURN NIL

    
METHOD getCustomCommandListener_0() CLASS NullCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isPaused_0() CLASS NullCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD removePauseCommand_0() CLASS NullCanvas
    RETURN NIL

    
METHOD pause_0() CLASS NullCanvas
    RETURN NIL

    
METHOD unPause_0() CLASS NullCanvas
    RETURN NIL

    
METHOD process_0() CLASS NullCanvas
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS NullCanvas
    RETURN NIL

    
METHOD destroy_0() CLASS NullCanvas
    RETURN NIL

    
METHOD setPaused_1(l_isPaused) CLASS NullCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD pointerDragged_2(l_x, l_y) CLASS NullCanvas
    RETURN NIL

    
METHOD pointerPressed_2(l_x, l_y) CLASS NullCanvas
    RETURN NIL

    
METHOD pointerReleased_2(l_x, l_y) CLASS NullCanvas
    RETURN NIL



