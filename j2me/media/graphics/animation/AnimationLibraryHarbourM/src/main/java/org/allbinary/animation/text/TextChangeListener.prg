// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS TextChangeListener INHERIT JObject
   METHOD initFields_TextChangeListener()
   METHOD jinit_TextChangeListener_0()
   METHOD onMeasure_0()
ENDCLASS

CREATE CLASS TextChangeListener_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TextChangeListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextChangeListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextChangeListener_jstatics
    ::f_instance := TextChangeListener():jinit_TextChangeListener_0()
   RETURN Self

METHOD initFields_TextChangeListener() CLASS TextChangeListener
   TextChangeListener_jcls()
   RETURN Self

METHOD jinit_TextChangeListener_0() CLASS TextChangeListener
   ::JObject:jinit_JObject_0()
   ::initFields_TextChangeListener()
   RETURN Self

    
METHOD getInstance_0() CLASS TextChangeListener_jstatics
        RETURN TextChangeListener_jcls():f_instance

    
METHOD onMeasure_0() CLASS TextChangeListener
    RETURN NIL



