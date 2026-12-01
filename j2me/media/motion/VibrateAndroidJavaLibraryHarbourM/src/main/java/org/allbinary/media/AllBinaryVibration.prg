// Generated Code Do Not Modify
// package org.allbinary.media
#include "hbclass.ch"

CREATE CLASS AllBinaryVibration INHERIT AllBinaryVibrationME
   VAR f_vibrator
   METHOD initFields_AllBinaryVibration()
   METHOD jinit_AllBinaryVibration_0()
   METHOD vibrate_3(l_duration, l_type, l_volume)
ENDCLASS

CREATE CLASS AllBinaryVibration_jstatics
   VAR f_VIBRATION
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD init_0()
ENDCLASS

FUNCTION AllBinaryVibration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryVibration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryVibration_jstatics
    ::f_VIBRATION := AllBinaryNoVibration_jcls():f_NO_VIBRATION
   RETURN Self

METHOD initFields_AllBinaryVibration() CLASS AllBinaryVibration
   AllBinaryVibration_jcls()
    ::f_vibrator := ResourceUtil_jcls():getInstance_0():getContext_0():getSystemService_1( Context_jcls():f_VIBRATOR_SERVICE )
   RETURN Self

    
METHOD jinit_AllBinaryVibration_0() CLASS AllBinaryVibration
   ::AllBinaryVibrationME:jinit_AllBinaryVibrationME_0()
   ::initFields_AllBinaryVibration()
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryVibration_jstatics
        RETURN AllBinaryVibration_jcls():f_VIBRATION

    
METHOD init_0() CLASS AllBinaryVibration_jstatics
        IF ( GameConfigurationCentral_jcls():getInstance_0():f_VIBRATION:getValue_0():intValue_0() == 0 )
            AllBinaryVibration_jcls():f_VIBRATION := AllBinaryNoVibration_jcls():f_NO_VIBRATION
        ELSE
            AllBinaryVibration_jcls():f_VIBRATION := AllBinaryVibration():jinit_AllBinaryVibration_0()
        ENDIF
    RETURN NIL

    
METHOD vibrate_3(l_duration, l_type, l_volume) CLASS AllBinaryVibration
        Self:f_vibrator:vibrate_1( l_duration )
    RETURN NIL



