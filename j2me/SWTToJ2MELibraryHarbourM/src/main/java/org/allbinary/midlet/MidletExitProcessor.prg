// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS MidletExitProcessor INHERIT Processor
   VAR f_midlet
   METHOD initFields_MidletExitProcessor()
   METHOD jinit_MidletExitProcessor_1(l_midlet)
   METHOD process_0()
ENDCLASS

CREATE CLASS MidletExitProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MidletExitProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MidletExitProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MidletExitProcessor_jstatics
   RETURN Self

METHOD initFields_MidletExitProcessor() CLASS MidletExitProcessor
   MidletExitProcessor_jcls()
   RETURN Self

    
METHOD jinit_MidletExitProcessor_1(l_midlet) CLASS MidletExitProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_MidletExitProcessor()
        Self:f_midlet := l_midlet
   RETURN Self

    
METHOD process_0() CLASS MidletExitProcessor
        System_jcls():exit_1( 0 )
    RETURN NIL



