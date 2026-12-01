// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.color
#include "hbclass.ch"

CREATE CLASS ColorChooser INHERIT JPanel
   VAR f_jColorChooser1
   METHOD initFields_ColorChooser()
   METHOD jinit_ColorChooser_0()
   METHOD initComponents_0()
ENDCLASS

CREATE CLASS ColorChooser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorChooser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorChooser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorChooser_jstatics
   RETURN Self

METHOD initFields_ColorChooser() CLASS ColorChooser
   ColorChooser_jcls()
   RETURN Self

    
METHOD jinit_ColorChooser_0() CLASS ColorChooser
   ::JPanel:jinit_JPanel_0()
   ::initFields_ColorChooser()
        ::initComponents_0()
   RETURN Self

    
METHOD initComponents_0() CLASS ColorChooser
        Self:f_jColorChooser1 := JColorChooser():jinit_JColorChooser_0()
        ::setLayout_1( BorderLayout():jinit_BorderLayout_0() )
        ::add_2( Self:f_jColorChooser1, BorderLayout_jcls():f_CENTER )
    RETURN NIL



