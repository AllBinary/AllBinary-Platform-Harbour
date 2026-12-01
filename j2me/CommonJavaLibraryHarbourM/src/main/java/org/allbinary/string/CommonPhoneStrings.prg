// Generated Code Do Not Modify
// package org.allbinary.string
#include "hbclass.ch"

CREATE CLASS CommonPhoneStrings INHERIT JObject
   VAR f_UP
   VAR f_DOWN
   VAR f_LEFT
   VAR f_RIGHT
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
   VAR f_POUND
   VAR f_STAR
   VAR f_FIRE
   METHOD initFields_CommonPhoneStrings()
   METHOD jinit_CommonPhoneStrings_0()
ENDCLASS

CREATE CLASS CommonPhoneStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommonPhoneStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonPhoneStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonPhoneStrings_jstatics
    ::f_instance := CommonPhoneStrings():jinit_CommonPhoneStrings_0()
   RETURN Self

METHOD initFields_CommonPhoneStrings() CLASS CommonPhoneStrings
   CommonPhoneStrings_jcls()
    ::f_UP := e"UP"
    ::f_DOWN := e"DOWN"
    ::f_LEFT := e"LEFT"
    ::f_RIGHT := e"RIGHT"
    ::f_ZERO := e"0"
    ::f_ONE := e"1"
    ::f_TWO := e"2"
    ::f_THREE := e"3"
    ::f_FOUR := e"4"
    ::f_FIVE := e"5"
    ::f_SIX := e"6"
    ::f_SEVEN := e"7"
    ::f_EIGHT := e"8"
    ::f_NINE := e"9"
    ::f_POUND := e"#"
    ::f_STAR := e"*"
    ::f_FIRE := e"FIRE"
   RETURN Self

METHOD jinit_CommonPhoneStrings_0() CLASS CommonPhoneStrings
   ::JObject:jinit_JObject_0()
   ::initFields_CommonPhoneStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS CommonPhoneStrings_jstatics
        RETURN CommonPhoneStrings_jcls():f_instance



