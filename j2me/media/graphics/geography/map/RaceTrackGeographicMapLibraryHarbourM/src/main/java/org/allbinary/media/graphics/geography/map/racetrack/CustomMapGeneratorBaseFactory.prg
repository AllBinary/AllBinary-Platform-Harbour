// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS CustomMapGeneratorBaseFactory INHERIT JObject
   MESSAGE initFields_CustomMapGeneratorBaseFactory METHOD jm1()
   MESSAGE jinit_CustomMapGeneratorBaseFactory_0 METHOD jm2()
   METHOD create_1(l_raceTrackGeographicMap)
ENDCLASS

CREATE CLASS CustomMapGeneratorBaseFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CustomMapGeneratorBaseFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomMapGeneratorBaseFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomMapGeneratorBaseFactory_jstatics
    ::f_instance := CustomMapGeneratorBaseFactory():jinit_CustomMapGeneratorBaseFactory_0()
   RETURN Self

METHOD jm1() CLASS CustomMapGeneratorBaseFactory
   CustomMapGeneratorBaseFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS CustomMapGeneratorBaseFactory_jstatics
        RETURN CustomMapGeneratorBaseFactory_jcls():f_instance

    
METHOD jm2() CLASS CustomMapGeneratorBaseFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomMapGeneratorBaseFactory()
   RETURN Self

    
METHOD create_1(l_raceTrackGeographicMap) CLASS CustomMapGeneratorBaseFactory
        RETURN CustomMapGeneratorBase():jinit_CustomMapGeneratorBase_0()



