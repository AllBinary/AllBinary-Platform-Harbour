// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFinderGraphVisitorFactoryBase INHERIT JObject
   MESSAGE initFields_PathFinderGraphVisitorFactoryBase METHOD jm1()
   MESSAGE jinit_PathFinderGraphVisitorFactoryBase_0 METHOD jm2()
   METHOD getInstance_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS PathFinderGraphVisitorFactoryBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFinderGraphVisitorFactoryBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFinderGraphVisitorFactoryBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFinderGraphVisitorFactoryBase_jstatics
   RETURN Self

METHOD jm1() CLASS PathFinderGraphVisitorFactoryBase
   PathFinderGraphVisitorFactoryBase_jcls()
   RETURN Self

METHOD jm2() CLASS PathFinderGraphVisitorFactoryBase
   ::JObject:jinit_JObject_0()
   ::initFields_PathFinderGraphVisitorFactoryBase()
   RETURN Self

    
METHOD getInstance_1(l_geographicMapInterface) CLASS PathFinderGraphVisitorFactoryBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



