// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS LicenseLevelUtil INHERIT JObject
   METHOD initFields_LicenseLevelUtil()
   METHOD jinit_LicenseLevelUtil_0()
   METHOD getMaxLevel_2(l_maxLevel, l_demoLevel)
ENDCLASS

CREATE CLASS LicenseLevelUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LicenseLevelUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseLevelUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseLevelUtil_jstatics
    ::f_instance := LicenseLevelUtil():jinit_LicenseLevelUtil_0()
   RETURN Self

METHOD initFields_LicenseLevelUtil() CLASS LicenseLevelUtil
   LicenseLevelUtil_jcls()
   RETURN Self

METHOD jinit_LicenseLevelUtil_0() CLASS LicenseLevelUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseLevelUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseLevelUtil_jstatics
        RETURN LicenseLevelUtil_jcls():f_instance

    
METHOD getMaxLevel_2(l_maxLevel, l_demoLevel) CLASS LicenseLevelUtil
        RETURN l_demoLevel



