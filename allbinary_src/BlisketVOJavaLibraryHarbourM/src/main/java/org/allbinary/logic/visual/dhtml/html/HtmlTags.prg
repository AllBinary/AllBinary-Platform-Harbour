// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html
#include "hbclass.ch"

CREATE CLASS HtmlTags INHERIT JObject
   VAR f_htmlTagVector
   METHOD initFields_HtmlTags()
   METHOD jinit_HtmlTags_0()
   METHOD get_1(l_index)
   METHOD add_1(l_htmlTag)
   METHOD size_0()
ENDCLASS

CREATE CLASS HtmlTags_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlTags_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlTags_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlTags_jstatics
   RETURN Self

METHOD initFields_HtmlTags() CLASS HtmlTags
   HtmlTags_jcls()
   RETURN Self

    
METHOD jinit_HtmlTags_0() CLASS HtmlTags
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlTags()
        Self:f_htmlTagVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD get_1(l_index) CLASS HtmlTags
        RETURN Self:f_htmlTagVector:get_1( l_index )

    
METHOD add_1(l_htmlTag) CLASS HtmlTags
        Self:f_htmlTagVector:add_1( l_htmlTag )
    RETURN NIL

    
METHOD size_0() CLASS HtmlTags
        RETURN Self:f_htmlTagVector:size_0()



