// Generated Code Do Not Modify
// package org.allbinary.android.view
#include "hbclass.ch"

CREATE CLASS AllBinaryRenderer INHERIT JObject
   METHOD initFields_AllBinaryRenderer()
   METHOD jinit_AllBinaryRenderer_0()
   METHOD setRunnable_1(l_runnable)
   METHOD clearRunnable_0()
ENDCLASS

CREATE CLASS AllBinaryRenderer_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AllBinaryRenderer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryRenderer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryRenderer_jstatics
    ::f_instance := AllBinaryRenderer():jinit_AllBinaryRenderer_0()
   RETURN Self

METHOD initFields_AllBinaryRenderer() CLASS AllBinaryRenderer
   AllBinaryRenderer_jcls()
   RETURN Self

METHOD jinit_AllBinaryRenderer_0() CLASS AllBinaryRenderer
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryRenderer()
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryRenderer_jstatics
        RETURN AllBinaryRenderer_jcls():f_instance

    
METHOD setRunnable_1(l_runnable) CLASS AllBinaryRenderer
    RETURN NIL

    
METHOD clearRunnable_0() CLASS AllBinaryRenderer
    RETURN NIL



