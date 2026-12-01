// Generated Code Do Not Modify
// package org.allbinary.media.image.search
#include "hbclass.ch"

CREATE CLASS StatisticalMatchConstraints INHERIT JObject
   MESSAGE initFields_StatisticalMatchConstraints METHOD jm1()
   METHOD jinit_StatisticalMatchConstraints_0()
ENDCLASS

CREATE CLASS StatisticalMatchConstraints_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StatisticalMatchConstraints_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StatisticalMatchConstraints_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StatisticalMatchConstraints_jstatics
   RETURN Self

METHOD jm1() CLASS StatisticalMatchConstraints
   StatisticalMatchConstraints_jcls()
   RETURN Self

    
METHOD jinit_StatisticalMatchConstraints_0() CLASS StatisticalMatchConstraints
   ::JObject:jinit_JObject_0()
   ::initFields_StatisticalMatchConstraints()
   RETURN Self



