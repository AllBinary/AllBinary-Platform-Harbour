// Generated Code Do Not Modify
// package org.allbinary.media
#include "hbclass.ch"

CREATE CLASS AllBinaryVibrationME INHERIT JObject
   METHOD initFields_AllBinaryVibrationME()
   METHOD jinit_AllBinaryVibrationME_0()
   METHOD vibrate_3(l_duration, l_type, l_volume)
ENDCLASS

CREATE CLASS AllBinaryVibrationME_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryVibrationME_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryVibrationME_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryVibrationME_jstatics
   RETURN Self

METHOD initFields_AllBinaryVibrationME() CLASS AllBinaryVibrationME
   AllBinaryVibrationME_jcls()
   RETURN Self

METHOD jinit_AllBinaryVibrationME_0() CLASS AllBinaryVibrationME
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryVibrationME()
   RETURN Self

    
METHOD vibrate_3(l_duration, l_type, l_volume) CLASS AllBinaryVibrationME
    RETURN NIL



