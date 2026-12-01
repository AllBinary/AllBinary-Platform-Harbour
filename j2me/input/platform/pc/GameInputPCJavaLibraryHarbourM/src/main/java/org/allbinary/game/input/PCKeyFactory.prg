// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PCKeyFactory INHERIT JObject
   VAR f_keyEventWrapper
   VAR f_UNKNOWN
   VAR f_ENTER
   VAR f__A
   VAR f__B
   VAR f__C
   VAR f__D
   VAR f__E
   VAR f__F
   VAR f__G
   VAR f__H
   VAR f__I
   VAR f__J
   VAR f__K
   VAR f__L
   VAR f__M
   VAR f__N
   VAR f__O
   VAR f__P
   VAR f__Q
   VAR f__R
   VAR f__S
   VAR f__T
   VAR f__U
   VAR f__V
   VAR f__W
   VAR f__X
   VAR f__Y
   VAR f__Z
   VAR f_a
   VAR f_b
   VAR f_c
   VAR f_d
   VAR f_e
   VAR f_f
   VAR f_g
   VAR f_h
   VAR f_i
   VAR f_j
   VAR f_k
   VAR f_l
   VAR f_m
   VAR f_n
   VAR f_o
   VAR f_p
   VAR f_q
   VAR f_r
   VAR f_s
   VAR f_t
   VAR f_u
   VAR f_v
   VAR f_w
   VAR f_x
   VAR f_y
   VAR f_z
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
   VAR f_DPAD_UP
   VAR f_DPAD_DOWN
   VAR f_DPAD_LEFT
   VAR f_DPAD_RIGHT
   VAR f_DPAD_UP2
   VAR f_DPAD_DOWN2
   VAR f_DPAD_LEFT2
   VAR f_DPAD_RIGHT2
   VAR f_COMMA
   VAR f_SPACE
   VAR f_DEL
   VAR f_STAR
   VAR f_QUESTION
   VAR f_PERIOD
   VAR f_ESCAPE
   VAR f_BACK_SPACE
   METHOD initFields_PCKeyFactory()
   METHOD jinit_PCKeyFactory_0()
   METHOD isSubmission_1(l_input)
   METHOD isDelete_1(l_input)
   METHOD isBackSpace_1(l_input)
   METHOD isUp_1(l_input)
   METHOD isDown_1(l_input)
   METHOD isLeft_1(l_input)
   METHOD isRight_1(l_input)
   METHOD isEnter_1(l_input)
ENDCLASS

CREATE CLASS PCKeyFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PCKeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCKeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCKeyFactory_jstatics
    ::f_SINGLETON := PCKeyFactory():jinit_PCKeyFactory_0()
   RETURN Self

