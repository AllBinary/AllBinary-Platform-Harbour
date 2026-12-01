// Generated Code Do Not Modify
// package org.allbinary.logic.control.sort
#include "hbclass.ch"

CREATE CLASS StringComparator INHERIT JObject
   METHOD initFields_StringComparator()
   METHOD jifaces()
   METHOD jinit_StringComparator_0()
   METHOD compare_2(l_anyType, l_object2)
ENDCLASS

CREATE CLASS StringComparator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StringComparator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StringComparator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StringComparator_jstatics
   RETURN Self

METHOD initFields_StringComparator() CLASS StringComparator
   StringComparator_jcls()
   RETURN Self

METHOD jifaces() CLASS StringComparator
   RETURN " Comparator " + ::JObject:jifaces()

    
METHOD jinit_StringComparator_0() CLASS StringComparator
   ::JObject:jinit_JObject_0()
   ::initFields_StringComparator()
   RETURN Self

    
METHOD compare_2(l_anyType, l_object2) CLASS StringComparator
   LOCAL l_string, l_string2
        l_string := l_anyType
        l_string2 := l_object2
        RETURN l_string:compareTo_1( l_string2 )



