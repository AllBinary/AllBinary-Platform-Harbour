// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABCustomItem INHERIT JObject
   METHOD initFields_ABCustomItem()
   METHOD jinit_ABCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD setOwner_1(l_owner)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintUnselected_3(l_graphics, l_x, l_y)
   METHOD isFocusable_0()
   METHOD getLabel_0()
   METHOD setLabel_1(l_label)
   METHOD getHeight_0()
   METHOD setHeight_1(l_height)
   METHOD getValue_0()
   METHOD setValue_1(l_value)
   METHOD getMinimumWidth_0()
   METHOD getMinimumHeight_0()
   METHOD preMeasurement_1(l_graphics)
ENDCLASS

CREATE CLASS ABCustomItem_jstatics
   VAR f_NULL_CUSTOM_ITEM
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION ABCustomItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABCustomItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABCustomItem_jstatics
    ::f_NULL_CUSTOM_ITEM := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_ABCustomItem() CLASS ABCustomItem
   ABCustomItem_jcls()
   RETURN Self

    
METHOD getNullInstance_0() CLASS ABCustomItem_jstatics
        IF ( JR_Eq( ABCustomItem_jcls():f_NULL_CUSTOM_ITEM, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            ABCustomItem_jcls():f_NULL_CUSTOM_ITEM := ABCustomItem():jinit_ABCustomItem_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ENDIF
        RETURN ABCustomItem_jcls():f_NULL_CUSTOM_ITEM

    
METHOD jinit_ABCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ABCustomItem
   ::JObject:jinit_JObject_0()
   ::initFields_ABCustomItem()
   RETURN Self

    
METHOD setOwner_1(l_owner) CLASS ABCustomItem
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ABCustomItem
    RETURN NIL

    
METHOD paintUnselected_3(l_graphics, l_x, l_y) CLASS ABCustomItem
    RETURN NIL

    
METHOD isFocusable_0() CLASS ABCustomItem
        RETURN .F.

    
METHOD getLabel_0() CLASS ABCustomItem
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD setLabel_1(l_label) CLASS ABCustomItem
    RETURN NIL

    
METHOD getHeight_0() CLASS ABCustomItem
        RETURN 0

    
METHOD setHeight_1(l_height) CLASS ABCustomItem
    RETURN NIL

    
METHOD getValue_0() CLASS ABCustomItem
        RETURN JR_F32( 0.0 )

    
METHOD setValue_1(l_value) CLASS ABCustomItem
    RETURN NIL

    
METHOD getMinimumWidth_0() CLASS ABCustomItem
        RETURN 0

    
METHOD getMinimumHeight_0() CLASS ABCustomItem
        RETURN 0

    
METHOD preMeasurement_1(l_graphics) CLASS ABCustomItem
    RETURN NIL



