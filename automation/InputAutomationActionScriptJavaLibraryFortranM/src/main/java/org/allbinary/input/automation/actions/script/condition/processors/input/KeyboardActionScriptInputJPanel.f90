!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.input.automation.actions.script.condition.processors.input
module KeyboardActionScriptInputJPanel_m
  use JR_m
  use KeySingletonFactory_m
  use InputRobot_m
  use InputRobotFactory_m
  use TempInputRobotNames_m
  use LogUtil_m
  use StringValidationUtil_m
  use CommonPhoneStrings_m
  use CommonStrings_m
  use Dimension_m
  use Insets_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use KeyboardActionScriptInputInterface_m
  use DefaultComboBoxModel_m
  use KeyNameDefaultComboBoxModelFactory_m
  use KeyCharDefaultComboBoxModelFactory_m
  use ComboBoxModel_m
  use ABHashtable_m
  use Integer_m
  implicit none

  type, extends(JPanel) :: KeyboardActionScriptInputJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(KeyboardActionScriptInputInterface), pointer :: f_keyActionScriptInputInterface => null()
    class(JLabel), pointer :: f_addKeyJLabel => null()
    class(JLabel), pointer :: f_delayBetweenJLabel => null()
    class(JTextField), pointer :: f_delayJTextField => null()
    class(JLabel), pointer :: f_holdTimeJLabel => null()
    class(JComboBox), pointer :: f_inputAutomationTypeJComboBox => null()
    class(JLabel), pointer :: f_inputTypeJLabel => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JButton), pointer :: f_keyActionJButton => null()
    class(JDialog), pointer :: f_keyActionJDialog => null()
    class(JComboBox), pointer :: f_keyIntegerJComboBox => null()
    class(JComboBox), pointer :: f_keyNameJComboBox => null()
    class(JRadioButton), pointer :: f_normalJRadioButton => null()
    class(JButton), pointer :: f_okJButton => null()
    class(JRadioButton), pointer :: f_pressJRadioButton => null()
    class(JRadioButton), pointer :: f_releaseJRadioButton => null()
    class(JRadioButton), pointer :: f_sequenceJRadioButton => null()
    class(JRadioButton), pointer :: f_simultaneousJRadioButton => null()
    class(JLabel), pointer :: f_testJLabel => null()
    class(JTextField), pointer :: f_textJTextField => null()
    class(JTextField), pointer :: f_timeJTextField => null()
    class(JLabel), pointer :: f_titleJLabel => null()
  contains
    procedure :: jm_set_0 => KeyboardActionScriptInputJPanel_jm_set_0
    procedure :: jm_updateInputType_0 => KeyboardActionScriptInputJPanel_jm_updateInputType_0
    procedure :: jm_getSelectedKey_0 => KeyboardActionScriptInputJPanel_jm_getSelectedKey_0
    procedure :: jm_updateKeys_0 => KeyboardActionScriptInputJPanel_jm_updateKeys_0
    procedure :: jm_update_0 => KeyboardActionScriptInputJPanel_jm_update_0
    procedure :: jm_getKeyActionJDialog_0 => KeyboardActionScriptInputJPanel_jm_getKeyActionJDialog_0
    procedure :: jm_setKeyActionJDialog_1 => KeyboardActionScriptInputJPanel_jm_setKeyActionJDialog_1
    procedure :: jm_initComponents_0 => KeyboardActionScriptInputJPanel_jm_initComponents_0
    procedure :: jm_prependText_1 => KeyboardActionScriptInputJPanel_jm_prependText_1
    procedure :: jm_keyIntegerJComboBoxActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_keyIntegerJComboBox_3f0e166d
    procedure :: jm_sequenceJRadioButtonActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_sequenceJRadioButto_8b64453f
    procedure :: jm_simultaneousJRadioButtonActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_simultaneousJRadioB_3968b545
    procedure :: jm_keyNameJComboBoxActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_keyNameJComboBoxAct_5e8f9f06
    procedure :: jm_okJButtonActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_okJButtonActionPerformed_1
    procedure :: jm_keyActionJButtonActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_keyActionJButtonAct_843064bc
    procedure :: jm_normalJRadioButtonActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_normalJRadioButtonA_b7ee7799
    procedure :: jm_releaseJRadioButtonActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_releaseJRadioButton_de31798b
    procedure :: jm_pressJRadioButtonActionPerformed_1 => KeyboardActionScriptInputJPanel_jm_pressJRadioButtonAc_30bd210f
  end type


