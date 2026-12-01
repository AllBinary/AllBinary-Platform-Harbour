// Generated Code Do Not Modify
// package org.allbinary.game.tick
#include "hbclass.ch"

CREATE CLASS NullTickable INHERIT JObject
   VAR f_NAME
   METHOD initFields_NullTickable()
   METHOD jifaces()
   METHOD jinit_NullTickable_0()
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD getName_0()
ENDCLASS

CREATE CLASS NullTickable_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullTickable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullTickable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullTickable_jstatics
    ::f_SINGLETON := NullTickable():jinit_NullTickable_0()
   RETURN Self

METHOD initFields_NullTickable() CLASS NullTickable
   NullTickable_jcls()
    ::f_NAME := e"NulLTickable"
   RETURN Self

METHOD jifaces() CLASS NullTickable
   RETURN " TickableInterface " + ::JObject:jifaces()

METHOD jinit_NullTickable_0() CLASS NullTickable
   ::JObject:jinit_JObject_0()
   ::initFields_NullTickable()
   RETURN Self

    
METHOD getInstance_0() CLASS NullTickable_jstatics
        RETURN NullTickable_jcls():f_SINGLETON

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS NullTickable
    RETURN NIL

    
METHOD getName_0() CLASS NullTickable
        RETURN Self:f_NAME



