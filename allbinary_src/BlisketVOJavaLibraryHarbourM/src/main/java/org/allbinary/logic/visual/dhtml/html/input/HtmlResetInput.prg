// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlResetInput INHERIT JObject
   METHOD initFields_HtmlResetInput()
   METHOD jinit_HtmlResetInput_0()
ENDCLASS

CREATE CLASS HtmlResetInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlResetInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlResetInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlResetInput_jstatics
   RETURN Self

METHOD initFields_HtmlResetInput() CLASS HtmlResetInput
   HtmlResetInput_jcls()
   RETURN Self

    
METHOD jinit_HtmlResetInput_0() CLASS HtmlResetInput
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlResetInput()
   RETURN Self



