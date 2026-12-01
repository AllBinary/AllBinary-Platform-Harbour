// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS CustomMapGeneratorFactory INHERIT CustomMapGeneratorBaseFactory
   METHOD initFields_CustomMapGeneratorFactory()
   METHOD jinit_CustomMapGeneratorFactory_0()
   METHOD create_1(l_raceTrackGeographicMap)
ENDCLASS

CREATE CLASS CustomMapGeneratorFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomMapGeneratorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomMapGeneratorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomMapGeneratorFactory_jstatics
   RETURN Self

METHOD initFields_CustomMapGeneratorFactory() CLASS CustomMapGeneratorFactory
   CustomMapGeneratorFactory_jcls()
   RETURN Self

METHOD jinit_CustomMapGeneratorFactory_0() CLASS CustomMapGeneratorFactory
   ::CustomMapGeneratorBaseFactory:jinit_CustomMapGeneratorBaseFactory_0()
   ::initFields_CustomMapGeneratorFactory()
   RETURN Self

    
METHOD create_1(l_raceTrackGeographicMap) CLASS CustomMapGeneratorFactory
        RETURN CustomMapGenerator():jinit_CustomMapGenerator_1( l_raceTrackGeographicMap )



