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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
module ActionScriptItemJPanel_m
  use JR_m
  use Dimension_m
  use GridLayout_m
  use Short_m
  implicit none

  type, extends(JPanel) :: ActionScriptItemJPanel
    class(JPanel), pointer :: f_childActionScriptConditionJPanel => null()
    class(JPanel), pointer :: f_newActionScriptConditionJPanel => null()
    class(JPanel), pointer :: f_newActionScriptInputJPanel => null()
    class(JPanel), pointer :: f_removeJPanel => null()
    class(JPanel), pointer :: f_scriptItemJPanel => null()
  contains
    procedure :: jm_getNewActionScriptInputJPanel_0 => ActionScriptItemJPanel_jm_getNewActionScriptInputJPanel_0
    procedure :: jm_setNewActionScriptInputJPanel_1 => ActionScriptItemJPanel_jm_setNewActionScriptInputJPanel_1
    procedure :: jm_getRemoveJPanel_0 => ActionScriptItemJPanel_jm_getRemoveJPanel_0
    procedure :: jm_setRemoveJPanel_1 => ActionScriptItemJPanel_jm_setRemoveJPanel_1
    procedure :: jm_getScriptItemJPanel_0 => ActionScriptItemJPanel_jm_getScriptItemJPanel_0
    procedure :: jm_setScriptItemJPanel_1 => ActionScriptItemJPanel_jm_setScriptItemJPanel_1
    procedure :: jm_getNewActionScriptConditionJPanel_0 => ActionScriptItemJPanel_jm_getNewActionScriptConditionJPanel_0
    procedure :: jm_setNewActionScriptConditionJPanel_1 => ActionScriptItemJPanel_jm_setNewActionScriptConditionJPanel_1
    procedure :: jm_getChildActionScriptConditionJPanel_0 => ActionScriptItemJPanel_jm_getChildActionScriptConditionJPanel_0
    procedure :: jm_setChildActionScriptConditionJPanel_1 => ActionScriptItemJPanel_jm_setChildActionScriptConditionJPanel_1
    procedure :: jm_initComponents_0 => ActionScriptItemJPanel_jm_initComponents_0
  end type


