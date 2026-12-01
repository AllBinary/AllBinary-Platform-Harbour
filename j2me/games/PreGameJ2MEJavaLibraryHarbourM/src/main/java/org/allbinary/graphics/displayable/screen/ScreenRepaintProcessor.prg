// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS ScreenRepaintProcessor INHERIT Processor
   VAR f_displayable
   METHOD initFields_ScreenRepaintProcessor()
   METHOD jinit_ScreenRepaintProcessor_1(l_displayable)
   METHOD process_0()
ENDCLASS

CREATE CLASS ScreenRepaintProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScreenRepaintProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenRepaintProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenRepaintProcessor_jstatics
   RETURN Self

METHOD initFields_ScreenRepaintProcessor() CLASS ScreenRepaintProcessor
   ScreenRepaintProcessor_jcls()
   RETURN Self

    
METHOD jinit_ScreenRepaintProcessor_1(l_displayable) CLASS ScreenRepaintProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_ScreenRepaintProcessor()
        Self:f_displayable := l_displayable
   RETURN Self

    
METHOD process_0() CLASS ScreenRepaintProcessor
        ScreenRepaintUtil_jcls():repaint_1( Self:f_displayable )
    RETURN NIL



