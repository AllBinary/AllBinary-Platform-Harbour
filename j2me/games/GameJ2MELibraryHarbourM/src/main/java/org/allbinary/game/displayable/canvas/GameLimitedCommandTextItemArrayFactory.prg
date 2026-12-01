// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameLimitedCommandTextItemArrayFactory INHERIT JObject
   VAR f_commandTextItemArrayFactory
   MESSAGE initFields_GameLimitedCommandTex_488fcc77e5 METHOD jm1()
   MESSAGE jinit_GameLimitedCommandTextItem_75c267980f METHOD jm2()
   MESSAGE getCommandTextItemArrayFactory_0 METHOD jm3()
ENDCLASS

CREATE CLASS GameLimitedCommandTextItemArrayFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameLimitedCommandTextItemArrayFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameLimitedCommandTextItemArrayFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameLimitedCommandTextItemArrayFactory_jstatics
    ::f_instance := GameLimitedCommandTextItemArrayFactory():jinit_GameLimitedCommandTextItem_75c267980f()
   RETURN Self

METHOD jm1() CLASS GameLimitedCommandTextItemArrayFactory
   GameLimitedCommandTextItemArrayFactory_jcls()
    ::f_commandTextItemArrayFactory := CommandTextItemArrayFactory():jinit_CommandTextItemArrayFactory_1( LimitCommandsVisitor():jinit_LimitCommandsVisitor_0() )
   RETURN Self

METHOD jm2() CLASS GameLimitedCommandTextItemArrayFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameLimitedCommandTex_488fcc77e5()
   RETURN Self

    
METHOD getInstance_0() CLASS GameLimitedCommandTextItemArrayFactory_jstatics
        RETURN GameLimitedCommandTextItemArrayFactory_jcls():f_instance

    
METHOD jm3() CLASS GameLimitedCommandTextItemArrayFactory
        RETURN Self:f_commandTextItemArrayFactory