contains

  function ActionScriptItemJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActionScriptItemJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActionScriptItemJPanel)
      jresult => object
    end select
  end function

  recursive function ActionScriptItemJPanel_jnew_0() result(this)
    class(ActionScriptItemJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ActionScriptItemJPanel'
    
    
    
    
    
        call this%jm_initComponents_0()
  end function

  recursive function ActionScriptItemJPanel_jm_getNewActionScriptInputJPanel_0(this) result(jresult)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_newActionScriptInputJPanel
        return
  end function

  recursive subroutine ActionScriptItemJPanel_jm_setNewActionScriptInputJPanel_1(this, j_newActionScriptInputJPanel)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), target, optional :: j_newActionScriptInputJPanel
        this%f_newActionScriptInputJPanel => j_newActionScriptInputJPanel
  end subroutine

  recursive function ActionScriptItemJPanel_jm_getRemoveJPanel_0(this) result(jresult)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_removeJPanel
        return
  end function

  recursive subroutine ActionScriptItemJPanel_jm_setRemoveJPanel_1(this, j_removeJPanel)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), target, optional :: j_removeJPanel
        this%f_removeJPanel => j_removeJPanel
  end subroutine

  recursive function ActionScriptItemJPanel_jm_getScriptItemJPanel_0(this) result(jresult)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_scriptItemJPanel
        return
  end function

  recursive subroutine ActionScriptItemJPanel_jm_setScriptItemJPanel_1(this, j_scriptItemJPanel)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), target, optional :: j_scriptItemJPanel
        this%f_scriptItemJPanel => j_scriptItemJPanel
  end subroutine

  recursive function ActionScriptItemJPanel_jm_getNewActionScriptConditionJPanel_0(this) result(jresult)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_newActionScriptConditionJPanel
        return
  end function

  recursive subroutine ActionScriptItemJPanel_jm_setNewActionScriptConditionJPanel_1(this, j_newActionScriptConditionJPanel)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), target, optional :: j_newActionScriptConditionJPanel
        this%f_newActionScriptConditionJPanel => j_newActionScriptConditionJPanel
  end subroutine

  recursive function ActionScriptItemJPanel_jm_getChildActionScriptConditionJPanel_0(this) result(jresult)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_childActionScriptConditionJPanel
        return
  end function

  recursive subroutine ActionScriptItemJPanel_jm_setChildActionScriptConditionJPanel_1(this, j_childActionScriptConditionJPanel)
    class(ActionScriptItemJPanel), target :: this
    class(JPanel), target, optional :: j_childActionScriptConditionJPanel
        this%f_childActionScriptConditionJPanel => j_childActionScriptConditionJPanel
  end subroutine

  recursive subroutine ActionScriptItemJPanel_jm_initComponents_0(this)
    class(ActionScriptItemJPanel), target :: this
    class(GroupLayout), pointer :: j_childActionScriptConditionJPanelLayout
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_newActionScriptInputJPanel => JPanel_jnew_0()
        this%f_childActionScriptConditionJPanel => JPanel_jnew_0()
        this%f_newActionScriptConditionJPanel => JPanel_jnew_0()
        this%f_scriptItemJPanel => JPanel_jnew_0()
        this%f_removeJPanel => JPanel_jnew_0()
        call this%f_newActionScriptInputJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        j_childActionScriptConditionJPanelLayout => GroupLayout_jnew_1(this%f_childActionScriptConditionJPanel)
        call this%f_childActionScriptConditionJPanel%jm_setLayout_1(j_childActionScriptConditionJPanelLayout)
        associate (jstatic_N67625 => GroupLayout_jstatic_Alignment())
        jtemp1 => j_childActionScriptConditionJPanelLayout%jm_createParallelGroup_1(jstatic_N67625%f_LEADING)
        call j_childActionScriptConditionJPanelLayout%jm_setHorizontalGroup_1(jtemp1%jm_addGap_3(0, 229, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N67726 => GroupLayout_jstatic_Alignment())
        jtemp2 => j_childActionScriptConditionJPanelLayout%jm_createParallelGroup_1(jstatic_N67726%f_LEADING)
        call j_childActionScriptConditionJPanelLayout%jm_setVerticalGroup_1(jtemp2%jm_addGap_3(0, 8, Short_jstatic_MAX_VALUE()))
        end associate
        call this%f_newActionScriptConditionJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        call this%f_scriptItemJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 1))
        call this%f_removeJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 1))
        call this%f_removeJPanel%jm_setMinimumSize_1(Dimension_jnew_2(30, 20))
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N68115 => GroupLayout_jstatic_Alignment(), jstatic_N68230 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp9 => j_layout%jm_createSequentialGroup_0()
        jtemp8 => jtemp9%jm_addComponent_4(this%f_scriptItemJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), 167, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp7 => jtemp8%jm_addPreferredGap_1(jstatic_N68230%f_RELATED)
        jtemp6 => j_layout%jm_createParallelGroup_1(jstatic_N68115%f_LEADING)
        jtemp5 => jtemp6%jm_addGroup_1(jtemp7%jm_addComponent_4(this%f_removeJPanel, GroupLayout_jstatic_DEFAULT_SIZE(), 56, Short_jstatic_MAX_VALUE()))
        jtemp4 => jtemp5%jm_addComponent_4(this%f_newActionScriptInputJPanel, GroupLayout_jstatic_DEFAULT_SIZE(), 229, Short_jstatic_MAX_VALUE())
        jtemp3 => jtemp4%jm_addComponent_4(this%f_newActionScriptConditionJPanel, GroupLayout_jstatic_DEFAULT_SIZE(), 229, Short_jstatic_MAX_VALUE())
        call j_layout%jm_setHorizontalGroup_1(jtemp3%jm_addComponent_4(this%f_childActionScriptConditionJPanel, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N68509 => GroupLayout_jstatic_Alignment(), jstatic_N68635 => GroupLayout_jstatic_Alignment(), jstatic_N68719 => GroupLayout_jstatic_Alignment(), jstatic_N68785 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N68873 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N68949 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp19 => j_layout%jm_createParallelGroup_1(jstatic_N68635%f_LEADING)
        jtemp18 => jtemp19%jm_addComponent_4(this%f_scriptItemJPanel, GroupLayout_jstatic_DEFAULT_SIZE(), 31, Short_jstatic_MAX_VALUE())
        jtemp17 => j_layout%jm_createSequentialGroup_0()
        jtemp16 => jtemp17%jm_addGroup_1(jtemp18%jm_addComponent_5(this%f_removeJPanel, jstatic_N68719%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 31, Short_jstatic_MAX_VALUE()))
        jtemp15 => jtemp16%jm_addPreferredGap_1(jstatic_N68785%f_RELATED)
        jtemp14 => jtemp15%jm_addComponent_4(this%f_childActionScriptConditionJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp13 => jtemp14%jm_addPreferredGap_1(jstatic_N68873%f_RELATED)
        jtemp12 => jtemp13%jm_addComponent_4(this%f_newActionScriptConditionJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), 28, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp11 => jtemp12%jm_addPreferredGap_1(jstatic_N68949%f_RELATED)
        jtemp10 => j_layout%jm_createParallelGroup_1(jstatic_N68509%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp10%jm_addGroup_1(jtemp11%jm_addComponent_4(this%f_newActionScriptInputJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), 30, GroupLayout_jstatic_PREFERRED_SIZE())))
        end associate
  end subroutine
end module ActionScriptItemJPanel_m

function ActionScriptItemJPanel_jnew_0_jext() result(this)
  use ActionScriptItemJPanel_m, only: JObject, ActionScriptItemJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ActionScriptItemJPanel_jnew_0()
end function