METHOD initFields_PCKeyFactory() CLASS PCKeyFactory
   PCKeyFactory_jcls()
    ::f_keyEventWrapper := ABKeyEventWrapper_jcls():getInstance_0()
    ::f_UNKNOWN := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_UNDEFINED, e"UNKNOWN" )
    ::f_ENTER := PCGameKey():jinit_PCGameKey_2( 5, e"Enter" )
    ::f__A := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_A, e"A" )
    ::f__B := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_B, e"B" )
    ::f__C := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_C, e"C" )
    ::f__D := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_D, e"D" )
    ::f__E := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_E, e"E" )
    ::f__F := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_F, e"F" )
    ::f__G := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_G, e"G" )
    ::f__H := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_H, e"H" )
    ::f__I := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_I, e"I" )
    ::f__J := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_J, e"J" )
    ::f__K := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_K, e"K" )
    ::f__L := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_L, e"L" )
    ::f__M := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_M, e"M" )
    ::f__N := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_N, e"N" )
    ::f__O := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_O, e"O" )
    ::f__P := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_P, e"P" )
    ::f__Q := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_Q, e"Q" )
    ::f__R := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_R, e"R" )
    ::f__S := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_S, e"S" )
    ::f__T := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_T, e"T" )
    ::f__U := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_U, e"U" )
    ::f__V := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_V, e"V" )
    ::f__W := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_W, e"W" )
    ::f__X := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_X, e"X" )
    ::f__Y := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_Y, e"Y" )
    ::f__Z := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_Z, e"Z" )
    ::f_a := PCGameKey():jinit_PCGameKey_2( 97, e"a" )
    ::f_b := PCGameKey():jinit_PCGameKey_2( 98, e"b" )
    ::f_c := PCGameKey():jinit_PCGameKey_2( 99, e"c" )
    ::f_d := PCGameKey():jinit_PCGameKey_2( 100, e"d" )
    ::f_e := PCGameKey():jinit_PCGameKey_2( 101, e"e" )
    ::f_f := PCGameKey():jinit_PCGameKey_2( 102, e"f" )
    ::f_g := PCGameKey():jinit_PCGameKey_2( 103, e"g" )
    ::f_h := PCGameKey():jinit_PCGameKey_2( 104, e"h" )
    ::f_i := PCGameKey():jinit_PCGameKey_2( 105, e"i" )
    ::f_j := PCGameKey():jinit_PCGameKey_2( 106, e"j" )
    ::f_k := PCGameKey():jinit_PCGameKey_2( 107, e"k" )
    ::f_l := PCGameKey():jinit_PCGameKey_2( 108, e"l" )
    ::f_m := PCGameKey():jinit_PCGameKey_2( 109, e"m" )
    ::f_n := PCGameKey():jinit_PCGameKey_2( 110, e"n" )
    ::f_o := PCGameKey():jinit_PCGameKey_2( 111, e"o" )
    ::f_p := PCGameKey():jinit_PCGameKey_2( 112, e"p" )
    ::f_q := PCGameKey():jinit_PCGameKey_2( 113, e"q" )
    ::f_r := PCGameKey():jinit_PCGameKey_2( 114, e"r" )
    ::f_s := PCGameKey():jinit_PCGameKey_2( 115, e"s" )
    ::f_t := PCGameKey():jinit_PCGameKey_2( 116, e"t" )
    ::f_u := PCGameKey():jinit_PCGameKey_2( 117, e"u" )
    ::f_v := PCGameKey():jinit_PCGameKey_2( 118, e"v" )
    ::f_w := PCGameKey():jinit_PCGameKey_2( 119, e"w" )
    ::f_x := PCGameKey():jinit_PCGameKey_2( 120, PositionStrings_jcls():getInstance_0():f_X )
    ::f_y := PCGameKey():jinit_PCGameKey_2( 121, PositionStrings_jcls():getInstance_0():f_Y )
    ::f_z := PCGameKey():jinit_PCGameKey_2( 122, e"z" )
    ::f_ZERO := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_0, CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
    ::f_ONE := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_1, CommonPhoneStrings_jcls():getInstance_0():f_ONE )
    ::f_TWO := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_2, CommonPhoneStrings_jcls():getInstance_0():f_TWO )
    ::f_THREE := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_3, CommonPhoneStrings_jcls():getInstance_0():f_THREE )
    ::f_FOUR := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_4, CommonPhoneStrings_jcls():getInstance_0():f_FOUR )
    ::f_FIVE := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_5, CommonPhoneStrings_jcls():getInstance_0():f_FIVE )
    ::f_SIX := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_6, CommonPhoneStrings_jcls():getInstance_0():f_SIX )
    ::f_SEVEN := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_7, CommonPhoneStrings_jcls():getInstance_0():f_SEVEN )
    ::f_EIGHT := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_8, CommonPhoneStrings_jcls():getInstance_0():f_EIGHT )
    ::f_NINE := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_9, CommonPhoneStrings_jcls():getInstance_0():f_NINE )
    ::f_DPAD_UP := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_UP, CommonPhoneStrings_jcls():getInstance_0():f_UP )
    ::f_DPAD_DOWN := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_DOWN, CommonPhoneStrings_jcls():getInstance_0():f_DOWN )
    ::f_DPAD_LEFT := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_LEFT, CommonPhoneStrings_jcls():getInstance_0():f_LEFT )
    ::f_DPAD_RIGHT := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_RIGHT, CommonPhoneStrings_jcls():getInstance_0():f_RIGHT )
    ::f_DPAD_UP2 := Self:f_DPAD_UP
    ::f_DPAD_DOWN2 := Self:f_DPAD_DOWN
    ::f_DPAD_LEFT2 := Self:f_DPAD_LEFT
    ::f_DPAD_RIGHT2 := Self:f_DPAD_RIGHT
    ::f_COMMA := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_COMMA, e"COMMA" )
    ::f_SPACE := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_SPACE, e"SPACE" )
    ::f_DEL := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_DELETE, e"DEL" )
    ::f_STAR := PCGameKey():jinit_PCGameKey_2( 42, CommonPhoneStrings_jcls():getInstance_0():f_STAR )
    ::f_QUESTION := PCGameKey():jinit_PCGameKey_2( 47, e"?" )
    ::f_PERIOD := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_PERIOD, CommonSeps_jcls():getInstance_0():f_PERIOD )
    ::f_ESCAPE := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_ESCAPE, e"Esc" )
    ::f_BACK_SPACE := PCGameKey():jinit_PCGameKey_2( Self:f_keyEventWrapper:f_VK_BACK_SPACE, e"Backspace" )
   RETURN Self

METHOD jinit_PCKeyFactory_0() CLASS PCKeyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PCKeyFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PCKeyFactory_jstatics
        RETURN PCKeyFactory_jcls():f_SINGLETON

    
METHOD isSubmission_1(l_input) CLASS PCKeyFactory
        IF ( JR_Eq( l_input, Self:f_ENTER ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isDelete_1(l_input) CLASS PCKeyFactory
        IF ( JR_Eq( l_input, Self:f_DEL ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isBackSpace_1(l_input) CLASS PCKeyFactory
        IF ( JR_Eq( l_input, Self:f_BACK_SPACE ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isUp_1(l_input) CLASS PCKeyFactory
        IF ( ( JR_Eq( l_input, Self:f_DPAD_UP ) ) .OR. ( JR_Eq( l_input, Self:f_DPAD_UP2 ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isDown_1(l_input) CLASS PCKeyFactory
        IF ( ( JR_Eq( l_input, Self:f_DPAD_DOWN ) ) .OR. ( JR_Eq( l_input, Self:f_DPAD_DOWN2 ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isLeft_1(l_input) CLASS PCKeyFactory
        IF ( ( JR_Eq( l_input, Self:f_DPAD_LEFT ) ) .OR. ( JR_Eq( l_input, Self:f_DPAD_LEFT2 ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isRight_1(l_input) CLASS PCKeyFactory
        IF ( ( JR_Eq( l_input, Self:f_DPAD_RIGHT ) ) .OR. ( JR_Eq( l_input, Self:f_DPAD_RIGHT2 ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isEnter_1(l_input) CLASS PCKeyFactory
        IF ( JR_Eq( l_input, Self:f_ENTER ) )
            RETURN .T.
        ENDIF
        RETURN .F.



