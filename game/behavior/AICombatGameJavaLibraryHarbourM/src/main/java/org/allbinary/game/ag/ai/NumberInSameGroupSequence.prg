// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS NumberInSameGroupSequence INHERIT JObject
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE
   VAR f_NUMBER_ON_SAME_TEAM_SEQUENCE
   METHOD initFields_NumberInSameGroupSequence()
   METHOD jinit_NumberInSameGroupSequence_0()
ENDCLASS

CREATE CLASS NumberInSameGroupSequence_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NumberInSameGroupSequence_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberInSameGroupSequence_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberInSameGroupSequence_jstatics
   RETURN Self

METHOD initFields_NumberInSameGroupSequence() CLASS NumberInSameGroupSequence
   NumberInSameGroupSequence_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NumberInSameGroupSequence_jstatics
        RETURN NumberInSameGroupSequence():jinit_NumberInSameGroupSequence_0()

    
METHOD jinit_NumberInSameGroupSequence_0() CLASS NumberInSameGroupSequence
   LOCAL l_smallIntegerSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NumberInSameGroupSequence()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO := l_smallIntegerSingletonFactory:getAt_1( 100 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE := l_smallIntegerSingletonFactory:getAt_1( 101 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO := l_smallIntegerSingletonFactory:getAt_1( 102 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE := l_smallIntegerSingletonFactory:getAt_1( 103 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR := l_smallIntegerSingletonFactory:getAt_1( 104 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE := l_smallIntegerSingletonFactory:getAt_1( 105 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX := l_smallIntegerSingletonFactory:getAt_1( 106 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN := l_smallIntegerSingletonFactory:getAt_1( 107 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT := l_smallIntegerSingletonFactory:getAt_1( 108 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE := l_smallIntegerSingletonFactory:getAt_1( 109 )
        Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE := { Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT, Self:f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE }
   RETURN Self



