// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS BasicProbabilityAIDataFactory INHERIT JObject
   MESSAGE initFields_BasicProbabilityAIDataFactory METHOD jm1()
   MESSAGE jinit_BasicProbabilityAIDataFactory_0 METHOD jm2()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS BasicProbabilityAIDataFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProbabilityAIDataFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProbabilityAIDataFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProbabilityAIDataFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProbabilityAIDataFactory
   BasicProbabilityAIDataFactory_jcls()
   RETURN Self

METHOD jm2() CLASS BasicProbabilityAIDataFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicProbabilityAIDataFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicProbabilityAIDataFactory
   LOCAL l_likelyhoodIntegerArray, l_smallIntegerSingletonFactory, l_repeatLikelyhoodIntegerArray, l_inputProbability
        l_likelyhoodIntegerArray := JR_NewArray2( JR_I32( Canvas_jcls():f_KEY_NUM9 + 1 ), 2, NIL )
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_likelyhoodIntegerArray[ Canvas_jcls():f_UP + 1 ][ 1 ] := l_smallIntegerSingletonFactory:getAt_1( 0 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_UP + 1 ][ 2 ] := l_smallIntegerSingletonFactory:getAt_1( 10 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_DOWN + 1 ][ 1 ] := l_smallIntegerSingletonFactory:getAt_1( 10 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_DOWN + 1 ][ 2 ] := l_smallIntegerSingletonFactory:getAt_1( 14 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_LEFT + 1 ][ 1 ] := l_smallIntegerSingletonFactory:getAt_1( 14 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_LEFT + 1 ][ 2 ] := l_smallIntegerSingletonFactory:getAt_1( 18 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_RIGHT + 1 ][ 1 ] := l_smallIntegerSingletonFactory:getAt_1( 18 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_RIGHT + 1 ][ 2 ] := l_smallIntegerSingletonFactory:getAt_1( 22 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM7 + 1 ][ 1 ] := l_smallIntegerSingletonFactory:getAt_1( 22 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM7 + 1 ][ 2 ] := l_smallIntegerSingletonFactory:getAt_1( 26 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM9 + 1 ][ 1 ] := l_smallIntegerSingletonFactory:getAt_1( 26 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM9 + 1 ][ 2 ] := l_smallIntegerSingletonFactory:getAt_1( 30 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM1 + 1 ][ 1 ] := l_smallIntegerSingletonFactory:getAt_1( 30 )
        l_likelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM1 + 1 ][ 2 ] := l_smallIntegerSingletonFactory:getAt_1( 40 )
        l_repeatLikelyhoodIntegerArray := JR_NewArray( JR_I32( Canvas_jcls():f_KEY_NUM9 + 1 ), NIL )
        l_repeatLikelyhoodIntegerArray[ Canvas_jcls():f_UP + 1 ] := l_smallIntegerSingletonFactory:getAt_1( 0 )
        l_repeatLikelyhoodIntegerArray[ Canvas_jcls():f_DOWN + 1 ] := l_smallIntegerSingletonFactory:getAt_1( 0 )
        l_repeatLikelyhoodIntegerArray[ Canvas_jcls():f_LEFT + 1 ] := l_smallIntegerSingletonFactory:getAt_1( 0 )
        l_repeatLikelyhoodIntegerArray[ Canvas_jcls():f_RIGHT + 1 ] := l_smallIntegerSingletonFactory:getAt_1( 0 )
        l_repeatLikelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM7 + 1 ] := l_smallIntegerSingletonFactory:getAt_1( 0 )
        l_repeatLikelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM9 + 1 ] := l_smallIntegerSingletonFactory:getAt_1( 0 )
        l_repeatLikelyhoodIntegerArray[ Canvas_jcls():f_KEY_NUM1 + 1 ] := l_smallIntegerSingletonFactory:getAt_1( 10 )
        l_inputProbability := InputProbability():jinit_InputProbability_4( l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, 42, NoTimeDelayHelper_jcls():f_SINGLETON )
        RETURN l_inputProbability:toHashtable_0()



