// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS ToDomHelper INHERIT JObject
   METHOD initFields_ToDomHelper()
   METHOD jinit_ToDomHelper_0()
ENDCLASS

CREATE CLASS ToDomHelper_jstatics
   METHOD jclinit()
   METHOD convertNull_1(l_value)
ENDCLASS

FUNCTION ToDomHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToDomHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToDomHelper_jstatics
   RETURN Self

METHOD initFields_ToDomHelper() CLASS ToDomHelper
   ToDomHelper_jcls()
   RETURN Self

    
METHOD jinit_ToDomHelper_0() CLASS ToDomHelper
   ::JObject:jinit_JObject_0()
   ::initFields_ToDomHelper()
   RETURN Self

    
METHOD convertNull_1(l_value) CLASS ToDomHelper_jstatics
        IF ( l_value == NIL )
            l_value := StringUtil_jcls():getInstance_0():f_NULL_STRING
        ENDIF
        RETURN l_value



