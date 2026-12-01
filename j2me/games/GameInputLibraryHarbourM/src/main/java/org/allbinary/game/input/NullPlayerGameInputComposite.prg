// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS NullPlayerGameInputComposite INHERIT JObject
   MESSAGE initFields_NullPlayerGameInputComposite METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NullPlayerGameInputComposite_0 METHOD jm2()
   METHOD getName_0()
   METHOD processInput_1(l_layerManager)
   METHOD initInputProcessors_0()
   METHOD getPlayerGameInput_0()
ENDCLASS

CREATE CLASS NullPlayerGameInputComposite_jstatics
   VAR f_NULL_PLAYER_GAME_INPUT_COMPOSITE
   METHOD jclinit()
ENDCLASS

FUNCTION NullPlayerGameInputComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullPlayerGameInputComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullPlayerGameInputComposite_jstatics
    ::f_NULL_PLAYER_GAME_INPUT_COMPOSITE := NullPlayerGameInputComposite():jinit_NullPlayerGameInputComposite_0()
   RETURN Self

METHOD jm1() CLASS NullPlayerGameInputComposite
   NullPlayerGameInputComposite_jcls()
   RETURN Self

METHOD jifaces() CLASS NullPlayerGameInputComposite
   RETURN " PlayerGameInputCompositeInterface " + ::JObject:jifaces()

METHOD jm2() CLASS NullPlayerGameInputComposite
   ::JObject:jinit_JObject_0()
   ::initFields_NullPlayerGameInputComposite()
   RETURN Self

    
METHOD getName_0() CLASS NullPlayerGameInputComposite
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD processInput_1(l_layerManager) CLASS NullPlayerGameInputComposite
    RETURN NIL

    
METHOD initInputProcessors_0() CLASS NullPlayerGameInputComposite
    RETURN NIL

    
METHOD getPlayerGameInput_0() CLASS NullPlayerGameInputComposite
        RETURN NoPlayerGameInput_jcls():getInstance_0()



