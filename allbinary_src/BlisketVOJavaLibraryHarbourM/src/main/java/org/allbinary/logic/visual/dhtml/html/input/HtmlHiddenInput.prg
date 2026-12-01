// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlHiddenInput INHERIT JObject
   METHOD initFields_HtmlHiddenInput()
   METHOD jinit_HtmlHiddenInput_0()
ENDCLASS

CREATE CLASS HtmlHiddenInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlHiddenInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlHiddenInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlHiddenInput_jstatics
   RETURN Self

METHOD initFields_HtmlHiddenInput() CLASS HtmlHiddenInput
   HtmlHiddenInput_jcls()
   RETURN Self

    
METHOD jinit_HtmlHiddenInput_0() CLASS HtmlHiddenInput
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlHiddenInput()
   RETURN Self



