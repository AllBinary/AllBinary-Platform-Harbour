// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlCheckBoxInput INHERIT JObject
   METHOD initFields_HtmlCheckBoxInput()
   METHOD jinit_HtmlCheckBoxInput_0()
ENDCLASS

CREATE CLASS HtmlCheckBoxInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlCheckBoxInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlCheckBoxInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlCheckBoxInput_jstatics
   RETURN Self

METHOD initFields_HtmlCheckBoxInput() CLASS HtmlCheckBoxInput
   HtmlCheckBoxInput_jcls()
   RETURN Self

    
METHOD jinit_HtmlCheckBoxInput_0() CLASS HtmlCheckBoxInput
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlCheckBoxInput()
   RETURN Self



