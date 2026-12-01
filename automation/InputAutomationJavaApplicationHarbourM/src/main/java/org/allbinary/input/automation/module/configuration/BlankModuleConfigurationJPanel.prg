// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.configuration
#include "hbclass.ch"

CREATE CLASS BlankModuleConfigurationJPanel INHERIT JPanel
   VAR f_jLabel1
   MESSAGE initFields_BlankModuleConfigurationJPanel METHOD jm1()
   MESSAGE jinit_BlankModuleConfigurationJPanel_0 METHOD jm2()
   METHOD initComponents_0()
ENDCLASS

CREATE CLASS BlankModuleConfigurationJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BlankModuleConfigurationJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BlankModuleConfigurationJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BlankModuleConfigurationJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS BlankModuleConfigurationJPanel
   BlankModuleConfigurationJPanel_jcls()
   RETURN Self

    
METHOD jm2() CLASS BlankModuleConfigurationJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_BlankModuleConfigurationJPanel()
        ::initComponents_0()
   RETURN Self

    
METHOD initComponents_0() CLASS BlankModuleConfigurationJPanel
   LOCAL l_layout
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_jLabel1:setText_1( e"No Configuration Available" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_layout:createSequentialGroup_0():addContainerGap_2( 231, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_jLabel1 ):addGap_3( 225, 225, 225 ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_jLabel1 ):addContainerGap_2( 362, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL



