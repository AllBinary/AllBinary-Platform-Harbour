// Generated Code Do Not Modify
// package org.allbinary.media.image.search
#include "hbclass.ch"

CREATE CLASS ImageComparisonSearchConstraintsInterface INHERIT JObject
   MESSAGE jinit_ImageComparisonSearchConst_a84debe696 METHOD jm1()
   MESSAGE getStatisticalMatchConstraintsVector_0 METHOD jm2()
ENDCLASS

CREATE CLASS ImageComparisonSearchConstraintsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonSearchConstraintsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonSearchConstraintsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonSearchConstraintsInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ImageComparisonSearchConstraintsInterface
   RETURN Self

    
METHOD jm2() CLASS ImageComparisonSearchConstraintsInterface
   Break( JR_AbstractMethod( "getStatisticalMatchConstraintsVector" ) )
   RETURN NIL



