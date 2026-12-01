// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS AbeClientInformationData INHERIT JObject
   VAR f_KEY
   VAR f_NAME
   VAR f_VERSION
   VAR f_SPECIALNAME
   VAR f_LICENSEID
   VAR f_LICENSE_TYPE
   VAR f_PREVIOUSLICENSEID
   VAR f_OSNAME
   VAR f_OSARCH
   VAR f_OSVERSION
   VAR f_OS
   VAR f_HARDWARE
   VAR f_LICENSESERVERS
   VAR f_NEWLICENSE
   VAR f_ISNEW
   VAR f_SPECIAL
   METHOD initFields_AbeClientInformationData()
   METHOD jinit_AbeClientInformationData_0()
ENDCLASS

CREATE CLASS AbeClientInformationData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbeClientInformationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeClientInformationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeClientInformationData_jstatics
    ::f_instance := AbeClientInformationData():jinit_AbeClientInformationData_0()
   RETURN Self

METHOD initFields_AbeClientInformationData() CLASS AbeClientInformationData
   AbeClientInformationData_jcls()
    ::f_KEY := e"KEY"
    ::f_NAME := e"NAME"
    ::f_VERSION := e"VERSION"
    ::f_SPECIALNAME := e"SPECIALNAME"
    ::f_LICENSEID := e"LICENSEID"
    ::f_LICENSE_TYPE := e"LICENSETYPE"
    ::f_PREVIOUSLICENSEID := e"PREVIOUSLICENSEID"
    ::f_OSNAME := e"OSNAME"
    ::f_OSARCH := e"OSARCH"
    ::f_OSVERSION := e"OSVERSION"
    ::f_OS := e"OS"
    ::f_HARDWARE := e"HARDWARE"
    ::f_LICENSESERVERS := e"LICENSESERVERS"
    ::f_NEWLICENSE := e"NEWLICENSE"
    ::f_ISNEW := e"ISNEW"
    ::f_SPECIAL := e"SPECIAL"
   RETURN Self

    
METHOD getInstance_0() CLASS AbeClientInformationData_jstatics
        RETURN AbeClientInformationData_jcls():f_instance

    
METHOD jinit_AbeClientInformationData_0() CLASS AbeClientInformationData
   ::JObject:jinit_JObject_0()
   ::initFields_AbeClientInformationData()
   RETURN Self



