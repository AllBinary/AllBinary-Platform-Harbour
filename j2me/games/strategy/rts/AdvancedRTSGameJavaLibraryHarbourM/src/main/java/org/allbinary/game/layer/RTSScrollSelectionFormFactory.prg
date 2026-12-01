// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSScrollSelectionFormFactory INHERIT JObject
   MESSAGE initFields_RTSScrollSelectionFormFactory METHOD jm1()
   MESSAGE jinit_RTSScrollSelectionFormFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS RTSScrollSelectionFormFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_formLabel, l_items)
ENDCLASS

FUNCTION RTSScrollSelectionFormFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSScrollSelectionFormFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSScrollSelectionFormFactory_jstatics
   RETURN Self

METHOD jm1() CLASS RTSScrollSelectionFormFactory
   RTSScrollSelectionFormFactory_jcls()
   RETURN Self

METHOD jm2() CLASS RTSScrollSelectionFormFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RTSScrollSelectionFormFactory()
   RETURN Self

    
METHOD getInstance_2(l_formLabel, l_items) CLASS RTSScrollSelectionFormFactory_jstatics
   LOCAL l_basicColorFactory, l_touchButtonLocationHelper, l_displayInfo, l_menuX, l_width, l_menuRectangle
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_menuX := JR_I32( CommonButtons_jcls():getInstance_0():f_STANDARD_BUTTON_SIZE + l_touchButtonLocationHelper:getColumnsRemainderHalf_0() )
        l_width := JR_I32( l_displayInfo:getLastWidth_0() - (JR_I32( l_menuX * 2 )) )
        l_menuRectangle := Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():createXY_2( l_menuX, 16 ), l_width, CommonButtons_jcls():getInstance_0():f_STANDARD_BUTTON_SIZE )
        RETURN MultipleScrollSelectionHorizontalForm_jcls():createForm_7( l_formLabel, l_items, l_menuRectangle, FormTypeFactory_jcls():getInstance_0():f_HORIZONTAL_FORM, 0, l_basicColorFactory:f_BLACK, l_basicColorFactory:f_WHITE )



