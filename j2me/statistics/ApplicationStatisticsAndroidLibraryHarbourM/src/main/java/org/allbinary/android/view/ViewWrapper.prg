// Generated Code Do Not Modify
// package org.allbinary.android.view
#include "hbclass.ch"

CREATE CLASS ViewWrapper INHERIT BaseViewWrapper
   VAR f_view
   METHOD initFields_ViewWrapper()
   METHOD jinit_ViewWrapper_1(l_view)
   METHOD invalidate_0()
   METHOD postInvalidate_0()
ENDCLASS

CREATE CLASS ViewWrapper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewWrapper_jstatics
   RETURN Self

METHOD initFields_ViewWrapper() CLASS ViewWrapper
   ViewWrapper_jcls()
   RETURN Self

    
METHOD jinit_ViewWrapper_1(l_view) CLASS ViewWrapper
   ::BaseViewWrapper:jinit_BaseViewWrapper_0()
   ::initFields_ViewWrapper()
        Self:f_view := l_view
   RETURN Self

    
METHOD invalidate_0() CLASS ViewWrapper
        Self:f_view:invalidate_0()
    RETURN NIL

    
METHOD postInvalidate_0() CLASS ViewWrapper
        Self:f_view:postInvalidate_0()
    RETURN NIL



