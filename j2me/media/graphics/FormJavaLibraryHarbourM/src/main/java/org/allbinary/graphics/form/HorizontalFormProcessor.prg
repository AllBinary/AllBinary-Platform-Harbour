// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS HorizontalFormProcessor INHERIT Processor
   VAR f_scrollCurrentSelectionForm
   METHOD initFields_HorizontalFormProcessor()
   METHOD jinit_HorizontalFormProcessor_1(l_scrollCurrentSelectionForm)
   METHOD process_0()
ENDCLASS

CREATE CLASS HorizontalFormProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontalFormProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontalFormProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontalFormProcessor_jstatics
   RETURN Self

METHOD initFields_HorizontalFormProcessor() CLASS HorizontalFormProcessor
   HorizontalFormProcessor_jcls()
   RETURN Self

    
METHOD jinit_HorizontalFormProcessor_1(l_scrollCurrentSelectionForm) CLASS HorizontalFormProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_HorizontalFormProcessor()
        Self:f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
   RETURN Self

    
METHOD process_0() CLASS HorizontalFormProcessor
        Self:f_scrollCurrentSelectionForm:processHorizontalForm_0()
        Self:f_scrollCurrentSelectionForm:f_processor := Processor_jcls():getInstance_0()
    RETURN NIL



