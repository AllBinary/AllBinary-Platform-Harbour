// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS PathFinderGraphHackVisitorFactory INHERIT PathFinderGraphVisitorFactoryBase
   VAR f_edgeMinimum INIT 0
   VAR f_minPathWeight INIT 0
   VAR f_maxPathWeight INIT 0
   MESSAGE initFields_PathFinderGraphHackVisitorFactory METHOD jm1()
   MESSAGE jinit_PathFinderGraphHackVisitorFactory_3 METHOD jm2(l_edgeMinimum, l_minPathWeight, l_maxPathWeight)
   METHOD getInstance_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS PathFinderGraphHackVisitorFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFinderGraphHackVisitorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFinderGraphHackVisitorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFinderGraphHackVisitorFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PathFinderGraphHackVisitorFactory
   PathFinderGraphHackVisitorFactory_jcls()
   RETURN Self

    
METHOD jm2(l_edgeMinimum, l_minPathWeight, l_maxPathWeight) CLASS PathFinderGraphHackVisitorFactory
   ::PathFinderGraphVisitorFactoryBase:jinit_PathFinderGraphVisitorFactoryBase_0()
   ::initFields_PathFinderGraphHackVisitorFactory()
        Self:f_edgeMinimum := l_edgeMinimum
        Self:f_minPathWeight := l_minPathWeight
        Self:f_maxPathWeight := l_maxPathWeight
   RETURN Self

    
METHOD getInstance_1(l_geographicMapInterface) CLASS PathFinderGraphHackVisitorFactory
        RETURN PathFinderGraphHackVisitor():jinit_PathFinderGraphHackVisitor_4( l_geographicMapInterface, Self:f_edgeMinimum, Self:f_minPathWeight, Self:f_maxPathWeight )



