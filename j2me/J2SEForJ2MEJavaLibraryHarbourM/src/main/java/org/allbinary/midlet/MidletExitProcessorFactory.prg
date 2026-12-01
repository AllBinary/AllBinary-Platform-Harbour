// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS MidletExitProcessorFactory INHERIT JObject
   MESSAGE initFields_MidletExitProcessorFactory METHOD jm1()
   METHOD jinit_MidletExitProcessorFactory_0()
   METHOD getExitInstance_1(l_midlet)
ENDCLASS

CREATE CLASS MidletExitProcessorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MidletExitProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MidletExitProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MidletExitProcessorFactory_jstatics
    ::f_instance := MidletExitProcessorFactory():jinit_MidletExitProcessorFactory_0()
   RETURN Self

METHOD jm1() CLASS MidletExitProcessorFactory
   MidletExitProcessorFactory_jcls()
   RETURN Self

METHOD jinit_MidletExitProcessorFactory_0() CLASS MidletExitProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MidletExitProcessorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS MidletExitProcessorFactory_jstatics
        RETURN MidletExitProcessorFactory_jcls():f_instance

    
METHOD getExitInstance_1(l_midlet) CLASS MidletExitProcessorFactory
        IF ( AppletUtil_jcls():isAppletLoader_1( l_midlet ) .OR. J2MEUtil_jcls():isJ2ME_0() )
            RETURN Processor_jcls():getInstance_0()
        ELSE
            RETURN MidletExitProcessor():jinit_MidletExitProcessor_1( l_midlet )
        ENDIF
    RETURN NIL



