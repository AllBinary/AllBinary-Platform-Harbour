// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS ThemeComparator INHERIT JObject
   METHOD initFields_ThemeComparator()
   METHOD jifaces()
   METHOD jinit_ThemeComparator_0()
   METHOD compare_2(l_anyType, l_object2)
ENDCLASS

CREATE CLASS ThemeComparator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThemeComparator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemeComparator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemeComparator_jstatics
   RETURN Self

METHOD initFields_ThemeComparator() CLASS ThemeComparator
   ThemeComparator_jcls()
   RETURN Self

METHOD jifaces() CLASS ThemeComparator
   RETURN " Comparator " + ::JObject:jifaces()

    
METHOD jinit_ThemeComparator_0() CLASS ThemeComparator
   ::JObject:jinit_JObject_0()
   ::initFields_ThemeComparator()
   RETURN Self

    
METHOD compare_2(l_anyType, l_object2) CLASS ThemeComparator
   LOCAL l_string, l_string2
        l_string := l_anyType
        l_string2 := l_object2
        RETURN l_string:compareTo_1( l_string2 )



