// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS AndroidKeyFactory INHERIT ActivityFractureUtil
   VAR f_logUtil
   VAR f_UNKNOWN
   VAR f_KEYCODE_BUTTON_L1
   VAR f_KEYCODE_BUTTON_R1
   VAR f_KEYCODE_BUTTON_THUMBR
   VAR f_KEYCODE_BUTTON_THUMBL
   VAR f_KEYCODE_BUTTON_START
   VAR f_KEYCODE_BUTTON_MODE
   VAR f_KEYCODE_BUTTON_B
   VAR f_KEYCODE_BUTTON_A
   VAR f_KEYCODE_BUTTON_X
   VAR f_KEYCODE_BUTTON_Y
   VAR f_KEYCODE_BUTTON_L2
   VAR f_KEYCODE_BUTTON_R2
   VAR f_KEYCODE_BUTTON_SELECT
   VAR f_KEYCODE_BUTTON_C
   VAR f_KEYCODE_BUTTON_Z
   VAR f_KEYCODE_BUTTON_1
   VAR f_KEYCODE_BUTTON_10
   VAR f_KEYCODE_BUTTON_11
   VAR f_KEYCODE_BUTTON_12
   VAR f_KEYCODE_BUTTON_13
   VAR f_KEYCODE_BUTTON_14
   VAR f_KEYCODE_BUTTON_15
   VAR f_KEYCODE_BUTTON_16
   VAR f_KEYCODE_BUTTON_2
   VAR f_KEYCODE_BUTTON_3
   VAR f_KEYCODE_BUTTON_4
   VAR f_KEYCODE_BUTTON_5
   VAR f_KEYCODE_BUTTON_6
   VAR f_KEYCODE_BUTTON_7
   VAR f_KEYCODE_BUTTON_8
   VAR f_KEYCODE_BUTTON_9
   VAR f_SOFT_LEFT
   VAR f_SOFT_RIGHT
   VAR f_HOME
   VAR f_BACK
   VAR f_CALL
   VAR f_ENDCALL
   VAR f_ZERO
   VAR f_ONE
   VAR f_TWO
   VAR f_THREE
   VAR f_FOUR
   VAR f_FIVE
   VAR f_SIX
   VAR f_SEVEN
   VAR f_EIGHT
   VAR f_NINE
   VAR f_STAR
   VAR f_POUND
   VAR f_DPAD_UP
   VAR f_DPAD_DOWN
   VAR f_DPAD_LEFT
   VAR f_DPAD_RIGHT
   VAR f_DPAD_CENTER
   VAR f_VOLUME_UP
   VAR f_VOLUME_DOWN
   VAR f_POWER
   VAR f_CAMERA
   VAR f_CLEAR
   VAR f_A
   VAR f_B
   VAR f_C
   VAR f_D
   VAR f_E
   VAR f_F
   VAR f_G
   VAR f_H
   VAR f_I
   VAR f_J
   VAR f_K
   VAR f_L
   VAR f_M
   VAR f_N
   VAR f_O
   VAR f_P
   VAR f_Q
   VAR f_R
   VAR f_S
   VAR f_T
   VAR f_U
   VAR f_V
   VAR f_W
   VAR f_X
   VAR f_Y
   VAR f_Z
   VAR f_COMMA
   VAR f_PERIOD
   VAR f_ALT_LEFT
   VAR f_ALT_RIGHT
   VAR f_SHIFT_LEFT
   VAR f_SHIFT_RIGHT
   VAR f_TAB
   VAR f_SPACE
   VAR f_SYM
   VAR f_EXPLORER
   VAR f_ENVELOPE
   VAR f_ENTER
   VAR f_DEL
   VAR f_GRAVE
   VAR f_MINUS
   VAR f_EQUALS
   VAR f_LEFT_BRACKET
   VAR f_RIGHT_BRACKET
   VAR f_BACKSLASH
   VAR f_SEMICOLON
   VAR f_APOSTROPHE
   VAR f_SLASH
   VAR f_AT
   VAR f_NUM
   VAR f_HEADSETHOOK
   VAR f_FOCUS
   VAR f_PLUS
   VAR f_MENU
   VAR f_NOTIFICATION
   VAR f_SEARCH
   METHOD initFields_AndroidKeyFactory()
   METHOD jinit_AndroidKeyFactory_0()
   METHOD init_0()
   METHOD isSubmission_1(l_input)
   METHOD isDelete_1(l_input)
   METHOD isBackSpace_1(l_input)
   METHOD isLeft_1(l_input)
   METHOD isRight_1(l_input)
   METHOD isUp_1(l_input)
   METHOD isDown_1(l_input)
   METHOD isEnter_1(l_input)
