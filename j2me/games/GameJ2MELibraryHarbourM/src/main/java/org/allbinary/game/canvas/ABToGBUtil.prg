// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#include "hbclass.ch"

CREATE CLASS ABToGBUtil INHERIT JObject
   VAR f_abCanvas
   VAR f_allBinaryGameLayerManager
   METHOD initFields_ABToGBUtil()
   METHOD jinit_ABToGBUtil_0()
ENDCLASS

CREATE CLASS ABToGBUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ABToGBUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABToGBUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABToGBUtil_jstatics
    ::f_instance := ABToGBUtil():jinit_ABToGBUtil_0()
   RETURN Self

METHOD initFields_ABToGBUtil() CLASS ABToGBUtil
   ABToGBUtil_jcls()
    ::f_abCanvas := NullCanvas_jcls():f_NULL_CANVAS
    ::f_allBinaryGameLayerManager := AllBinaryGameLayerManager_jcls():getNullInstance_0()
   RETURN Self

METHOD jinit_ABToGBUtil_0() CLASS ABToGBUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ABToGBUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ABToGBUtil_jstatics
        RETURN ABToGBUtil_jcls():f_instance



