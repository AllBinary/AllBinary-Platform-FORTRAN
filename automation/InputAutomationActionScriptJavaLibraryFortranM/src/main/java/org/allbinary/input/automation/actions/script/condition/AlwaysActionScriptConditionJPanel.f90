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
! package org.allbinary.input.automation.actions.script.condition
module AlwaysActionScriptConditionJPanel_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use Dimension_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use AlwaysActionScriptConditionInterface_m
  implicit none

  type, extends(JPanel) :: AlwaysActionScriptConditionJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AlwaysActionScriptConditionInterface), pointer :: f_alwaysActionScriptConditionInterface => null()
    class(JButton), pointer :: f_alwaysActionJButton => null()
    class(JDialog), pointer :: f_alwaysActionJDialog => null()
    class(JComboBox), pointer :: f_alwaysJComboBox => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JButton), pointer :: f_okJButton => null()
    class(JLabel), pointer :: f_titleJLabel => null()
  contains
    procedure :: jm_set_0 => AlwaysActionScriptConditionJPanel_jm_set_0
    procedure :: jm_update_0 => AlwaysActionScriptConditionJPanel_jm_update_0
    procedure :: jm_getAlwaysActionJDialog_0 => AlwaysActionScriptConditionJPanel_jm_getAlwaysActionJDialog_0
    procedure :: jm_setAlwaysActionJDialog_1 => AlwaysActionScriptConditionJPanel_jm_setAlwaysActionJDialog_1
    procedure :: jm_initComponents_0 => AlwaysActionScriptConditionJPanel_jm_initComponents_0
    procedure :: jm_okJButtonActionPerformed_1 => AlwaysActionScriptConditionJPanel_jm_okJButtonActionPerformed_1
    procedure :: jm_alwaysActionJButtonActionPerformed_1 => AlwaysActionScriptConditionJPanel_jm_alwaysActionJButt_9d67fc27
  end type


