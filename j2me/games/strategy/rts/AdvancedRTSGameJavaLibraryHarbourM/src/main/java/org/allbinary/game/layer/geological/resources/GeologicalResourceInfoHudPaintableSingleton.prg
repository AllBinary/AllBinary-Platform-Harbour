// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS GeologicalResourceInfoHudPaintableSingleton INHERIT JObject
   MESSAGE initFields_GeologicalResourceInf_47b3150705 METHOD jm1()
   MESSAGE jinit_GeologicalResourceInfoHudP_7083ca175d METHOD jm2()
ENDCLASS

CREATE CLASS GeologicalResourceInfoHudPaintableSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION GeologicalResourceInfoHudPaintableSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeologicalResourceInfoHudPaintableSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeologicalResourceInfoHudPaintableSingleton_jstatics
    ::f_instance := GeologicalResourceInfoHudPaintable():jinit_GeologicalResourceInfoHudPaintable_0()
   RETURN Self

METHOD jm1() CLASS GeologicalResourceInfoHudPaintableSingleton
   GeologicalResourceInfoHudPaintableSingleton_jcls()
   RETURN Self

METHOD jm2() CLASS GeologicalResourceInfoHudPaintableSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_GeologicalResourceInf_47b3150705()
   RETURN Self

    
METHOD jm1() CLASS GeologicalResourceInfoHudPaintableSingleton_jstatics
        RETURN GeologicalResourceInfoHudPaintableSingleton_jcls():f_instance