ENDCLASS

CREATE CLASS AndroidKeyFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidKeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidKeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidKeyFactory_jstatics
   RETURN Self

METHOD initFields_AndroidKeyFactory() CLASS AndroidKeyFactory
   AndroidKeyFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_UNKNOWN := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_UNKNOWN, e"UNKNOWN" )
    ::f_KEYCODE_BUTTON_L1 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_R1 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_THUMBR := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_THUMBL := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_START := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_MODE := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_B := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_A := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_X := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_Y := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_L2 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_R2 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_SELECT := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_C := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_Z := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_1 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_10 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_11 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_12 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_13 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_14 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_15 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_16 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_2 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_3 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_4 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_5 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_6 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_7 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_8 := Self:f_UNKNOWN
    ::f_KEYCODE_BUTTON_9 := Self:f_UNKNOWN
    ::f_SOFT_LEFT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SOFT_LEFT, e"SOFT_LEFT" )
    ::f_SOFT_RIGHT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SOFT_RIGHT, e"SOFT_RIGHT" )
    ::f_HOME := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_HOME, e"HOME" )
    ::f_BACK := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BACK, e"BACK" )
    ::f_CALL := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_CALL, e"CALL" )
    ::f_ENDCALL := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_ENDCALL, e"ENDCALL" )
    ::f_ZERO := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_0, CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
    ::f_ONE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_1, CommonPhoneStrings_jcls():getInstance_0():f_ONE )
    ::f_TWO := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_2, CommonPhoneStrings_jcls():getInstance_0():f_TWO )
    ::f_THREE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_3, CommonPhoneStrings_jcls():getInstance_0():f_THREE )
    ::f_FOUR := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_4, CommonPhoneStrings_jcls():getInstance_0():f_FOUR )
    ::f_FIVE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_5, CommonPhoneStrings_jcls():getInstance_0():f_FIVE )
    ::f_SIX := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_6, CommonPhoneStrings_jcls():getInstance_0():f_SIX )
    ::f_SEVEN := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_7, CommonPhoneStrings_jcls():getInstance_0():f_SEVEN )
    ::f_EIGHT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_8, CommonPhoneStrings_jcls():getInstance_0():f_EIGHT )
    ::f_NINE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_9, CommonPhoneStrings_jcls():getInstance_0():f_NINE )
    ::f_STAR := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_STAR, CommonPhoneStrings_jcls():getInstance_0():f_STAR )
    ::f_POUND := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_POUND, CommonPhoneStrings_jcls():getInstance_0():f_POUND )
    ::f_DPAD_UP := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_DPAD_UP, e"UP" )
    ::f_DPAD_DOWN := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_DPAD_DOWN, e"DOWN" )
    ::f_DPAD_LEFT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_DPAD_LEFT, e"LEFT" )
    ::f_DPAD_RIGHT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_DPAD_RIGHT, e"RIGHT" )
    ::f_DPAD_CENTER := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_DPAD_CENTER, e"CENTER" )
    ::f_VOLUME_UP := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_VOLUME_UP, e"VOLUME_UP" )
    ::f_VOLUME_DOWN := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_VOLUME_DOWN, e"VOLUME_DOWN" )
    ::f_POWER := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_POWER, e"POWER" )
    ::f_CAMERA := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_CAMERA, e"CAMERA" )
    ::f_CLEAR := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_CLEAR, e"CLEAR" )
    ::f_A := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_A, e"A" )
    ::f_B := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_B, e"B" )
    ::f_C := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_C, e"C" )
    ::f_D := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_D, e"D" )
    ::f_E := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_E, e"E" )
    ::f_F := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_F, e"F" )
    ::f_G := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_G, e"G" )
    ::f_H := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_H, e"H" )
    ::f_I := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_I, e"I" )
    ::f_J := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_J, e"J" )
    ::f_K := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_K, e"K" )
    ::f_L := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_L, e"L" )
    ::f_M := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_M, e"M" )
    ::f_N := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_N, e"N" )
    ::f_O := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_O, e"O" )
    ::f_P := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_P, e"P" )
    ::f_Q := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_Q, e"Q" )
    ::f_R := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_R, e"R" )
    ::f_S := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_S, e"S" )
    ::f_T := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_T, e"T" )
    ::f_U := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_U, e"U" )
    ::f_V := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_V, e"V" )
    ::f_W := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_W, e"W" )
    ::f_X := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_X, e"X" )
    ::f_Y := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_Y, e"Y" )
    ::f_Z := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_Z, e"Z" )
    ::f_COMMA := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_COMMA, e"COMMA" )
    ::f_PERIOD := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_PERIOD, AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
    ::f_ALT_LEFT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_ALT_LEFT, e"ALT_LEFT" )
    ::f_ALT_RIGHT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_ALT_RIGHT, e"ALT_RIGHT" )
    ::f_SHIFT_LEFT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SHIFT_LEFT, e"SHIFT_LEFT" )
    ::f_SHIFT_RIGHT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SHIFT_RIGHT, e"SHIFT_RIGHT" )
    ::f_TAB := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_TAB, e"TAB" )
    ::f_SPACE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SPACE, e"SPACE" )
    ::f_SYM := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SYM, e"SYM" )
    ::f_EXPLORER := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_EXPLORER, e"EXPLORER" )
    ::f_ENVELOPE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_ENVELOPE, e"ENVELOPE" )
    ::f_ENTER := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_ENTER, e"ENTER" )
    ::f_DEL := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_DEL, e"DEL" )
    ::f_GRAVE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_GRAVE, e"GRAVE" )
    ::f_MINUS := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_MINUS, e"MINUS" )
    ::f_EQUALS := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_EQUALS, e"EQUALS" )
    ::f_LEFT_BRACKET := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_LEFT_BRACKET, e"LEFT_BRACKET" )
    ::f_RIGHT_BRACKET := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_RIGHT_BRACKET, e"RIGHT_BRACKET" )
    ::f_BACKSLASH := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BACKSLASH, e"BACKSLASH" )
    ::f_SEMICOLON := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SEMICOLON, e"SEMICOLON" )
    ::f_APOSTROPHE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_APOSTROPHE, e"APOSTROPHE" )
    ::f_SLASH := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SLASH, e"SLASH" )
    ::f_AT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_AT, e"AT" )
    ::f_NUM := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_NUM, e"NUM" )
    ::f_HEADSETHOOK := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_HEADSETHOOK, e"HEADSETHOOK" )
    ::f_FOCUS := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_FOCUS, e"FOCUS" )
    ::f_PLUS := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_PLUS, e"PLUS" )
    ::f_MENU := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_MENU, e"MENU" )
    ::f_NOTIFICATION := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_NOTIFICATION, e"NOTIFICATION" )
    ::f_SEARCH := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_SEARCH, e"SEARCH" )
   RETURN Self

