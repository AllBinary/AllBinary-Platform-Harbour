// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryPlatformImageRotationAn_e05b768caf INHERIT AllBinaryAndroidImageRotationAni_1970e7690d
   MESSAGE initFields_AllBinaryPlatformImag_6bfee6885b METHOD jm1()
   MESSAGE jinit_AllBinaryPlatformImageRota_6e682a9a0b METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation)
ENDCLASS

CREATE CLASS AllBinaryPlatformImageRotationAn_e05b768caf_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryPlatformImageRotationAn_e05b768caf_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryPlatformImageRotationAn_e05b768caf_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryPlatformImageRotationAn_e05b768caf_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryPlatformImageRotationAn_e05b768caf
   AllBinaryPlatformImageRotationAn_e05b768caf_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) CLASS AllBinaryPlatformImageRotationAn_e05b768caf
        ::AllBinaryAndroidImageRotationAni_1970e7690d:jinit_AllBinaryAndroidImageRotat_69d536b37f( l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation )
        ::initFields_AllBinaryPlatformImag_6bfee6885b()
   RETURN Self



