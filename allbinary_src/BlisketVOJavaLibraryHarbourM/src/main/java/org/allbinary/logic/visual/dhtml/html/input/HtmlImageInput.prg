// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlImageInput INHERIT JObject
   METHOD initFields_HtmlImageInput()
   METHOD jinit_HtmlImageInput_0()
ENDCLASS

CREATE CLASS HtmlImageInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlImageInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlImageInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlImageInput_jstatics
   RETURN Self

METHOD initFields_HtmlImageInput() CLASS HtmlImageInput
   HtmlImageInput_jcls()
   RETURN Self

    
METHOD jinit_HtmlImageInput_0() CLASS HtmlImageInput
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlImageInput()
   RETURN Self



