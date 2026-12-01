// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceFactory INHERIT JObject
   MESSAGE initFields_ArtificialIntelligenceFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ArtificialIntelligenceFactory_0 METHOD jm2()
   METHOD getInstance_1(l_anyType)
ENDCLASS

CREATE CLASS ArtificialIntelligenceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceFactory
   ArtificialIntelligenceFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ArtificialIntelligenceFactory
   RETURN " ArtificialIntelligenceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS ArtificialIntelligenceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ArtificialIntelligenceFactory()
   RETURN Self

    
METHOD getInstance_1(l_anyType) CLASS ArtificialIntelligenceFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



