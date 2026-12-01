// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS InputProbability INHERIT JObject
   VAR f_likelyhoodIntegerArray
   VAR f_repeatLikelyhoodIntegerArray
   VAR f_max INIT 0
   VAR f_timeDelayHelper
   METHOD initFields_InputProbability()
   METHOD jinit_InputProbability_4(l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, l_max, l_timeDelayHelper)
   METHOD getLikelyhoodIntegerArray_0()
   METHOD getRepeatLikelyhoodIntegerArray_0()
   METHOD getMax_0()
   METHOD getTimeDelayHelper_0()
   METHOD toHashtable_0()
ENDCLASS

CREATE CLASS InputProbability_jstatics
   VAR f_INPUT_PROBABILITY
   METHOD jclinit()
ENDCLASS

FUNCTION InputProbability_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputProbability_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputProbability_jstatics
    ::f_INPUT_PROBABILITY := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
   RETURN Self

METHOD initFields_InputProbability() CLASS InputProbability
   InputProbability_jcls()
   RETURN Self

    
METHOD jinit_InputProbability_4(l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, l_max, l_timeDelayHelper) CLASS InputProbability
   ::JObject:jinit_JObject_0()
   ::initFields_InputProbability()
        Self:f_likelyhoodIntegerArray := l_likelyhoodIntegerArray
        Self:f_repeatLikelyhoodIntegerArray := l_repeatLikelyhoodIntegerArray
        Self:f_max := l_max
        Self:f_timeDelayHelper := l_timeDelayHelper
   RETURN Self

    
METHOD getLikelyhoodIntegerArray_0() CLASS InputProbability
        RETURN Self:f_likelyhoodIntegerArray

    
METHOD getRepeatLikelyhoodIntegerArray_0() CLASS InputProbability
        RETURN Self:f_repeatLikelyhoodIntegerArray

    
METHOD getMax_0() CLASS InputProbability
        RETURN Self:f_max

    
METHOD getTimeDelayHelper_0() CLASS InputProbability
        RETURN Self:f_timeDelayHelper

    
METHOD toHashtable_0() CLASS InputProbability
   LOCAL l_hashtable
        l_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_hashtable:put_2( InputProbability_jcls():f_INPUT_PROBABILITY, Self )
        RETURN l_hashtable



