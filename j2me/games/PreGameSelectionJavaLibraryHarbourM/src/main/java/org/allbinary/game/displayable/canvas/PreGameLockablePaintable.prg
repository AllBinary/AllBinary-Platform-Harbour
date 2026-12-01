// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS PreGameLockablePaintable INHERIT LockablePaintable
   VAR f_halfWidth INIT 0
   VAR f_paintableForm
   METHOD initFields_PreGameLockablePaintable()
   METHOD jinit_PreGameLockablePaintable_2(l_paintableForm, l_lockedIndex)
   METHOD paint_4(l_graphics, l_currentIndex, l_x, l_y)
   METHOD getPaintableForm_0()
ENDCLASS

CREATE CLASS PreGameLockablePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreGameLockablePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreGameLockablePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreGameLockablePaintable_jstatics
   RETURN Self

METHOD initFields_PreGameLockablePaintable() CLASS PreGameLockablePaintable
   PreGameLockablePaintable_jcls()
   RETURN Self

    
METHOD jinit_PreGameLockablePaintable_2(l_paintableForm, l_lockedIndex) CLASS PreGameLockablePaintable
        ::LockablePaintable:jinit_LockablePaintable_1( l_lockedIndex )
        ::initFields_PreGameLockablePaintable()
        Self:f_paintableForm := l_paintableForm
        Self:f_halfWidth := JR_IDiv( GameFeatureImageCacheFactory_jcls():getInstance_0():getWithKey_1( LockedResources_jcls():getInstance_0():f_LOCKED_DEMO_GAME_FEATURE_RESOURCE ):getWidth_0(), 2 )
   RETURN Self

    
METHOD paint_4(l_graphics, l_currentIndex, l_x, l_y) CLASS PreGameLockablePaintable
        IF ( LockedUtil_jcls():getInstance_0():isLocked_0() .AND. ( ::getPaintableForm_0():getSelectedIndex_0() >= ::getLockedIndex_0() ) )
            ::getAnimation_0():paintXY_3( l_graphics, JR_I32( ::getPaintableForm_0():getDx_0() - Self:f_halfWidth ), JR_I32( ::getPaintableForm_0():getDy_0() + 34 ) )
        ENDIF
    RETURN NIL

    
METHOD getPaintableForm_0() CLASS PreGameLockablePaintable
        RETURN Self:f_paintableForm



