// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABCustomGaugeItem INHERIT ABCustomItem
   METHOD initFields_ABCustomGaugeItem()
   METHOD jinit_ABCustomGaugeItem_5(l_label, l_maxValue, l_initialValue, l_backgroundBasicColor, l_foregroundBasicColor)
ENDCLASS

CREATE CLASS ABCustomGaugeItem_jstatics
   VAR f_NULL_GAUGE_ITEM
   METHOD jclinit()
ENDCLASS

FUNCTION ABCustomGaugeItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABCustomGaugeItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABCustomGaugeItem_jstatics
    ::f_NULL_GAUGE_ITEM := ABCustomGaugeItem():jinit_ABCustomGaugeItem_5( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, 1, 0, BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
   RETURN Self

METHOD initFields_ABCustomGaugeItem() CLASS ABCustomGaugeItem
   ABCustomGaugeItem_jcls()
   RETURN Self

    
METHOD jinit_ABCustomGaugeItem_5(l_label, l_maxValue, l_initialValue, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ABCustomGaugeItem
        ::ABCustomItem:jinit_ABCustomItem_3( l_label, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_ABCustomGaugeItem()
   RETURN Self



