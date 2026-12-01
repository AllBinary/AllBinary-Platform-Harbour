// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoLimitedCommandTextItemArrayFactory INHERIT JObject
   VAR f_commandTextItemArrayFactory
   MESSAGE initFields_DemoLimitedCommandTex_12beeb6d96 METHOD jm1()
   MESSAGE jinit_DemoLimitedCommandTextItem_70a59fe580 METHOD jm2()
   MESSAGE getCommandTextItemArrayFactory_0 METHOD jm3()
ENDCLASS

CREATE CLASS DemoLimitedCommandTextItemArrayFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DemoLimitedCommandTextItemArrayFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoLimitedCommandTextItemArrayFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoLimitedCommandTextItemArrayFactory_jstatics
    ::f_instance := DemoLimitedCommandTextItemArrayFactory():jinit_DemoLimitedCommandTextItem_70a59fe580()
   RETURN Self

METHOD jm1() CLASS DemoLimitedCommandTextItemArrayFactory
   DemoLimitedCommandTextItemArrayFactory_jcls()
    ::f_commandTextItemArrayFactory := CommandTextItemArrayFactory():jinit_CommandTextItemArrayFactory_1( LimitCommandsVisitor():jinit_LimitCommandsVisitor_0() )
   RETURN Self

METHOD jm2() CLASS DemoLimitedCommandTextItemArrayFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DemoLimitedCommandTex_12beeb6d96()
   RETURN Self

    
METHOD getInstance_0() CLASS DemoLimitedCommandTextItemArrayFactory_jstatics
        RETURN DemoLimitedCommandTextItemArrayFactory_jcls():f_instance

    
METHOD jm3() CLASS DemoLimitedCommandTextItemArrayFactory
        RETURN Self:f_commandTextItemArrayFactory