contains

  function AlwaysActionScriptConditionJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AlwaysActionScriptConditionJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AlwaysActionScriptConditionJPanel)
      jresult => object
    end select
  end function

  recursive function AlwaysActionScriptConditionJPanel_jnew_1(j_alwaysActionScriptConditionInterface) result(this)
    class(AlwaysActionScriptConditionInterface), target, optional :: j_alwaysActionScriptConditionInterface
    class(AlwaysActionScriptConditionJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AlwaysActionScriptConditionJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_alwaysActionScriptConditionInterface => j_alwaysActionScriptConditionInterface
        call this%jm_set_0()
  end function

  recursive subroutine AlwaysActionScriptConditionJPanel_jm_set_0(this)
    class(AlwaysActionScriptConditionJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_alwaysActionScriptConditionInterface%jm_isIsOn_0()) then
            call this%f_alwaysJComboBox%jm_setSelectedIndex_1(0)
        else
            call this%f_alwaysJComboBox%jm_setSelectedIndex_1(1)
        end if
        call this%f_alwaysActionScriptConditionInterface%jm_log_0()
  end subroutine

  recursive subroutine AlwaysActionScriptConditionJPanel_jm_update_0(this)
    class(AlwaysActionScriptConditionJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%f_alwaysJComboBox%jm_getSelectedIndex_0() == 0)) then
            call this%f_alwaysActionScriptConditionInterface%jm_setIsOn_1(.true.)
        else
            call this%f_alwaysActionScriptConditionInterface%jm_setIsOn_1(.false.)
        end if
        call this%f_alwaysActionScriptConditionInterface%jm_log_0()
  end subroutine

  recursive function AlwaysActionScriptConditionJPanel_jm_getAlwaysActionJDialog_0(this) result(jresult)
    class(AlwaysActionScriptConditionJPanel), target :: this
    class(JDialog), pointer :: jresult
        jresult => this%f_alwaysActionJDialog
        return
  end function

  recursive subroutine AlwaysActionScriptConditionJPanel_jm_setAlwaysActionJDialog_1(this, j_alwaysActionJDialog)
    class(AlwaysActionScriptConditionJPanel), target :: this
    class(JDialog), target, optional :: j_alwaysActionJDialog
        this%f_alwaysActionJDialog => j_alwaysActionJDialog
  end subroutine

  recursive subroutine AlwaysActionScriptConditionJPanel_jm_initComponents_0(this)
    class(AlwaysActionScriptConditionJPanel), target :: this
    class(GroupLayout), pointer :: j_alwaysActionJDialogLayout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_alwaysActionJDialog => JDialog_jnew_0()
        this%f_titleJLabel => JLabel_jnew_0()
        this%f_okJButton => JButton_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_alwaysJComboBox => JComboBox_jnew_0()
        this%f_alwaysActionJButton => JButton_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_alwaysActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(250, 150))
        call this%f_titleJLabel%jm_setText_1('Always Condition Options')
        call this%f_okJButton%jm_setText_1('OK')
        call this%f_okJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel2%jm_setText_1('On:')
        call this%f_alwaysJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString('true'), JString('false')]))
        j_alwaysActionJDialogLayout => GroupLayout_jnew_1(this%f_alwaysActionJDialog%jm_getContentPane_0())
        jtemp1 => this%f_alwaysActionJDialog%jm_getContentPane_0()
        call jtemp1%jm_setLayout_1(j_alwaysActionJDialogLayout)
        associate (jstatic_N69072 => GroupLayout_jstatic_Alignment(), jstatic_N69163 => GroupLayout_jstatic_Alignment(), jstatic_N69270 => GroupLayout_jstatic_Alignment(), jstatic_N69302 => GroupLayout_jstatic_Alignment(), jstatic_N69377 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp13 => j_alwaysActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp12 => jtemp13%jm_addComponent_1(this%f_jLabel2)
        jtemp11 => jtemp12%jm_addPreferredGap_3(jstatic_N69377%f_RELATED, GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp10 => j_alwaysActionJDialogLayout%jm_createParallelGroup_2(jstatic_N69270%f_LEADING, .false.)
        jtemp9 => jtemp10%jm_addGroup_2(jstatic_N69302%f_TRAILING, jtemp11%jm_addComponent_4(this%f_alwaysJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp8 => j_alwaysActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp7 => jtemp8%jm_addGap_3(47, 47, 47)
        jtemp15 => j_alwaysActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp14 => jtemp15%jm_addGap_3(79, 79, 79)
        jtemp6 => j_alwaysActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69163%f_LEADING)
        jtemp5 => jtemp6%jm_addGroup_1(jtemp7%jm_addGroup_1(jtemp9%jm_addComponent_1(this%f_titleJLabel)))
        jtemp4 => j_alwaysActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp3 => jtemp4%jm_addGroup_1(jtemp5%jm_addGroup_1(jtemp14%jm_addComponent_1(this%f_okJButton)))
        jtemp2 => j_alwaysActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69072%f_LEADING)
        call j_alwaysActionJDialogLayout%jm_setHorizontalGroup_1(jtemp2%jm_addGroup_1(jtemp3%jm_addContainerGap_2(45, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N69650 => GroupLayout_jstatic_Alignment(), jstatic_N69805 => GroupLayout_jstatic_Alignment())
        jtemp23 => j_alwaysActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp25 => j_alwaysActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69805%f_BASELINE)
        jtemp22 => jtemp23%jm_addContainerGap_0()
        jtemp24 => jtemp25%jm_addComponent_4(this%f_alwaysJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp21 => jtemp22%jm_addComponent_1(this%f_titleJLabel)
        jtemp20 => jtemp21%jm_addGap_3(20, 20, 20)
        jtemp19 => jtemp20%jm_addGroup_1(jtemp24%jm_addComponent_1(this%f_jLabel2))
        jtemp18 => jtemp19%jm_addGap_3(15, 15, 15)
        jtemp17 => jtemp18%jm_addComponent_1(this%f_okJButton)
        jtemp16 => j_alwaysActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69650%f_LEADING)
        call j_alwaysActionJDialogLayout%jm_setVerticalGroup_1(jtemp16%jm_addGroup_1(jtemp17%jm_addContainerGap_0()))
        end associate
        call this%jm_setMinimumSize_1(Dimension_jnew_2(100, 0))
        call this%f_alwaysActionJButton%jm_setText_1('Edit')
        call this%f_alwaysActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Always:')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N70261 => GroupLayout_jstatic_Alignment(), jstatic_N70340 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp29 => j_layout%jm_createSequentialGroup_0()
        jtemp28 => jtemp29%jm_addComponent_1(this%f_jLabel1)
        jtemp27 => jtemp28%jm_addPreferredGap_3(jstatic_N70340%f_RELATED, 33, Short_jstatic_MAX_VALUE())
        jtemp26 => j_layout%jm_createParallelGroup_1(jstatic_N70261%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp26%jm_addGroup_1(jtemp27%jm_addComponent_1(this%f_alwaysActionJButton)))
        end associate
        associate (jstatic_N70447 => GroupLayout_jstatic_Alignment(), jstatic_N70506 => GroupLayout_jstatic_Alignment())
        jtemp32 => j_layout%jm_createParallelGroup_1(jstatic_N70506%f_BASELINE)
        jtemp31 => jtemp32%jm_addComponent_1(this%f_jLabel1)
        jtemp30 => j_layout%jm_createParallelGroup_1(jstatic_N70447%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp30%jm_addGroup_1(jtemp31%jm_addComponent_1(this%f_alwaysActionJButton)))
        end associate
  end subroutine

  recursive subroutine AlwaysActionScriptConditionJPanel_jm_okJButtonActionPerformed_1(this, j_evt)
    class(AlwaysActionScriptConditionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp33
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_update_0()
        jtemp33 => this%jm_getAlwaysActionJDialog_0()
        call jtemp33%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine AlwaysActionScriptConditionJPanel_jm_alwaysActionJButt_9d67fc27(this, j_evt)
    class(AlwaysActionScriptConditionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp34 => this%jm_getAlwaysActionJDialog_0()
        call jtemp34%jm_setVisible_1(.true.)
  end subroutine
end module AlwaysActionScriptConditionJPanel_m

