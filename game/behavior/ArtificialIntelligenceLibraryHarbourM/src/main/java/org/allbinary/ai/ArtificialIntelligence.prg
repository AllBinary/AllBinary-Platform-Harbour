// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligence INHERIT JObject
   METHOD initFields_ArtificialIntelligence()
   METHOD jifaces()
   METHOD jinit_ArtificialIntelligence_0()
   METHOD processAI_1(l_layerManager)
   METHOD getId_0()
ENDCLASS

CREATE CLASS ArtificialIntelligence_jstatics
   VAR f_AI_ID INIT 2
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ArtificialIntelligence_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligence_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligence_jstatics
    ::f_instance := ArtificialIntelligence():jinit_ArtificialIntelligence_0()
   RETURN Self

METHOD initFields_ArtificialIntelligence() CLASS ArtificialIntelligence
   ArtificialIntelligence_jcls()
   RETURN Self

METHOD jifaces() CLASS ArtificialIntelligence
   RETURN " ArtificialIntelligenceInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS ArtificialIntelligence_jstatics
        RETURN ArtificialIntelligence_jcls():f_instance

    
METHOD jinit_ArtificialIntelligence_0() CLASS ArtificialIntelligence
   ::JObject:jinit_JObject_0()
   ::initFields_ArtificialIntelligence()
   RETURN Self

    
METHOD processAI_1(l_layerManager) CLASS ArtificialIntelligence
    RETURN NIL

    
METHOD getId_0() CLASS ArtificialIntelligence
        RETURN 1



