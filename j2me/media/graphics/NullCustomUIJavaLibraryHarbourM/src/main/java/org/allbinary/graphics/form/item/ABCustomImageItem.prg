// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABCustomImageItem INHERIT ABCustomItem
   VAR f_yOffset INIT 0
   METHOD initFields_ABCustomImageItem()
   METHOD jinit_ABCustomImageItem_6(l_label, l_image, l_layout, l_altText, l_basicColor, l_yOffset)
   METHOD getImage_0()
ENDCLASS

CREATE CLASS ABCustomImageItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABCustomImageItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABCustomImageItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABCustomImageItem_jstatics
   RETURN Self

METHOD initFields_ABCustomImageItem() CLASS ABCustomImageItem
   ABCustomImageItem_jcls()
    ::f_yOffset := 0
   RETURN Self

    
METHOD jinit_ABCustomImageItem_6(l_label, l_image, l_layout, l_altText, l_basicColor, l_yOffset) CLASS ABCustomImageItem
        ::ABCustomItem:jinit_ABCustomItem_3( l_label, l_basicColor, l_basicColor )
        ::initFields_ABCustomImageItem()
   RETURN Self

    
METHOD getImage_0() CLASS ABCustomImageItem
        RETURN NullImage_jcls():f_NULL_IMAGE



