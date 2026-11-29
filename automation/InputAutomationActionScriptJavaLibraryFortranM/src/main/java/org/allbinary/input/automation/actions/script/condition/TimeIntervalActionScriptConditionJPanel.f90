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
module TimeIntervalActionScriptConditionJPanel_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use Dimension_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use TimeIntervalActionScriptConditionInterface_m
  use TimeDelayHelper_m
  implicit none

  type, extends(JPanel) :: TimeIntervalActionScriptConditionJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TimeIntervalActionScriptConditionInterface), pointer :: f_timeIntervalActionScriptConditionInterface => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JButton), pointer :: f_okJButton => null()
    class(JButton), pointer :: f_timeIntervalActionJButton => null()
    class(JDialog), pointer :: f_timeIntervalActionJDialog => null()
    class(JTextField), pointer :: f_timeIntervalJTextField => null()
    class(JLabel), pointer :: f_titleJLabel => null()
  contains
    procedure :: jm_set_0 => TimeIntervalActionScriptConditionJPanel_jm_set_0
    procedure :: jm_update_0 => TimeIntervalActionScriptConditionJPanel_jm_update_0
    procedure :: jm_getTimeIntervalJTextField_0 => TimeIntervalActionScriptConditionJPanel_jm_getTimeInte_61a5dbfd
    procedure :: jm_setTimeIntervalJTextField_1 => TimeIntervalActionScriptConditionJPanel_jm_setTimeInte_1172a50a
    procedure :: jm_getTimeIntervalActionJDialog_0 => TimeIntervalActionScriptConditionJPanel_jm_getTimeInte_457e28c4
    procedure :: jm_setTimeIntervalActionJDialog_1 => TimeIntervalActionScriptConditionJPanel_jm_setTimeInte_4d963439
    procedure :: jm_initComponents_0 => TimeIntervalActionScriptConditionJPanel_jm_initComponents_0
    procedure :: jm_okJButtonActionPerformed_1 => TimeIntervalActionScriptConditionJPanel_jm_okJButtonAc_5996771b
    procedure :: jm_timeIntervalActionJButtonActionPerformed_1 => TimeIntervalActionScriptConditionJPanel_jm_timeInterva_4456a2c7
  end type


