// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageScaleUtil INHERIT JObject
   METHOD initFields_ImageScaleUtil()
   METHOD jinit_ImageScaleUtil_0()
   METHOD createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached)
   METHOD createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable)
ENDCLASS

CREATE CLASS ImageScaleUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageScaleUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageScaleUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageScaleUtil_jstatics
    ::f_instance := ImageScaleUtil():jinit_ImageScaleUtil_0()
   RETURN Self

METHOD initFields_ImageScaleUtil() CLASS ImageScaleUtil
   ImageScaleUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageScaleUtil_jstatics
        RETURN ImageScaleUtil_jcls():f_instance

    
METHOD jinit_ImageScaleUtil_0() CLASS ImageScaleUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageScaleUtil()
   RETURN Self

    
METHOD createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached) CLASS ImageScaleUtil
        RETURN ::createImage3_8( l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, .T. )

    
METHOD createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable) CLASS ImageScaleUtil
        RETURN l_originalImage



