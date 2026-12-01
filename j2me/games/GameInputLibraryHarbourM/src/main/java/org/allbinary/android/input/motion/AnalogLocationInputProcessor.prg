// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS AnalogLocationInputProcessor INHERIT JObject
   MESSAGE initFields_AnalogLocationInputProcessor METHOD jm1()
   MESSAGE jinit_AnalogLocationInputProcessor_0 METHOD jm2()
   METHOD process_2(l_allbinaryLayerManager, l_analogLocationInput)
ENDCLASS

CREATE CLASS AnalogLocationInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnalogLocationInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogLocationInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogLocationInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS AnalogLocationInputProcessor
   AnalogLocationInputProcessor_jcls()
   RETURN Self

METHOD jm2() CLASS AnalogLocationInputProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_AnalogLocationInputProcessor()
   RETURN Self

    
METHOD process_2(l_allbinaryLayerManager, l_analogLocationInput) CLASS AnalogLocationInputProcessor
    RETURN NIL



