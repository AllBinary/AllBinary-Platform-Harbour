// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html
#include "hbclass.ch"

CREATE CLASS HtmlAnchor INHERIT JObject
   METHOD initFields_HtmlAnchor()
   METHOD jinit_HtmlAnchor_0()
ENDCLASS

CREATE CLASS HtmlAnchor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlAnchor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlAnchor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlAnchor_jstatics
   RETURN Self

METHOD initFields_HtmlAnchor() CLASS HtmlAnchor
   HtmlAnchor_jcls()
   RETURN Self

    
METHOD jinit_HtmlAnchor_0() CLASS HtmlAnchor
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlAnchor()
   RETURN Self