contains

  function TimeIntervalActionScriptConditionJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeIntervalActionScriptConditionJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeIntervalActionScriptConditionJPanel)
      jresult => object
    end select
  end function

  recursive function TimeIntervalActionScriptConditionJPanel_jnew_1(j_timeIntervalActionScriptConditionInterface) result(this)
    class(TimeIntervalActionScriptConditionInterface), target, optional :: j_timeIntervalActionScriptConditionInterface
    class(TimeIntervalActionScriptConditionJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TimeIntervalActionScriptConditionJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_timeIntervalActionScriptConditionInterface => j_timeIntervalActionScriptConditionInterface
        call this%jm_set_0()
  end function

  recursive subroutine TimeIntervalActionScriptConditionJPanel_jm_set_0(this)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jtemp1
    class(TimeDelayHelper), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%f_timeIntervalActionScriptConditionInterface%jm_getTimeDelayHelper_0()
        jtemp1 => this%jm_getTimeIntervalJTextField_0()
        call jtemp1%jm_setText_1(JR_intString(jtemp2%f_delay))
        call this%f_timeIntervalActionScriptConditionInterface%jm_log_0()
  end subroutine

  recursive subroutine TimeIntervalActionScriptConditionJPanel_jm_update_0(this)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(TimeDelayHelper), pointer :: jtemp3
    class(JTextField), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => this%jm_getTimeIntervalJTextField_0()
        jtemp3 => this%f_timeIntervalActionScriptConditionInterface%jm_getTimeDelayHelper_0()
        jtemp3%f_delay = jtemp4%jm_getText_0()
        call this%f_timeIntervalActionScriptConditionInterface%jm_log_0()
  end subroutine

  recursive function TimeIntervalActionScriptConditionJPanel_jm_getTimeInte_61a5dbfd(this) result(jresult)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_timeIntervalJTextField
        return
  end function

  recursive subroutine TimeIntervalActionScriptConditionJPanel_jm_setTimeInte_1172a50a(this, j_timeIntervalJTextField)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_timeIntervalJTextField
        this%f_timeIntervalJTextField => j_timeIntervalJTextField
  end subroutine

  recursive function TimeIntervalActionScriptConditionJPanel_jm_getTimeInte_457e28c4(this) result(jresult)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(JDialog), pointer :: jresult
        jresult => this%f_timeIntervalActionJDialog
        return
  end function

  recursive subroutine TimeIntervalActionScriptConditionJPanel_jm_setTimeInte_4d963439(this, j_timeIntervalActionJDialog)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(JDialog), target, optional :: j_timeIntervalActionJDialog
        this%f_timeIntervalActionJDialog => j_timeIntervalActionJDialog
  end subroutine

  recursive subroutine TimeIntervalActionScriptConditionJPanel_jm_initComponents_0(this)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(GroupLayout), pointer :: j_timeIntervalActionJDialogLayout
    class(GroupLayout), pointer :: j_layout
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
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_timeIntervalActionJDialog => JDialog_jnew_0()
        this%f_titleJLabel => JLabel_jnew_0()
        this%f_okJButton => JButton_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_timeIntervalJTextField => JTextField_jnew_0()
        this%f_timeIntervalActionJButton => JButton_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_timeIntervalActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(250, 150))
        call this%f_titleJLabel%jm_setText_1('Time Interval Condition Options')
        call this%f_okJButton%jm_setText_1('OK')
        call this%f_okJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel2%jm_setText_1('Time (ms):')
        j_timeIntervalActionJDialogLayout => GroupLayout_jnew_1(this%f_timeIntervalActionJDialog%jm_getContentPane_0())
        jtemp5 => this%f_timeIntervalActionJDialog%jm_getContentPane_0()
        call jtemp5%jm_setLayout_1(j_timeIntervalActionJDialogLayout)
        associate (jstatic_N69174 => GroupLayout_jstatic_Alignment(), jstatic_N69265 => GroupLayout_jstatic_Alignment(), jstatic_N69293 => GroupLayout_jstatic_Alignment(), jstatic_N69379 => GroupLayout_jstatic_Alignment(), jstatic_N69482 => GroupLayout_jstatic_Alignment())
        jtemp19 => j_timeIntervalActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp18 => jtemp19%jm_addComponent_1(this%f_jLabel2)
        jtemp17 => jtemp18%jm_addGap_3(16, 16, 16)
        jtemp16 => j_timeIntervalActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69482%f_LEADING)
        jtemp12 => j_timeIntervalActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp15 => jtemp16%jm_addGroup_1(jtemp17%jm_addComponent_4(this%f_timeIntervalJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 85, Short_jstatic_MAX_VALUE()))
        jtemp11 => jtemp12%jm_addGap_3(82, 82, 82)
        jtemp14 => j_timeIntervalActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp13 => jtemp14%jm_addGap_3(32, 32, 32)
        jtemp10 => j_timeIntervalActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69265%f_TRAILING)
        jtemp9 => jtemp10%jm_addGroup_2(jstatic_N69293%f_LEADING, jtemp11%jm_addComponent_1(this%f_okJButton))
        jtemp8 => j_timeIntervalActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp7 => jtemp8%jm_addGroup_1(jtemp9%jm_addGroup_2(jstatic_N69379%f_LEADING, jtemp13%jm_addGroup_1(jtemp15%jm_addComponent_1(this%f_titleJLabel))))
        jtemp6 => j_timeIntervalActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69174%f_LEADING)
        call j_timeIntervalActionJDialogLayout%jm_setHorizontalGroup_1(jtemp6%jm_addGroup_1(jtemp7%jm_addContainerGap_2(36, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N69716 => GroupLayout_jstatic_Alignment(), jstatic_N69871 => GroupLayout_jstatic_Alignment())
        jtemp27 => j_timeIntervalActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp29 => j_timeIntervalActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69871%f_BASELINE)
        jtemp26 => jtemp27%jm_addContainerGap_0()
        jtemp28 => jtemp29%jm_addComponent_1(this%f_jLabel2)
        jtemp25 => jtemp26%jm_addComponent_1(this%f_titleJLabel)
        jtemp24 => jtemp25%jm_addGap_3(20, 20, 20)
        jtemp23 => jtemp24%jm_addGroup_1(jtemp28%jm_addComponent_4(this%f_timeIntervalJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp22 => jtemp23%jm_addGap_3(15, 15, 15)
        jtemp21 => jtemp22%jm_addComponent_1(this%f_okJButton)
        jtemp20 => j_timeIntervalActionJDialogLayout%jm_createParallelGroup_1(jstatic_N69716%f_LEADING)
        call j_timeIntervalActionJDialogLayout%jm_setVerticalGroup_1(jtemp20%jm_addGroup_1(jtemp21%jm_addContainerGap_0()))
        end associate
        call this%jm_setMinimumSize_1(Dimension_jnew_2(100, 0))
        call this%f_timeIntervalActionJButton%jm_setText_1('Edit')
        call this%f_timeIntervalActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Time Interval:')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N70327 => GroupLayout_jstatic_Alignment(), jstatic_N70406 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp33 => j_layout%jm_createSequentialGroup_0()
        jtemp32 => jtemp33%jm_addComponent_1(this%f_jLabel1)
        jtemp31 => jtemp32%jm_addPreferredGap_3(jstatic_N70406%f_RELATED, GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp30 => j_layout%jm_createParallelGroup_1(jstatic_N70327%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp30%jm_addGroup_1(jtemp31%jm_addComponent_1(this%f_timeIntervalActionJButton)))
        end associate
        associate (jstatic_N70525 => GroupLayout_jstatic_Alignment(), jstatic_N70584 => GroupLayout_jstatic_Alignment())
        jtemp36 => j_layout%jm_createParallelGroup_1(jstatic_N70584%f_BASELINE)
        jtemp35 => jtemp36%jm_addComponent_1(this%f_jLabel1)
        jtemp34 => j_layout%jm_createParallelGroup_1(jstatic_N70525%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp34%jm_addGroup_1(jtemp35%jm_addComponent_1(this%f_timeIntervalActionJButton)))
        end associate
  end subroutine

  recursive subroutine TimeIntervalActionScriptConditionJPanel_jm_okJButtonAc_5996771b(this, j_evt)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp37
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_update_0()
        jtemp37 => this%jm_getTimeIntervalActionJDialog_0()
        call jtemp37%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine TimeIntervalActionScriptConditionJPanel_jm_timeInterva_4456a2c7(this, j_evt)
    class(TimeIntervalActionScriptConditionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp38
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp38 => this%jm_getTimeIntervalActionJDialog_0()
        call jtemp38%jm_setVisible_1(.true.)
  end subroutine
end module TimeIntervalActionScriptConditionJPanel_m

