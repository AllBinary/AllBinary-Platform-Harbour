// Generated Code Do Not Modify
// package org.allbinary.game.input.resource
#include "hbclass.ch"

CREATE CLASS TouchButtonUpgradeResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonUpgradeResource METHOD jm1()
   METHOD jinit_TouchButtonUpgradeResource_0()
ENDCLASS

CREATE CLASS TouchButtonUpgradeResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonUpgradeResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonUpgradeResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonUpgradeResource_jstatics
    ::f_instance := TouchButtonUpgradeResource():jinit_TouchButtonUpgradeResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonUpgradeResource
   TouchButtonUpgradeResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonUpgradeResource_jstatics
        RETURN TouchButtonUpgradeResource_jcls():f_instance

    
METHOD jinit_TouchButtonUpgradeResource_0() CLASS TouchButtonUpgradeResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_upgrade_64_by_64.png", e"/touch_button_upgrade_hint_64_by_64.png" )
        ::initFields_TouchButtonUpgradeResource()
   RETURN Self



