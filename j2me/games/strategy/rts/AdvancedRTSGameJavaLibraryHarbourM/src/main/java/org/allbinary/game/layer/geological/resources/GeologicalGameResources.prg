// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS GeologicalGameResources INHERIT BasicGameResources
   METHOD initFields_GeologicalGameResources()
   METHOD jinit_GeologicalGameResources_0()
   METHOD append_2(l_ROOT, l_sizeString)
   METHOD getString_0()
ENDCLASS

CREATE CLASS GeologicalGameResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GeologicalGameResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeologicalGameResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeologicalGameResources_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GeologicalGameResources() CLASS GeologicalGameResources
   GeologicalGameResources_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GeologicalGameResources_jstatics
        IF ( JR_Eq( GeologicalGameResources_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GeologicalGameResources_jcls():f_instance := GeologicalGameResources():jinit_GeologicalGameResources_0()
        ENDIF
        RETURN GeologicalGameResources_jcls():f_instance

    
METHOD jinit_GeologicalGameResources_0() CLASS GeologicalGameResources
   LOCAL l_ROOT, l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX, l_SIZE
   ::BasicGameResources:jinit_BasicGameResources_0()
   ::initFields_GeologicalGameResources()
        l_ROOT := e"/resource"
        l_SMALL := e"_20_by_20.png"
        l_MEDIUM := l_SMALL
        l_SIZE_FOUR := l_SMALL
        l_SIZE_FIVE := l_SMALL
        l_SIZE_SIX := l_SMALL
        l_SIZE := { l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX }
        ::BasicGameResources:init_2( l_ROOT, l_SIZE )
   RETURN Self

    
METHOD append_2(l_ROOT, l_sizeString) CLASS GeologicalGameResources
        ::BasicGameResources:append_2( l_ROOT, l_sizeString )
    RETURN NIL

    
METHOD getString_0() CLASS GeologicalGameResources
        IF AndroidUtil_jcls():isAndroid_0()
            RETURN GameGraphicsResourceUtil_jcls():getInstance_0():getStringForFeature_1( GraphicsFeatureFactory_jcls():getInstance_0():f_SPRITE_QUARTER_ROTATION_GRAPHICS )
        ELSE
            RETURN ::BasicGameResources:getString_0()
        ENDIF
    RETURN NIL



