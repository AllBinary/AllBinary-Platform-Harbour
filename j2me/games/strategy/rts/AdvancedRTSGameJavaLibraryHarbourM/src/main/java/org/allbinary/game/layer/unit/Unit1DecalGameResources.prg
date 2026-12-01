// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS Unit1DecalGameResources INHERIT BasicGameResources
   METHOD initFields_Unit1DecalGameResources()
   METHOD jinit_Unit1DecalGameResources_0()
   METHOD append_2(l_ROOT, l_sizeString)
   METHOD getString_0()
ENDCLASS

CREATE CLASS Unit1DecalGameResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Unit1DecalGameResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Unit1DecalGameResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Unit1DecalGameResources_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_Unit1DecalGameResources() CLASS Unit1DecalGameResources
   Unit1DecalGameResources_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS Unit1DecalGameResources_jstatics
        IF ( JR_Eq( Unit1DecalGameResources_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            Unit1DecalGameResources_jcls():f_instance := Unit1DecalGameResources():jinit_Unit1DecalGameResources_0()
        ENDIF
        RETURN Unit1DecalGameResources_jcls():f_instance

    
METHOD jinit_Unit1DecalGameResources_0() CLASS Unit1DecalGameResources
   LOCAL l_ROOT, l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX, l_SIZE
   ::BasicGameResources:jinit_BasicGameResources_0()
   ::initFields_Unit1DecalGameResources()
        l_ROOT := e"/unit_decal"
        l_SMALL := e"_20_by_20.png"
        l_MEDIUM := l_SMALL
        l_SIZE_FOUR := l_SMALL
        l_SIZE_FIVE := l_SMALL
        l_SIZE_SIX := l_SMALL
        l_SIZE := { l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX }
        ::BasicGameResources:init_2( l_ROOT, l_SIZE )
   RETURN Self

    
METHOD append_2(l_ROOT, l_sizeString) CLASS Unit1DecalGameResources
        ::BasicGameResources:append_2( l_ROOT, l_sizeString )
    RETURN NIL

    
METHOD getString_0() CLASS Unit1DecalGameResources
        IF AndroidUtil_jcls():isAndroid_0()
            RETURN GameGraphicsResourceUtil_jcls():getInstance_0():getStringForFeature_1( GraphicsFeatureFactory_jcls():getInstance_0():f_SPRITE_QUARTER_ROTATION_GRAPHICS )
        ELSE
            RETURN ::BasicGameResources:getString_0()
        ENDIF
    RETURN NIL



