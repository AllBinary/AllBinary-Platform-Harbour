// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS BasicGameDemoPaintable INHERIT StatePaintable
   VAR f_mainDemoStatePaintable
   VAR f_ownershipPaintable
   VAR f_helpPaintableInterface
   VAR f_currentStatePaintable
   METHOD initFields_BasicGameDemoPaintable()
   METHOD jinit_BasicGameDemoPaintable_3(l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface)
   METHOD setState_1(l_state)
   METHOD paint_1(l_graphics)
   METHOD getHelpPaintableInterface_0()
   METHOD setCurrentStatePaintable_1(l_currentStatePaintable)
   METHOD getCurrentStatePaintable_0()
   METHOD getMainDemoStatePaintable_0()
ENDCLASS

CREATE CLASS BasicGameDemoPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGameDemoPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGameDemoPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGameDemoPaintable_jstatics
   RETURN Self

METHOD initFields_BasicGameDemoPaintable() CLASS BasicGameDemoPaintable
   BasicGameDemoPaintable_jcls()
    ::f_currentStatePaintable := NullPaintable_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicGameDemoPaintable_3(l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface) CLASS BasicGameDemoPaintable
   ::StatePaintable:jinit_StatePaintable_0()
   ::initFields_BasicGameDemoPaintable()
        Self:f_mainDemoStatePaintable := l_mainDemoStatePaintable
        ::setCurrentStatePaintable_1( NullPaintable_jcls():getInstance_0() )
        Self:f_ownershipPaintable := l_ownershipPaintable
        Self:f_helpPaintableInterface := l_helpPaintableInterface
   RETURN Self

    
METHOD setState_1(l_state) CLASS BasicGameDemoPaintable
        IF ( l_state == 0 )
            ::setCurrentStatePaintable_1( ::getMainDemoStatePaintable_0() )
        ELSEIF ( l_state == 1 )
            ::setCurrentStatePaintable_1( Self:f_helpPaintableInterface )
        ELSE
            ::setCurrentStatePaintable_1( Self:f_ownershipPaintable )
        ENDIF
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS BasicGameDemoPaintable
        ::getCurrentStatePaintable_0():paint_1( l_graphics )
    RETURN NIL

    
METHOD getHelpPaintableInterface_0() CLASS BasicGameDemoPaintable
        RETURN Self:f_helpPaintableInterface

    
METHOD setCurrentStatePaintable_1(l_currentStatePaintable) CLASS BasicGameDemoPaintable
        Self:f_currentStatePaintable := l_currentStatePaintable
    RETURN NIL

    
METHOD getCurrentStatePaintable_0() CLASS BasicGameDemoPaintable
        RETURN Self:f_currentStatePaintable

    
METHOD getMainDemoStatePaintable_0() CLASS BasicGameDemoPaintable
        RETURN Self:f_mainDemoStatePaintable



