// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS StartIntermissionProcessor INHERIT Processor
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_gameCanvas
   VAR f_WAIT INIT 0
   MESSAGE initFields_StartIntermissionProcessor METHOD jm1()
   METHOD jinit_StartIntermissionProcessor_1(l_gameCanvas)
   METHOD process_0()
ENDCLASS

CREATE CLASS StartIntermissionProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StartIntermissionProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StartIntermissionProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StartIntermissionProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS StartIntermissionProcessor
   StartIntermissionProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_WAIT := 5000
   RETURN Self

    
METHOD jinit_StartIntermissionProcessor_1(l_gameCanvas) CLASS StartIntermissionProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_StartIntermissionProcessor()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD process_0() CLASS StartIntermissionProcessor
        IF Self:f_gameCanvas:getStartIntermissionInterface_0():getTimeDelayHelper_0():isElapsedTNT_1( Self:f_WAIT )
            Self:f_logUtil:putF_3( e"Intermission End", Self, Self:f_commonStrings:f_PROCESS )
            Self:f_gameCanvas:getStartIntermissionInterface_0():setEnabled_1( .F. )
        ENDIF
    RETURN NIL



