// Generated Code Do Not Modify
// package org.allbinary.android.view
#include "hbclass.ch"

CREATE CLASS BaseViewWrapper INHERIT JObject
   METHOD initFields_BaseViewWrapper()
   METHOD jinit_BaseViewWrapper_0()
   METHOD invalidate_0()
   METHOD postInvalidate_0()
ENDCLASS

CREATE CLASS BaseViewWrapper_jstatics
   VAR f_NULL_VIEW_WRAPPER
   METHOD jclinit()
ENDCLASS

FUNCTION BaseViewWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseViewWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseViewWrapper_jstatics
    ::f_NULL_VIEW_WRAPPER := BaseViewWrapper():jinit_BaseViewWrapper_0()
   RETURN Self

METHOD initFields_BaseViewWrapper() CLASS BaseViewWrapper
   BaseViewWrapper_jcls()
   RETURN Self

METHOD jinit_BaseViewWrapper_0() CLASS BaseViewWrapper
   ::JObject:jinit_JObject_0()
   ::initFields_BaseViewWrapper()
   RETURN Self

    
METHOD invalidate_0() CLASS BaseViewWrapper
    RETURN NIL

    
METHOD postInvalidate_0() CLASS BaseViewWrapper
    RETURN NIL



