// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.weapon.mine
#include "hbclass.ch"

CREATE CLASS MineWeaponResources INHERIT BasicGameResources
   VAR f_DROP_TEXT_RESOURCE
   VAR f_DROP_RESOURCE
   VAR f_DROP_ICON_RESOURCE
   METHOD initFields_MineWeaponResources()
   METHOD jinit_MineWeaponResources_0()
ENDCLASS

CREATE CLASS MineWeaponResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MineWeaponResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MineWeaponResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MineWeaponResources_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_MineWeaponResources() CLASS MineWeaponResources
   MineWeaponResources_jcls()
    ::f_DROP_TEXT_RESOURCE := e"/mine_drop_text_20_by_20.png"
    ::f_DROP_RESOURCE := e"/mine_drop_20_by_20.png"
    ::f_DROP_ICON_RESOURCE := e"/mine_drop_icon_20_by_20.png"
   RETURN Self

    
METHOD getInstance_0() CLASS MineWeaponResources_jstatics
        IF ( JR_Eq( MineWeaponResources_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            MineWeaponResources_jcls():f_instance := MineWeaponResources():jinit_MineWeaponResources_0()
        ENDIF
        RETURN MineWeaponResources_jcls():f_instance

    
METHOD jinit_MineWeaponResources_0() CLASS MineWeaponResources
   LOCAL l_ROOT, l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX, l_SIZE
   ::BasicGameResources:jinit_BasicGameResources_0()
   ::initFields_MineWeaponResources()
        l_ROOT := e"/mine"
        l_SMALL := e"_20_by_20.png"
        l_MEDIUM := l_SMALL
        l_SIZE_FOUR := l_SMALL
        l_SIZE_FIVE := l_SMALL
        l_SIZE_SIX := l_SMALL
        l_SIZE := { l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX }
        ::BasicGameResources:init_2( l_ROOT, l_SIZE )
   RETURN Self