METHOD jinit_AndroidKeyFactory_0() CLASS AndroidKeyFactory
   ::ActivityFractureUtil:jinit_ActivityFractureUtil_0()
   ::initFields_AndroidKeyFactory()
   RETURN Self

    
METHOD init_0() CLASS AndroidKeyFactory
   LOCAL l_commonStrings
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( e"Start/End", Self, l_commonStrings:f_INIT )
    RETURN NIL

    
METHOD isSubmission_1(l_input) CLASS AndroidKeyFactory
        IF ( JR_Eq( l_input, Self:f_ENTER ) )
            RETURN .T.
        ELSEIF ( JR_Eq( l_input, Self:f_DPAD_CENTER ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isDelete_1(l_input) CLASS AndroidKeyFactory
        RETURN .F.

    
METHOD isBackSpace_1(l_input) CLASS AndroidKeyFactory
        IF ( JR_Eq( l_input, Self:f_DEL ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isLeft_1(l_input) CLASS AndroidKeyFactory
        IF ( JR_Eq( l_input, Self:f_DPAD_LEFT ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isRight_1(l_input) CLASS AndroidKeyFactory
        IF ( JR_Eq( l_input, Self:f_DPAD_RIGHT ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isUp_1(l_input) CLASS AndroidKeyFactory
        IF ( JR_Eq( l_input, Self:f_DPAD_UP ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isDown_1(l_input) CLASS AndroidKeyFactory
        IF ( JR_Eq( l_input, Self:f_DPAD_DOWN ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isEnter_1(l_input) CLASS AndroidKeyFactory
        IF ( JR_Eq( l_input, Self:f_DPAD_CENTER ) )
            RETURN .T.
        ELSEIF ( JR_Eq( l_input, Self:f_ENTER ) )
            RETURN .T.
        ELSEIF ( JR_Eq( l_input, Self:f_CALL ) )
            RETURN .T.
        ENDIF
        RETURN .F.



