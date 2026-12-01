// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS VerticalFormProcessor INHERIT Processor
   VAR f_scrollCurrentSelectionForm
   METHOD initFields_VerticalFormProcessor()
   METHOD jinit_VerticalFormProcessor_1(l_scrollCurrentSelectionForm)
   METHOD process_0()
ENDCLASS

CREATE CLASS VerticalFormProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VerticalFormProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VerticalFormProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VerticalFormProcessor_jstatics
   RETURN Self

METHOD initFields_VerticalFormProcessor() CLASS VerticalFormProcessor
   VerticalFormProcessor_jcls()
   RETURN Self

    
METHOD jinit_VerticalFormProcessor_1(l_scrollCurrentSelectionForm) CLASS VerticalFormProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_VerticalFormProcessor()
        Self:f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
   RETURN Self

    
METHOD process_0() CLASS VerticalFormProcessor
        Self:f_scrollCurrentSelectionForm:processVerticalForm_0()
        Self:f_scrollCurrentSelectionForm:f_processor := Processor_jcls():getInstance_0()
    RETURN NIL



