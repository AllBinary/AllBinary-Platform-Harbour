// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageUnifierProperties INHERIT JObject
   VAR f_rows
   VAR f_columns
   VAR f_imageUnifierCell
   METHOD initFields_ImageUnifierProperties()
   METHOD jinit_ImageUnifierProperties_0()
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD getRows_0()
   METHOD setRows_1(l_rows)
   METHOD getColumns_0()
   METHOD setColumns_1(l_columns)
   METHOD getImageUnifierCell_0()
   METHOD setImageUnifierCell_1(l_imageUnifierCell)
ENDCLASS

CREATE CLASS ImageUnifierProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUnifierProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierProperties_jstatics
   RETURN Self

METHOD initFields_ImageUnifierProperties() CLASS ImageUnifierProperties
   ImageUnifierProperties_jcls()
   RETURN Self

    
METHOD jinit_ImageUnifierProperties_0() CLASS ImageUnifierProperties
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierProperties()
   RETURN Self

    
METHOD getWidth_0() CLASS ImageUnifierProperties
        RETURN JR_I32( ::getColumns_0():intValue_0() * ::getImageUnifierCell_0():getWidth_0():intValue_0() )

    
METHOD getHeight_0() CLASS ImageUnifierProperties
        RETURN JR_I32( ::getRows_0():intValue_0() * ::getImageUnifierCell_0():getHeight_0():intValue_0() )

    
METHOD getRows_0() CLASS ImageUnifierProperties
        RETURN Self:f_rows

    
METHOD setRows_1(l_rows) CLASS ImageUnifierProperties
        Self:f_rows := l_rows
    RETURN NIL

    
METHOD getColumns_0() CLASS ImageUnifierProperties
        RETURN Self:f_columns

    
METHOD setColumns_1(l_columns) CLASS ImageUnifierProperties
        Self:f_columns := l_columns
    RETURN NIL

    
METHOD getImageUnifierCell_0() CLASS ImageUnifierProperties
        RETURN Self:f_imageUnifierCell

    
METHOD setImageUnifierCell_1(l_imageUnifierCell) CLASS ImageUnifierProperties
        Self:f_imageUnifierCell := l_imageUnifierCell
    RETURN NIL



