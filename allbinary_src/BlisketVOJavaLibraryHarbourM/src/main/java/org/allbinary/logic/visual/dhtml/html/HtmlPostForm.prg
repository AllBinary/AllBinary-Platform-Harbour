// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html
#include "hbclass.ch"

CREATE CLASS HtmlPostForm INHERIT HtmlForm
   METHOD initFields_HtmlPostForm()
   METHOD jinit_HtmlPostForm_1(l_action)
ENDCLASS

CREATE CLASS HtmlPostForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlPostForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlPostForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlPostForm_jstatics
   RETURN Self

METHOD initFields_HtmlPostForm() CLASS HtmlPostForm
   HtmlPostForm_jcls()
   RETURN Self

    
METHOD jinit_HtmlPostForm_1(l_action) CLASS HtmlPostForm
        ::HtmlForm:jinit_HtmlForm_1( l_action )
        ::initFields_HtmlPostForm()
        ::setPost_0()
   RETURN Self



