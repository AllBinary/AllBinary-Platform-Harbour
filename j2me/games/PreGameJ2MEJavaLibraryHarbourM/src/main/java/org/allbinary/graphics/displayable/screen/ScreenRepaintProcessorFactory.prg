// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS ScreenRepaintProcessorFactory INHERIT JObject
   MESSAGE initFields_ScreenRepaintProcessorFactory METHOD jm1()
   MESSAGE jinit_ScreenRepaintProcessorFactory_0 METHOD jm2()
   METHOD create_1(l_displayable)
ENDCLASS

CREATE CLASS ScreenRepaintProcessorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScreenRepaintProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenRepaintProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenRepaintProcessorFactory_jstatics
    ::f_instance := ScreenRepaintProcessorFactory():jinit_ScreenRepaintProcessorFactory_0()
   RETURN Self

METHOD jm1() CLASS ScreenRepaintProcessorFactory
   ScreenRepaintProcessorFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ScreenRepaintProcessorFactory_jstatics
        RETURN ScreenRepaintProcessorFactory_jcls():f_instance

    
METHOD jm2() CLASS ScreenRepaintProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenRepaintProcessorFactory()
   RETURN Self

    
METHOD create_1(l_displayable) CLASS ScreenRepaintProcessorFactory
        IF ( ! J2MEUtil_jcls():isJ2ME_0() )
            RETURN ScreenRepaintProcessor():jinit_ScreenRepaintProcessor_1( l_displayable )
        ELSE
            RETURN Processor_jcls():getInstance_0()
        ENDIF
    RETURN NIL