contains

  function KeyboardActionScriptInputJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyboardActionScriptInputJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyboardActionScriptInputJPanel)
      jresult => object
    end select
  end function

  recursive function KeyboardActionScriptInputJPanel_jnew_1(j_keyActionScriptInputInterface) result(this)
    class(KeyboardActionScriptInputInterface), target, optional :: j_keyActionScriptInputInterface
    class(KeyboardActionScriptInputJPanel), pointer :: this
    class(DefaultComboBoxModel), pointer :: j_defaultComboBoxModel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'KeyboardActionScriptInputJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_keyActionScriptInputInterface => j_keyActionScriptInputInterface
        j_defaultComboBoxModel => DefaultComboBoxModel_jnew_0()
        call j_defaultComboBoxModel%jm_addElement_1(TempInputRobotNames_jstatic_DX_NAME())
        call j_defaultComboBoxModel%jm_addElement_1(InputRobot_jstatic_NAME())
        call this%f_inputAutomationTypeJComboBox%jm_setModel_1(j_defaultComboBoxModel)
        call this%f_keyNameJComboBox%jm_setModel_1(KeyNameDefaultComboBoxModelFactory_jm_getInstance_0())
        call this%f_keyIntegerJComboBox%jm_setModel_1(KeyCharDefaultComboBoxModelFactory_jm_getInstance_0())
        if (this%f_keyActionScriptInputInterface%jm_isNormal_0()) then
            call this%f_normalJRadioButton%jm_setSelected_1(.true.)
            call this%f_pressJRadioButton%jm_setSelected_1(.false.)
            call this%f_releaseJRadioButton%jm_setSelected_1(.false.)
        else if (this%f_keyActionScriptInputInterface%jm_isPress_0()) then
            call this%f_normalJRadioButton%jm_setSelected_1(.false.)
            call this%f_pressJRadioButton%jm_setSelected_1(.true.)
            call this%f_releaseJRadioButton%jm_setSelected_1(.false.)
        else if (this%f_keyActionScriptInputInterface%jm_isRelease_0()) then
            call this%f_normalJRadioButton%jm_setSelected_1(.false.)
            call this%f_pressJRadioButton%jm_setSelected_1(.false.)
            call this%f_releaseJRadioButton%jm_setSelected_1(.true.)
        end if
        call this%jm_set_0()
  end function

  recursive subroutine KeyboardActionScriptInputJPanel_jm_set_0(this)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ComboBoxModel), pointer :: j_inputTypeComboBoxModel
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputTypeComboBoxModel => this%f_inputAutomationTypeJComboBox%jm_getModel_0()
        jtemp1 => this%f_keyActionScriptInputInterface%jm_getInputRobotInterface_0()
        call j_inputTypeComboBoxModel%jm_setSelectedItem_1(jtemp1%jm_getName_0())
        call this%f_textJTextField%jm_setText_1(this%f_keyActionScriptInputInterface%jm_getText_0())
        call this%f_delayJTextField%jm_setText_1(JR_intString(this%f_keyActionScriptInputInterface%jm_getDelayBetweenKeys_0()))
        call this%f_timeJTextField%jm_setText_1(JR_intString(this%f_keyActionScriptInputInterface%jm_getTime_0()))
        call this%f_keyActionScriptInputInterface%jm_log_0()
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_updateInputType_0(this)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ComboBoxModel), pointer :: j_comboBoxModel
    character(len=:), allocatable :: j_selectedItem
    class(StringValidationUtil), pointer :: jtemp2
    class(InputRobotFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_comboBoxModel => this%f_inputAutomationTypeJComboBox%jm_getModel_0()
        j_selectedItem = JR_toString(j_comboBoxModel%jm_getSelectedItem_0())
        jtemp2 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp2%jm_isEmpty_1(j_selectedItem))) then
            jtemp3 => InputRobotFactory_jm_getInstance_0()
            call this%f_keyActionScriptInputInterface%jm_setInputRobotInterface_1(jtemp3%jm_get_1(j_selectedItem))
        end if
  end subroutine

  recursive function KeyboardActionScriptInputJPanel_jm_getSelectedKey_0(this) result(jresult)
    class(KeyboardActionScriptInputJPanel), target :: this
    integer(4) :: jresult
    class(ComboBoxModel), pointer :: j_comboBoxModel
    character(len=:), allocatable :: j_selectedItem
    class(StringValidationUtil), pointer :: jtemp4
    class(ABHashtable), pointer :: jtemp5
        j_comboBoxModel => this%f_keyNameJComboBox%jm_getModel_0()
        j_selectedItem = JR_toString(j_comboBoxModel%jm_getSelectedItem_0())
        jtemp4 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp4%jm_isEmpty_1(j_selectedItem))) then
            jtemp5 => KeySingletonFactory_jm_getHashtable_0()
            jresult = JR_unboxInt(jtemp5%jm_get_1(JR_boxString(j_selectedItem)))
            return
        end if
        jresult = null()
        return
  end function

  recursive subroutine KeyboardActionScriptInputJPanel_jm_updateKeys_0(this)
    class(KeyboardActionScriptInputJPanel), target :: this
    character(len=:), allocatable :: j_text
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_text = this%f_textJTextField%jm_getText_0()
        call this%f_keyActionScriptInputInterface%jm_setText_1(j_text)
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_update_0(this)
    class(KeyboardActionScriptInputJPanel), target :: this
    integer(4) :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateInputType_0()
        call this%jm_updateKeys_0()
        jtemp6 = Integer_jm_parseInt_1(this%f_timeJTextField%jm_getText_0())
        call this%f_keyActionScriptInputInterface%jm_setTime_1(int(jtemp6, 4))
        call this%f_keyActionScriptInputInterface%jm_log_0()
  end subroutine

  recursive function KeyboardActionScriptInputJPanel_jm_getKeyActionJDialog_0(this) result(jresult)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(JDialog), pointer :: jresult
        jresult => this%f_keyActionJDialog
        return
  end function

  recursive subroutine KeyboardActionScriptInputJPanel_jm_setKeyActionJDialog_1(this, j_keyActionJDialog)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(JDialog), target, optional :: j_keyActionJDialog
        this%f_keyActionJDialog => j_keyActionJDialog
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_initComponents_0(this)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(GroupLayout), pointer :: j_keyActionJDialogLayout
    class(GroupLayout), pointer :: j_layout
    class(CommonPhoneStrings), pointer :: jtemp7
    class(CommonPhoneStrings), pointer :: jtemp8
    class(CommonPhoneStrings), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jtemp43
    class(JObject), pointer :: jtemp44
    class(JObject), pointer :: jtemp45
    class(JObject), pointer :: jtemp46
    class(JObject), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    class(JObject), pointer :: jtemp49
    class(JObject), pointer :: jtemp50
    class(JObject), pointer :: jtemp51
    class(JObject), pointer :: jtemp52
    class(JObject), pointer :: jtemp53
    class(JObject), pointer :: jtemp54
    class(JObject), pointer :: jtemp55
    class(JObject), pointer :: jtemp56
    class(JObject), pointer :: jtemp57
    class(JObject), pointer :: jtemp58
    class(JObject), pointer :: jtemp59
    class(JObject), pointer :: jtemp60
    class(JObject), pointer :: jtemp61
    class(JObject), pointer :: jtemp62
    class(JObject), pointer :: jtemp63
    class(JObject), pointer :: jtemp64
    class(JObject), pointer :: jtemp65
    class(JObject), pointer :: jtemp66
    class(JObject), pointer :: jtemp67
    class(JObject), pointer :: jtemp68
    class(JObject), pointer :: jtemp69
    class(JObject), pointer :: jtemp70
    class(JObject), pointer :: jtemp71
    class(JObject), pointer :: jtemp72
    class(JObject), pointer :: jtemp73
    class(JObject), pointer :: jtemp74
    class(JObject), pointer :: jtemp75
    class(JObject), pointer :: jtemp76
    class(JObject), pointer :: jtemp77
    class(JObject), pointer :: jtemp78
    class(JObject), pointer :: jtemp79
    class(JObject), pointer :: jtemp80
    class(JObject), pointer :: jtemp81
    class(JObject), pointer :: jtemp82
    class(JObject), pointer :: jtemp83
    class(JObject), pointer :: jtemp84
    class(JObject), pointer :: jtemp85
    class(JObject), pointer :: jtemp86
    class(JObject), pointer :: jtemp87
    class(JObject), pointer :: jtemp88
    class(JObject), pointer :: jtemp89
    class(JObject), pointer :: jtemp90
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_keyActionJDialog => JDialog_jnew_0()
        this%f_titleJLabel => JLabel_jnew_0()
        this%f_addKeyJLabel => JLabel_jnew_0()
        this%f_keyNameJComboBox => JComboBox_jnew_0()
        this%f_timeJTextField => JTextField_jnew_0()
        this%f_holdTimeJLabel => JLabel_jnew_0()
        this%f_inputAutomationTypeJComboBox => JComboBox_jnew_0()
        this%f_inputTypeJLabel => JLabel_jnew_0()
        this%f_delayJTextField => JTextField_jnew_0()
        this%f_delayBetweenJLabel => JLabel_jnew_0()
        this%f_testJLabel => JLabel_jnew_0()
        this%f_textJTextField => JTextField_jnew_0()
        this%f_pressJRadioButton => JRadioButton_jnew_0()
        this%f_releaseJRadioButton => JRadioButton_jnew_0()
        this%f_normalJRadioButton => JRadioButton_jnew_0()
        this%f_simultaneousJRadioButton => JRadioButton_jnew_0()
        this%f_sequenceJRadioButton => JRadioButton_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_okJButton => JButton_jnew_0()
        this%f_keyIntegerJComboBox => JComboBox_jnew_0()
        this%f_keyActionJButton => JButton_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_keyActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(255, 280))
        call this%f_titleJLabel%jm_setHorizontalAlignment_1(SwingConstants_jstatic_CENTER())
        call this%f_titleJLabel%jm_setText_1('Keyboard Input Options')
        call this%f_addKeyJLabel%jm_setText_1('Add Key:')
        call this%f_keyNameJComboBox%jm_addActionListener_1(ActionListener_jnew_0())
        jtemp7 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_timeJTextField%jm_setText_1(jtemp7%f_ZERO)
        call this%f_holdTimeJLabel%jm_setText_1('Hold Time (ms):')
        call this%f_inputTypeJLabel%jm_setText_1('Input Type:')
        jtemp8 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_delayJTextField%jm_setText_1(jtemp8%f_ZERO)
        call this%f_delayBetweenJLabel%jm_setText_1('Delay Between Keys (ms):')
        call this%f_testJLabel%jm_setText_1('Text:')
        jtemp9 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_textJTextField%jm_setText_1(jtemp9%f_ZERO)
        call this%f_pressJRadioButton%jm_setText_1('Press')
        call this%f_pressJRadioButton%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_pressJRadioButton%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_pressJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_releaseJRadioButton%jm_setText_1('Release')
        call this%f_releaseJRadioButton%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_releaseJRadioButton%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_releaseJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_normalJRadioButton%jm_setSelected_1(.true.)
        call this%f_normalJRadioButton%jm_setText_1('Normal')
        call this%f_normalJRadioButton%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_normalJRadioButton%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_normalJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_simultaneousJRadioButton%jm_setSelected_1(.true.)
        call this%f_simultaneousJRadioButton%jm_setText_1('Simultaneous')
        call this%f_simultaneousJRadioButton%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_simultaneousJRadioButton%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_simultaneousJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_sequenceJRadioButton%jm_setText_1('Sequence')
        call this%f_sequenceJRadioButton%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_sequenceJRadioButton%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_sequenceJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_okJButton%jm_setText_1('OK')
        call this%f_okJButton%jm_setHorizontalTextPosition_1(SwingConstants_jstatic_CENTER())
        call this%f_okJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jPanel1%jm_add_1(this%f_okJButton)
        call this%f_keyIntegerJComboBox%jm_addActionListener_1(ActionListener_jnew_0())
        j_keyActionJDialogLayout => GroupLayout_jnew_1(this%f_keyActionJDialog%jm_getContentPane_0())
        jtemp10 => this%f_keyActionJDialog%jm_getContentPane_0()
        call jtemp10%jm_setLayout_1(j_keyActionJDialogLayout)
        associate (jstatic_N75179 => GroupLayout_jstatic_Alignment(), jstatic_N75306 => GroupLayout_jstatic_Alignment(), jstatic_N75404 => GroupLayout_jstatic_Alignment(), jstatic_N75558 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75624 => GroupLayout_jstatic_Alignment(), jstatic_N75696 => GroupLayout_jstatic_Alignment(), jstatic_N75835 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76037 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76077 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76117 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76167 => GroupLayout_jstatic_Alignment(), jstatic_N76359 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76508 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76563 => GroupLayout_jstatic_Alignment())
        jtemp33 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp27 => j_keyActionJDialogLayout%jm_createParallelGroup_2(jstatic_N75404%f_LEADING, .false.)
        jtemp32 => jtemp33%jm_addComponent_4(this%f_keyNameJComboBox, 0, 101, Short_jstatic_MAX_VALUE())
        jtemp26 => jtemp27%jm_addComponent_4(this%f_addKeyJLabel, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp30 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75624%f_TRAILING)
        jtemp31 => jtemp32%jm_addPreferredGap_1(jstatic_N75835%f_RELATED)
        jtemp29 => jtemp30%jm_addComponent_4(this%f_inputAutomationTypeJComboBox, 0, 148, Short_jstatic_MAX_VALUE())
        jtemp39 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp25 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp28 => jtemp29%jm_addComponent_5(this%f_textJTextField, jstatic_N75696%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 148, Short_jstatic_MAX_VALUE())
        jtemp38 => jtemp39%jm_addComponent_1(this%f_normalJRadioButton)
        jtemp24 => jtemp25%jm_addGroup_1(jtemp26%jm_addComponent_4(this%f_inputTypeJLabel, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE()))
        jtemp37 => jtemp38%jm_addPreferredGap_1(jstatic_N76037%f_RELATED)
        jtemp23 => jtemp24%jm_addPreferredGap_1(jstatic_N75558%f_RELATED)
        jtemp36 => jtemp37%jm_addComponent_1(this%f_pressJRadioButton)
        jtemp35 => jtemp36%jm_addPreferredGap_1(jstatic_N76077%f_RELATED)
        jtemp42 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp22 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75306%f_LEADING)
        jtemp34 => jtemp35%jm_addComponent_1(this%f_releaseJRadioButton)
        jtemp41 => jtemp42%jm_addComponent_1(this%f_holdTimeJLabel)
        jtemp45 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp21 => jtemp22%jm_addGroup_1(jtemp23%jm_addGroup_1(jtemp28%jm_addGroup_1(jtemp31%jm_addComponent_4(this%f_keyIntegerJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), 41, GroupLayout_jstatic_PREFERRED_SIZE()))))
        jtemp40 => jtemp41%jm_addGap_3(22, 22, 22)
        jtemp44 => jtemp45%jm_addComponent_1(this%f_delayBetweenJLabel)
        jtemp48 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp20 => jtemp21%jm_addComponent_4(this%f_testJLabel, GroupLayout_jstatic_PREFERRED_SIZE(), 60, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp43 => jtemp44%jm_addPreferredGap_3(jstatic_N76359%f_RELATED, 15, Short_jstatic_MAX_VALUE())
        jtemp47 => jtemp48%jm_addComponent_1(this%f_simultaneousJRadioButton)
        jtemp19 => jtemp20%jm_addGroup_1(jtemp34%jm_addPreferredGap_3(jstatic_N76117%f_RELATED, 48, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp46 => jtemp47%jm_addPreferredGap_1(jstatic_N76508%f_RELATED)
        jtemp18 => jtemp19%jm_addGroup_2(jstatic_N76167%f_TRAILING, jtemp40%jm_addComponent_4(this%f_timeJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 113, Short_jstatic_MAX_VALUE()))
        jtemp17 => jtemp18%jm_addGroup_1(jtemp43%jm_addComponent_4(this%f_delayJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 68, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp16 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp15 => jtemp16%jm_addContainerGap_0()
        jtemp14 => jtemp15%jm_addGroup_1(jtemp17%jm_addGroup_1(jtemp46%jm_addComponent_1(this%f_sequenceJRadioButton)))
        jtemp13 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75179%f_LEADING)
        jtemp12 => jtemp13%jm_addGroup_1(jtemp14%jm_addContainerGap_0())
        jtemp11 => jtemp12%jm_addComponent_5(this%f_titleJLabel, jstatic_N76563%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 229, Short_jstatic_MAX_VALUE())
        call j_keyActionJDialogLayout%jm_setHorizontalGroup_1(jtemp11%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_DEFAULT_SIZE(), 229, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N76720 => GroupLayout_jstatic_Alignment(), jstatic_N76904 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76963 => GroupLayout_jstatic_Alignment(), jstatic_N77065 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77131 => GroupLayout_jstatic_Alignment(), jstatic_N77293 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77352 => GroupLayout_jstatic_Alignment(), jstatic_N77454 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77520 => GroupLayout_jstatic_Alignment(), jstatic_N77586 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77645 => GroupLayout_jstatic_Alignment(), jstatic_N77747 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77806 => GroupLayout_jstatic_Alignment(), jstatic_N77908 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77967 => GroupLayout_jstatic_Alignment(), jstatic_N78021 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp69 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N76963%f_BASELINE)
        jtemp67 => j_keyActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp68 => jtemp69%jm_addComponent_1(this%f_inputTypeJLabel)
        jtemp72 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N77131%f_BASELINE)
        jtemp66 => jtemp67%jm_addComponent_1(this%f_titleJLabel)
        jtemp71 => jtemp72%jm_addComponent_1(this%f_addKeyJLabel)
        jtemp65 => jtemp66%jm_addPreferredGap_1(jstatic_N76904%f_RELATED)
        jtemp70 => jtemp71%jm_addComponent_4(this%f_keyIntegerJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp64 => jtemp65%jm_addGroup_1(jtemp68%jm_addComponent_4(this%f_inputAutomationTypeJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp74 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N77352%f_BASELINE)
        jtemp63 => jtemp64%jm_addPreferredGap_1(jstatic_N77065%f_RELATED)
        jtemp73 => jtemp74%jm_addComponent_1(this%f_testJLabel)
        jtemp77 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N77520%f_BASELINE)
        jtemp62 => jtemp63%jm_addGroup_1(jtemp70%jm_addComponent_4(this%f_keyNameJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp76 => jtemp77%jm_addComponent_1(this%f_pressJRadioButton)
        jtemp61 => jtemp62%jm_addPreferredGap_1(jstatic_N77293%f_RELATED)
        jtemp75 => jtemp76%jm_addComponent_1(this%f_normalJRadioButton)
        jtemp60 => jtemp61%jm_addGroup_1(jtemp73%jm_addComponent_4(this%f_textJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp79 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N77645%f_BASELINE)
        jtemp59 => jtemp60%jm_addPreferredGap_1(jstatic_N77454%f_RELATED)
        jtemp78 => jtemp79%jm_addComponent_1(this%f_holdTimeJLabel)
        jtemp58 => jtemp59%jm_addGroup_1(jtemp75%jm_addComponent_1(this%f_releaseJRadioButton))
        jtemp81 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N77806%f_BASELINE)
        jtemp57 => jtemp58%jm_addPreferredGap_1(jstatic_N77586%f_RELATED)
        jtemp80 => jtemp81%jm_addComponent_1(this%f_delayBetweenJLabel)
        jtemp56 => jtemp57%jm_addGroup_1(jtemp78%jm_addComponent_4(this%f_timeJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp83 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N77967%f_BASELINE)
        jtemp55 => jtemp56%jm_addPreferredGap_1(jstatic_N77747%f_RELATED)
        jtemp82 => jtemp83%jm_addComponent_1(this%f_simultaneousJRadioButton)
        jtemp54 => jtemp55%jm_addGroup_1(jtemp80%jm_addComponent_4(this%f_delayJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp53 => jtemp54%jm_addPreferredGap_1(jstatic_N77908%f_RELATED)
        jtemp52 => jtemp53%jm_addGroup_1(jtemp82%jm_addComponent_1(this%f_sequenceJRadioButton))
        jtemp51 => jtemp52%jm_addPreferredGap_1(jstatic_N78021%f_RELATED)
        jtemp50 => jtemp51%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp49 => j_keyActionJDialogLayout%jm_createParallelGroup_1(jstatic_N76720%f_LEADING)
        call j_keyActionJDialogLayout%jm_setVerticalGroup_1(jtemp49%jm_addGroup_1(jtemp50%jm_addContainerGap_0()))
        end associate
        call this%jm_setMinimumSize_1(Dimension_jnew_2(100, 0))
        call this%f_keyActionJButton%jm_setText_1('Edit')
        call this%f_keyActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Key:')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N78435 => GroupLayout_jstatic_Alignment(), jstatic_N78514 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp87 => j_layout%jm_createSequentialGroup_0()
        jtemp86 => jtemp87%jm_addComponent_1(this%f_jLabel1)
        jtemp85 => jtemp86%jm_addPreferredGap_3(jstatic_N78514%f_RELATED, 49, Short_jstatic_MAX_VALUE())
        jtemp84 => j_layout%jm_createParallelGroup_1(jstatic_N78435%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp84%jm_addGroup_1(jtemp85%jm_addComponent_1(this%f_keyActionJButton)))
        end associate
        associate (jstatic_N78621 => GroupLayout_jstatic_Alignment(), jstatic_N78680 => GroupLayout_jstatic_Alignment())
        jtemp90 => j_layout%jm_createParallelGroup_1(jstatic_N78680%f_BASELINE)
        jtemp89 => jtemp90%jm_addComponent_1(this%f_jLabel1)
        jtemp88 => j_layout%jm_createParallelGroup_1(jstatic_N78621%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp88%jm_addGroup_1(jtemp89%jm_addComponent_1(this%f_keyActionJButton)))
        end associate
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_prependText_1(this, j_integer)
    class(KeyboardActionScriptInputJPanel), target :: this
    integer(4), value :: j_integer
    character(len=:), allocatable :: j_newKey
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_integer)) then
            j_newKey = (('&#' // JR_toString(j_integer)) // ';')
            call this%f_textJTextField%jm_setText_1((j_newKey // this%f_textJTextField%jm_getText_0()))
        end if
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_keyIntegerJComboBox_3f0e166d(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_keyIntegerJComboBox%jm_getSelectedIndex_0()
        call this%f_keyNameJComboBox%jm_setSelectedIndex_1(this%f_keyIntegerJComboBox%jm_getSelectedIndex_0())
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_sequenceJRadioButto_8b64453f(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(CommonPhoneStrings), pointer :: jtemp91
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_sequenceJRadioButton%jm_isSelected_0()) then
            jtemp91 => CommonPhoneStrings_jm_getInstance_0()
            call this%f_delayJTextField%jm_setText_1(jtemp91%f_ONE)
            call this%f_simultaneousJRadioButton%jm_setSelected_1(.false.)
        end if
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_simultaneousJRadioB_3968b545(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(CommonPhoneStrings), pointer :: jtemp92
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_simultaneousJRadioButton%jm_isSelected_0()) then
            jtemp92 => CommonPhoneStrings_jm_getInstance_0()
            call this%f_delayJTextField%jm_setText_1(jtemp92%f_ZERO)
            call this%f_sequenceJRadioButton%jm_setSelected_1(.false.)
        end if
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_keyNameJComboBoxAct_5e8f9f06(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    integer(4) :: j_integer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_integer = this%jm_getSelectedKey_0()
        call this%jm_prependText_1(j_integer)
        call this%f_keyIntegerJComboBox%jm_setSelectedIndex_1(this%f_keyNameJComboBox%jm_getSelectedIndex_0())
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_okJButtonActionPerformed_1(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp93
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_update_0()
            jtemp93 => this%jm_getKeyActionJDialog_0()
            call jtemp93%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_keyActionJButtonAct_843064bc(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp94
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp94 => this%jm_getKeyActionJDialog_0()
        call jtemp94%jm_setVisible_1(.true.)
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_normalJRadioButtonA_b7ee7799(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_normalJRadioButton%jm_isSelected_0()) then
            call this%f_keyActionScriptInputInterface%jm_setNormal_0()
            call this%f_pressJRadioButton%jm_setSelected_1(.false.)
            call this%f_releaseJRadioButton%jm_setSelected_1(.false.)
        end if
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_releaseJRadioButton_de31798b(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_releaseJRadioButton%jm_isSelected_0()) then
            call this%f_keyActionScriptInputInterface%jm_setRelease_1(.true.)
            call this%f_keyActionScriptInputInterface%jm_setPress_1(.false.)
            call this%f_pressJRadioButton%jm_setSelected_1(.false.)
            call this%f_normalJRadioButton%jm_setSelected_1(.false.)
        end if
  end subroutine

  recursive subroutine KeyboardActionScriptInputJPanel_jm_pressJRadioButtonAc_30bd210f(this, j_evt)
    class(KeyboardActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_pressJRadioButton%jm_isSelected_0()) then
            call this%f_keyActionScriptInputInterface%jm_setPress_1(.true.)
            call this%f_keyActionScriptInputInterface%jm_setRelease_1(.false.)
            call this%f_releaseJRadioButton%jm_setSelected_1(.false.)
            call this%f_normalJRadioButton%jm_setSelected_1(.false.)
        end if
  end subroutine
end module KeyboardActionScriptInputJPanel_m

