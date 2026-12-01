// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ResizableEmptyListener INHERIT JObject
   METHOD initFields_ResizableEmptyListener()
   METHOD jifaces()
   METHOD jinit_ResizableEmptyListener_0()
   METHOD onResizable_1(l_isResizable)
ENDCLASS

CREATE CLASS ResizableEmptyListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizableEmptyListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizableEmptyListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizableEmptyListener_jstatics
   RETURN Self

METHOD initFields_ResizableEmptyListener() CLASS ResizableEmptyListener
   ResizableEmptyListener_jcls()
   RETURN Self

METHOD jifaces() CLASS ResizableEmptyListener
   RETURN " ResizableListenerInterface " + ::JObject:jifaces()

METHOD jinit_ResizableEmptyListener_0() CLASS ResizableEmptyListener
   ::JObject:jinit_JObject_0()
   ::initFields_ResizableEmptyListener()
   RETURN Self

    
METHOD onResizable_1(l_isResizable) CLASS ResizableEmptyListener
    RETURN NIL



