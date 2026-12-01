// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html
#include "hbclass.ch"

CREATE CLASS HtmlButton INHERIT JObject
   METHOD initFields_HtmlButton()
   METHOD jinit_HtmlButton_0()
ENDCLASS

CREATE CLASS HtmlButton_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlButton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlButton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlButton_jstatics
   RETURN Self

METHOD initFields_HtmlButton() CLASS HtmlButton
   HtmlButton_jcls()
   RETURN Self

    
METHOD jinit_HtmlButton_0() CLASS HtmlButton
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlButton()
   RETURN Self



