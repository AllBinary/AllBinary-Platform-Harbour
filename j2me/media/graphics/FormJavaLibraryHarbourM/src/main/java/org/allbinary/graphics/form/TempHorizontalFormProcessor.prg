// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS TempHorizontalFormProcessor INHERIT Processor
   VAR f_scrollCurrentSelectionForm
   MESSAGE initFields_TempHorizontalFormProcessor METHOD jm1()
   METHOD jinit_TempHorizontalFormProcessor_1(l_scrollCurrentSelectionForm)
   METHOD process_0()
ENDCLASS

CREATE CLASS TempHorizontalFormProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TempHorizontalFormProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TempHorizontalFormProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TempHorizontalFormProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS TempHorizontalFormProcessor
   TempHorizontalFormProcessor_jcls()
   RETURN Self

    
METHOD jinit_TempHorizontalFormProcessor_1(l_scrollCurrentSelectionForm) CLASS TempHorizontalFormProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_TempHorizontalFormProcessor()
        Self:f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
   RETURN Self

    
METHOD process_0() CLASS TempHorizontalFormProcessor
        Self:f_scrollCurrentSelectionForm:processTempHorizontalForm_0()
        Self:f_scrollCurrentSelectionForm:f_processor := Processor_jcls():getInstance_0()
    RETURN NIL



