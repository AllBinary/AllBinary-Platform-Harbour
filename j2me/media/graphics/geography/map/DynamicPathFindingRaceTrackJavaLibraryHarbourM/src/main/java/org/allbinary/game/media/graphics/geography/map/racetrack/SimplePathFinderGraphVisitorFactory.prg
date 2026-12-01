// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS SimplePathFinderGraphVisitorFactory INHERIT PathFinderGraphVisitorFactoryBase
   VAR f_edgeMinimum INIT 0
   VAR f_minPathWeight INIT 0
   VAR f_maxPathWeight INIT 0
   MESSAGE initFields_SimplePathFinderGraph_c056e70c1c METHOD jm1()
   MESSAGE jinit_SimplePathFinderGraphVisitorFactory_3 METHOD jm2(l_edgeMinimum, l_minPathWeight, l_maxPathWeight)
   METHOD getInstance_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS SimplePathFinderGraphVisitorFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimplePathFinderGraphVisitorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimplePathFinderGraphVisitorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimplePathFinderGraphVisitorFactory_jstatics
   RETURN Self

METHOD jm1() CLASS SimplePathFinderGraphVisitorFactory
   SimplePathFinderGraphVisitorFactory_jcls()
   RETURN Self

    
METHOD jm2(l_edgeMinimum, l_minPathWeight, l_maxPathWeight) CLASS SimplePathFinderGraphVisitorFactory
   ::PathFinderGraphVisitorFactoryBase:jinit_PathFinderGraphVisitorFactoryBase_0()
   ::initFields_SimplePathFinderGraph_c056e70c1c()
        Self:f_edgeMinimum := l_edgeMinimum
        Self:f_minPathWeight := l_minPathWeight
        Self:f_maxPathWeight := l_maxPathWeight
   RETURN Self

    
METHOD getInstance_1(l_geographicMapInterface) CLASS SimplePathFinderGraphVisitorFactory
        RETURN BasePathFinderGraphVisitor():jinit_BasePathFinderGraphVisitor_4( l_geographicMapInterface, Self:f_edgeMinimum, Self:f_minPathWeight, Self:f_maxPathWeight )



