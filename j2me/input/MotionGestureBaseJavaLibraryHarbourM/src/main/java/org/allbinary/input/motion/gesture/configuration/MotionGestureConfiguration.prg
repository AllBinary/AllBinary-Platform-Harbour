// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.configuration
#include "hbclass.ch"

CREATE CLASS MotionGestureConfiguration INHERIT JObject
   VAR f_diagonalMotionGestureAllowed INIT .F.
   VAR f_diagonalTolerance INIT 0
   VAR f_minimumMotionGesture INIT 0
   VAR f_button
   VAR f_color
   VAR f_executingActions INIT .F.
   VAR f_mouseButtonMask INIT 0
   VAR f_activeCommands
   MESSAGE initFields_MotionGestureConfiguration METHOD jm1()
   METHOD jinit_MotionGestureConfiguration_0()
   METHOD addMotionGestureAction_2(l_list, l_commandAction)
   METHOD clearMotionGestureAction_0()
   METHOD getAssociateCommandActionsList_0()
   METHOD isDiagonalMotionGestureAllowed_0()
   METHOD isExecutingActionsAllowed_0()
   METHOD setExecutingActionsAllowed_1(l_executingActionAllowed)
   METHOD setDiagonalMotionGestureAllowed_1(l_diagonalMotionGestureAllowed)
   METHOD getDiagonalTolerance_0()
   METHOD setDiagonalTolerance_1(l_diagonalTolerance)
   METHOD getMinimumMotionGesture_0()
   METHOD setMinimumMotionGesture_1(l_minimumMotionGesture)
   METHOD getButton_0()
   METHOD setButton_1(l_button)
   METHOD getColor_0()
   METHOD setColor_1(l_color)
   METHOD getMouseButtonMask_0()
   METHOD setMouseButtonMask_1(l_mouseButtonMask)
ENDCLASS

CREATE CLASS MotionGestureConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionGestureConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureConfiguration_jstatics
   RETURN Self

METHOD jm1() CLASS MotionGestureConfiguration
   MotionGestureConfiguration_jcls()
    ::f_diagonalMotionGestureAllowed := .T.
    ::f_diagonalTolerance := 7
    ::f_minimumMotionGesture := 9
    ::f_button := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_color := BasicColorFactory_jcls():getInstance_0():f_BLUE
    ::f_executingActions := .T.
    ::f_mouseButtonMask := 0
    ::f_activeCommands := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_MotionGestureConfiguration_0() CLASS MotionGestureConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_MotionGestureConfiguration()
   RETURN Self

    
METHOD addMotionGestureAction_2(l_list, l_commandAction) CLASS MotionGestureConfiguration
        Self:f_activeCommands:add_1( MotionGestureToMotionGestureActi_f3df488e41():jinit_MotionGestureToMotionGestu_622fe35baf( l_list, l_commandAction ) )
    RETURN NIL

    
METHOD clearMotionGestureAction_0() CLASS MotionGestureConfiguration
        Self:f_activeCommands:clear_0()
    RETURN NIL

    
METHOD getAssociateCommandActionsList_0() CLASS MotionGestureConfiguration
        RETURN Self:f_activeCommands

    
METHOD isDiagonalMotionGestureAllowed_0() CLASS MotionGestureConfiguration
        RETURN Self:f_diagonalMotionGestureAllowed

    
METHOD isExecutingActionsAllowed_0() CLASS MotionGestureConfiguration
        RETURN Self:f_executingActions

    
METHOD setExecutingActionsAllowed_1(l_executingActionAllowed) CLASS MotionGestureConfiguration
        Self:f_executingActions := l_executingActionAllowed
    RETURN NIL

    
METHOD setDiagonalMotionGestureAllowed_1(l_diagonalMotionGestureAllowed) CLASS MotionGestureConfiguration
        Self:f_diagonalMotionGestureAllowed := l_diagonalMotionGestureAllowed
    RETURN NIL

    
METHOD getDiagonalTolerance_0() CLASS MotionGestureConfiguration
        RETURN Self:f_diagonalTolerance

    
METHOD setDiagonalTolerance_1(l_diagonalTolerance) CLASS MotionGestureConfiguration
        Self:f_diagonalTolerance := l_diagonalTolerance
    RETURN NIL

    
METHOD getMinimumMotionGesture_0() CLASS MotionGestureConfiguration
        RETURN Self:f_minimumMotionGesture

    
METHOD setMinimumMotionGesture_1(l_minimumMotionGesture) CLASS MotionGestureConfiguration
        Self:f_minimumMotionGesture := l_minimumMotionGesture
    RETURN NIL

    
METHOD getButton_0() CLASS MotionGestureConfiguration
        RETURN Self:f_button

    
METHOD setButton_1(l_button) CLASS MotionGestureConfiguration
        Self:f_button := l_button
    RETURN NIL

    
METHOD getColor_0() CLASS MotionGestureConfiguration
        RETURN Self:f_color

    
METHOD setColor_1(l_color) CLASS MotionGestureConfiguration
        Self:f_color := l_color
    RETURN NIL

    
METHOD getMouseButtonMask_0() CLASS MotionGestureConfiguration
        RETURN Self:f_mouseButtonMask

    
METHOD setMouseButtonMask_1(l_mouseButtonMask) CLASS MotionGestureConfiguration
        Self:f_mouseButtonMask := l_mouseButtonMask
    RETURN NIL



