// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS LockablePaintable INHERIT ItemPaintable
   VAR f_animation
   VAR f_lockedIndex INIT 0
   METHOD initFields_LockablePaintable()
   METHOD jinit_LockablePaintable_1(l_lockedIndex)
   METHOD paint_4(l_graphics, l_currentIndex, l_x, l_y)
   METHOD getLockedIndex_0()
   METHOD getAnimation_0()
ENDCLASS

CREATE CLASS LockablePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LockablePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockablePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockablePaintable_jstatics
   RETURN Self

METHOD initFields_LockablePaintable() CLASS LockablePaintable
   LockablePaintable_jcls()
    ::f_animation := FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( LockedResources_jcls():getInstance_0():f_LOCKED_DEMO_GAME_FEATURE_RESOURCE ):getInstance_1( 0 )
   RETURN Self

    
METHOD jinit_LockablePaintable_1(l_lockedIndex) CLASS LockablePaintable
   ::ItemPaintable:jinit_ItemPaintable_0()
   ::initFields_LockablePaintable()
        Self:f_lockedIndex := l_lockedIndex
   RETURN Self

    
METHOD paint_4(l_graphics, l_currentIndex, l_x, l_y) CLASS LockablePaintable
        IF ( LockedUtil_jcls():getInstance_0():isLocked_0() .AND. ( l_currentIndex >= ::getLockedIndex_0() ) )
            ::getAnimation_0():paintXY_3( l_graphics, l_x, l_y )
        ENDIF
    RETURN NIL

    
METHOD getLockedIndex_0() CLASS LockablePaintable
        RETURN Self:f_lockedIndex

    
METHOD getAnimation_0() CLASS LockablePaintable
        RETURN Self:f_animation



