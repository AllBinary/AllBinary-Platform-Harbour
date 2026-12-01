// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS KotlinUtil INHERIT JObject
   METHOD initFields_KotlinUtil()
   METHOD jinit_KotlinUtil_0()
ENDCLASS

CREATE CLASS KotlinUtil_jstatics
   METHOD jclinit()
   METHOD isKotlin_0()
   METHOD getShortName_0()
ENDCLASS

FUNCTION KotlinUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KotlinUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KotlinUtil_jstatics
   RETURN Self

METHOD initFields_KotlinUtil() CLASS KotlinUtil
   KotlinUtil_jcls()
   RETURN Self

METHOD jinit_KotlinUtil_0() CLASS KotlinUtil
   ::JObject:jinit_JObject_0()
   ::initFields_KotlinUtil()
   RETURN Self

    
METHOD isKotlin_0() CLASS KotlinUtil_jstatics
        RETURN .F.

    
METHOD getShortName_0() CLASS KotlinUtil_jstatics
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



