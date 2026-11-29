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
! package org.allbinary.logic.control.workflow
module WorkFlowData_m
  use JR_m
  implicit none

  type, extends(JObject) :: WorkFlowData
    character(len=:), allocatable :: f_WORKFLOWS
    character(len=:), allocatable :: f_WORKFLOW
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DATA
  end type

  class(WorkFlowData), pointer, save :: WorkFlowData_jcell_instance => null()
  logical, save :: WorkFlowData_jset_instance = .false.

contains

  function WorkFlowData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowData)
      jresult => object
    end select
  end function

  function WorkFlowData_jstatic_instance() result(jresult)
    class(WorkFlowData), pointer :: jresult
    if (.not. WorkFlowData_jset_instance) then
      WorkFlowData_jset_instance = .true.
      WorkFlowData_jcell_instance => WorkFlowData_jnew_0()
    end if
    jresult => WorkFlowData_jcell_instance
  end function

  subroutine WorkFlowData_jsetstatic_instance(jvalue)
    class(WorkFlowData), target, optional :: jvalue
    WorkFlowData_jset_instance = .true.
    if (present(jvalue)) then
      WorkFlowData_jcell_instance => jvalue
    else
      WorkFlowData_jcell_instance => null()
    end if
  end subroutine

  recursive function WorkFlowData_jnew_0() result(this)
    class(WorkFlowData), pointer :: this
    allocate(this)
    this%jclass = 'WorkFlowData'
    this%f_WORKFLOWS = ''
    this%f_WORKFLOW = ''
    this%f_NAME = ''
    this%f_DATA = ''
    this%f_WORKFLOWS = 'WORKFLOWS'
    this%f_WORKFLOW = 'WORKFLOW'
    this%f_NAME = 'WORKFLOW_NAME'
    this%f_DATA = 'WORKFLOW_DATA'
        continue
  end function

  recursive function WorkFlowData_jm_getInstance_0() result(jresult)
    class(WorkFlowData), pointer :: jresult
        jresult => WorkFlowData_jstatic_instance()
        return
  end function
end module WorkFlowData_m

