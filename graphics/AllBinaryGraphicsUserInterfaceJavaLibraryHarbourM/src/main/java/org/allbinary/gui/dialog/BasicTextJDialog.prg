// Generated Code Do Not Modify
// package org.allbinary.gui.dialog
#include "hbclass.ch"

CREATE CLASS BasicTextJDialog INHERIT JDialog
   VAR f_closeListenerInterface
   VAR f_jButton1
   VAR f_textJLabel
   METHOD initFields_BasicTextJDialog()
   METHOD jinit_BasicTextJDialog_3(l_parent, l_modal, l_text)
   METHOD setText_1(l_text)
   METHOD addCloseListener_1(l_closeListenerInterface)
   METHOD jinit_BasicTextJDialog_1(l_text)
   METHOD initComponents_0()
   METHOD jButton1ActionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS BasicTextJDialog_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION BasicTextJDialog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTextJDialog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTextJDialog_jstatics
   RETURN Self

METHOD initFields_BasicTextJDialog() CLASS BasicTextJDialog
   BasicTextJDialog_jcls()
   RETURN Self

    
METHOD jinit_BasicTextJDialog_3(l_parent, l_modal, l_text) CLASS BasicTextJDialog
        ::JDialog:jinit_JDialog_2( l_parent, l_modal )
        ::initFields_BasicTextJDialog()
        ::initComponents_0()
        ::setText_1( l_text )
   RETURN Self

    
METHOD setText_1(l_text) CLASS BasicTextJDialog
        Self:f_textJLabel:setText_1( l_text )
    RETURN NIL

    
METHOD addCloseListener_1(l_closeListenerInterface) CLASS BasicTextJDialog
        Self:f_closeListenerInterface := l_closeListenerInterface
    RETURN NIL

    
METHOD jinit_BasicTextJDialog_1(l_text) CLASS BasicTextJDialog
   ::JDialog:jinit_JDialog_0()
   ::initFields_BasicTextJDialog()
        ::initComponents_0()
        Self:f_textJLabel:setText_1( l_text )
   RETURN Self

    
METHOD initComponents_0() CLASS BasicTextJDialog
   LOCAL l_layout
        Self:f_jButton1 := JButton():jinit_JButton_0()
        Self:f_textJLabel := JLabel():jinit_JLabel_0()
        ::setDefaultCloseOperation_1( WindowConstants_jcls():f_DISPOSE_ON_CLOSE )
        Self:f_jButton1:setText_1( e"OK" )
        ::f_jButton1:addActionListener_1( BasicTextJDialog_BasicTextJDialo_3d29427ce6():jinit_BasicTextJDialog_BasicText_3286db3753( Self ) )
        Self:f_textJLabel:setText_1( e"No Text Set" )
        l_layout := GroupLayout():jinit_GroupLayout_1( ::getContentPane_0() )
        ::getContentPane_0():setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addGap_3( 80, 80, 80 ):addComponent_1( ::f_jButton1 ) ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addComponent_4( ::f_textJLabel, GroupLayout_jcls():f_DEFAULT_SIZE, 184, Short_jcls():f_MAX_VALUE ) ) ):addContainerGap_0() ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addGap_3( 20, 20, 20 ):addComponent_4( ::f_textJLabel, GroupLayout_jcls():f_PREFERRED_SIZE, 20, GroupLayout_jcls():f_PREFERRED_SIZE ):addGap_3( 30, 30, 30 ):addComponent_1( ::f_jButton1 ) ) )
        ::pack_0()
    RETURN NIL

    
METHOD jButton1ActionPerformed_1(l_evt) CLASS BasicTextJDialog
        ::setVisible_1( .F. )
        IF ( Self:f_closeListenerInterface != NIL )
            Self:f_closeListenerInterface:onClose_0()
        ENDIF
    RETURN NIL

    
METHOD main_1(l_args) CLASS BasicTextJDialog_jstatics
        EventQueue_jcls():invokeLater_1( BasicTextJDialog_BasicTextJDialo_0a5150d319():jinit_BasicTextJDialog_BasicText_a440edca85() )
    RETURN NIL


CREATE CLASS BasicTextJDialog_BasicTextJDialo_3d29427ce6 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_BasicTextJDialog_Basi_7d15f4e2ba METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicTextJDialog_BasicText_3286db3753 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS BasicTextJDialog_BasicTextJDialo_3d29427ce6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTextJDialog_BasicTextJDialo_3d29427ce6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTextJDialog_BasicTextJDialo_3d29427ce6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTextJDialog_BasicTextJDialo_3d29427ce6_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTextJDialog_BasicTextJDialo_3d29427ce6
   BasicTextJDialog_BasicTextJDialo_3d29427ce6_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicTextJDialog_BasicTextJDialo_3d29427ce6
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS BasicTextJDialog_BasicTextJDialo_3d29427ce6
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTextJDialog_Basi_7d15f4e2ba()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS BasicTextJDialog_BasicTextJDialo_3d29427ce6
            ::f_jouter:jButton1ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS BasicTextJDialog_BasicTextJDialo_0a5150d319 INHERIT ARunnable
   MESSAGE initFields_BasicTextJDialog_Basi_826f5cb1ed METHOD jm1()
   MESSAGE jinit_BasicTextJDialog_BasicText_a440edca85 METHOD jm2()
   METHOD run_0()
ENDCLASS

CREATE CLASS BasicTextJDialog_BasicTextJDialo_0a5150d319_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTextJDialog_BasicTextJDialo_0a5150d319_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTextJDialog_BasicTextJDialo_0a5150d319_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTextJDialog_BasicTextJDialo_0a5150d319_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTextJDialog_BasicTextJDialo_0a5150d319
   BasicTextJDialog_BasicTextJDialo_0a5150d319_jcls()
   RETURN Self

        
METHOD jm2() CLASS BasicTextJDialog_BasicTextJDialo_0a5150d319
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_BasicTextJDialog_Basi_826f5cb1ed()
   RETURN Self

        
METHOD run_0() CLASS BasicTextJDialog_BasicTextJDialo_0a5150d319
            BasicTextJDialog():jinit_BasicTextJDialog_3( JFrame():jinit_JFrame_0(), .T., e"Test" ):setVisible_1( .T. )
        RETURN NIL



