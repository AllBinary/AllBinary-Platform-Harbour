// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html
#include "hbclass.ch"

CREATE CLASS HtmlTag INHERIT JObject
   VAR f_otherAttributes
   METHOD initFields_HtmlTag()
   METHOD jinit_HtmlTag_0()
   METHOD addAttribute_2(l_key, l_value)
ENDCLASS

CREATE CLASS HtmlTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlTag_jstatics
   RETURN Self

METHOD initFields_HtmlTag() CLASS HtmlTag
   HtmlTag_jcls()
   RETURN Self

    
METHOD jinit_HtmlTag_0() CLASS HtmlTag
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlTag()
        Self:f_otherAttributes := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

    
METHOD addAttribute_2(l_key, l_value) CLASS HtmlTag
        Self:f_otherAttributes:put_2( l_key, l_value )
    RETURN NIL



