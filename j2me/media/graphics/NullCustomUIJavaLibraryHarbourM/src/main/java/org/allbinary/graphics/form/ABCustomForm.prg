// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ABCustomForm INHERIT AllBinaryCustomScreen
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_ABCustomForm()
   METHOD jinit_ABCustomForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD getAllitems_0()
   METHOD size_0()
   METHOD setSelectedIndex_1(l_index)
   METHOD getSelectedIndex_0()
   METHOD deleteAll_0()
   METHOD delete_1(l_itemNum)
   METHOD append_1(l_item)
   METHOD insert_2(l_itemNum, l_item)
   METHOD set_2(l_itemNum, l_item)
   METHOD get_1(l_itemNum)
   METHOD getWidth_0()
   METHOD paint_1(l_graphics)
   METHOD getTitle_0()
ENDCLASS

CREATE CLASS ABCustomForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABCustomForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABCustomForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABCustomForm_jstatics
   RETURN Self

METHOD initFields_ABCustomForm() CLASS ABCustomForm
   ABCustomForm_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ABCustomForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ABCustomForm
   ::AllBinaryCustomScreen:jinit_AllBinaryCustomScreen_0()
   ::initFields_ABCustomForm()
   RETURN Self

    
METHOD getAllitems_0() CLASS ABCustomForm
        RETURN JR_NewArray( 0, NIL )

    
METHOD size_0() CLASS ABCustomForm
        RETURN 0

    
METHOD setSelectedIndex_1(l_index) CLASS ABCustomForm
    RETURN NIL

    
METHOD getSelectedIndex_0() CLASS ABCustomForm
        RETURN 0

    
METHOD deleteAll_0() CLASS ABCustomForm
    RETURN NIL

    
METHOD delete_1(l_itemNum) CLASS ABCustomForm
    RETURN NIL

    
METHOD append_1(l_item) CLASS ABCustomForm
        RETURN JR_I32( - ( 1 ) )

    
METHOD insert_2(l_itemNum, l_item) CLASS ABCustomForm
    RETURN NIL

    
METHOD set_2(l_itemNum, l_item) CLASS ABCustomForm
    RETURN NIL

    
METHOD get_1(l_itemNum) CLASS ABCustomForm
        RETURN ABCustomItem_jcls():getNullInstance_0()

    
METHOD getWidth_0() CLASS ABCustomForm
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD paint_1(l_graphics) CLASS ABCustomForm
    RETURN NIL

    
METHOD getTitle_0() CLASS ABCustomForm
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



