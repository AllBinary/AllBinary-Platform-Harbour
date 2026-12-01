// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS GameScrollMenuPaintable INHERIT BasicGameDemoPaintable
   METHOD initFields_GameScrollMenuPaintable()
   METHOD jifaces()
   METHOD jinit_GameScrollMenuPaintable_4(l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface, l_basicColor)
   METHOD setState_1(l_state)
   METHOD onEvent_1(l_eventObject)
   METHOD setColor_1(l_basicColor)
ENDCLASS

CREATE CLASS GameScrollMenuPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameScrollMenuPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameScrollMenuPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameScrollMenuPaintable_jstatics
   RETURN Self

METHOD initFields_GameScrollMenuPaintable() CLASS GameScrollMenuPaintable
   GameScrollMenuPaintable_jcls()
   RETURN Self

METHOD jifaces() CLASS GameScrollMenuPaintable
   RETURN " ColorChangeListener " + ::BasicGameDemoPaintable:jifaces()

    
METHOD jinit_GameScrollMenuPaintable_4(l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface, l_basicColor) CLASS GameScrollMenuPaintable
        ::BasicGameDemoPaintable:jinit_BasicGameDemoPaintable_3( l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface )
        ::initFields_GameScrollMenuPaintable()
        ::setColor_1( l_basicColor )
        ColorChangeEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
   RETURN Self

    
METHOD setState_1(l_state) CLASS GameScrollMenuPaintable
        ::setCurrentStatePaintable_1( ::getMainDemoStatePaintable_0() )
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS GameScrollMenuPaintable
    RETURN NIL

    
METHOD setColor_1(l_basicColor) CLASS GameScrollMenuPaintable
   LOCAL l_mainGameDemoStatePaintable, l_formPaintable, l_scrollSelectionForm, l_item, l_stringComponent, l_index, jvforN74567
        l_mainGameDemoStatePaintable := ::getMainDemoStatePaintable_0()
        l_formPaintable := l_mainGameDemoStatePaintable:getMenuPaintableInterface_0()
        l_scrollSelectionForm := l_formPaintable:getForm_0()
        l_mainGameDemoStatePaintable:getOwnershipPaintableInterface_0():setBasicColorP_1( l_basicColor )
        l_scrollSelectionForm:setButtonBasicColor_1( l_basicColor )
        l_item := NIL
        l_stringComponent := NIL
        l_index := JR_I32( l_scrollSelectionForm:size_0() - 1 )
        jvforN74567 := .T.
        DO WHILE IIF( jvforN74567, ( jvforN74567 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_item := l_scrollSelectionForm:get_1( l_index )
            l_stringComponent := l_item:getLabelStringComponent_0()
            IF ( l_stringComponent != NIL )
                l_stringComponent:setForegroundBasicColor_1( l_basicColor )
            ENDIF
        ENDDO
    RETURN NIL



