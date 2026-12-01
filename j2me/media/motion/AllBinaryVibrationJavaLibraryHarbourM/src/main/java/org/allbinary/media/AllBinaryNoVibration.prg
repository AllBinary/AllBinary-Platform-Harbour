// Generated Code Do Not Modify
// package org.allbinary.media
#include "hbclass.ch"

CREATE CLASS AllBinaryNoVibration INHERIT AllBinaryVibrationME
   METHOD initFields_AllBinaryNoVibration()
   METHOD jinit_AllBinaryNoVibration_0()
   METHOD vibrate_3(l_duration, l_type, l_volume)
ENDCLASS

CREATE CLASS AllBinaryNoVibration_jstatics
   VAR f_NO_VIBRATION
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryNoVibration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryNoVibration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryNoVibration_jstatics
    ::f_NO_VIBRATION := AllBinaryNoVibration():jinit_AllBinaryNoVibration_0()
   RETURN Self

METHOD initFields_AllBinaryNoVibration() CLASS AllBinaryNoVibration
   AllBinaryNoVibration_jcls()
   RETURN Self

METHOD jinit_AllBinaryNoVibration_0() CLASS AllBinaryNoVibration
   ::AllBinaryVibrationME:jinit_AllBinaryVibrationME_0()
   ::initFields_AllBinaryNoVibration()
   RETURN Self

    
METHOD vibrate_3(l_duration, l_type, l_volume) CLASS AllBinaryNoVibration
    RETURN NIL



