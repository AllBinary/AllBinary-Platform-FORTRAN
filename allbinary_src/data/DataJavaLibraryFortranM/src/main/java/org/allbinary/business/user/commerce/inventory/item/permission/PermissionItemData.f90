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
! package org.allbinary.business.user.commerce.inventory.item.permission
module PermissionItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: PermissionItemData
  end type

  character(len=:), allocatable, save :: PermissionItemData_jcell_WHO
  logical, save :: PermissionItemData_jset_WHO = .false.
  character(len=:), allocatable, save :: PermissionItemData_jcell_WHAT
  logical, save :: PermissionItemData_jset_WHAT = .false.
  character(len=:), allocatable, save :: PermissionItemData_jcell_TYPE
  logical, save :: PermissionItemData_jset_TYPE = .false.
  character(len=:), allocatable, save :: PermissionItemData_jcell_START_TIME
  logical, save :: PermissionItemData_jset_START_TIME = .false.
  character(len=:), allocatable, save :: PermissionItemData_jcell_END_TIME
  logical, save :: PermissionItemData_jset_END_TIME = .false.
  character(len=:), allocatable, save :: PermissionItemData_jcell_REMOTE_ADDR
  logical, save :: PermissionItemData_jset_REMOTE_ADDR = .false.

contains

  function PermissionItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemData)
      jresult => object
    end select
  end function

  function PermissionItemData_jstatic_WHO() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemData_jset_WHO) then
      PermissionItemData_jset_WHO = .true.
      PermissionItemData_jcell_WHO = 'PERMISSIONSITEM_WHO'
    end if
    jresult = PermissionItemData_jcell_WHO
  end function

  subroutine PermissionItemData_jsetstatic_WHO(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemData_jset_WHO = .true.
    PermissionItemData_jcell_WHO = jvalue
  end subroutine

  function PermissionItemData_jstatic_WHAT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemData_jset_WHAT) then
      PermissionItemData_jset_WHAT = .true.
      PermissionItemData_jcell_WHAT = 'PERMISSIONSITEM_WHAT'
    end if
    jresult = PermissionItemData_jcell_WHAT
  end function

  subroutine PermissionItemData_jsetstatic_WHAT(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemData_jset_WHAT = .true.
    PermissionItemData_jcell_WHAT = jvalue
  end subroutine

  function PermissionItemData_jstatic_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemData_jset_TYPE) then
      PermissionItemData_jset_TYPE = .true.
      PermissionItemData_jcell_TYPE = 'PERMISSIONSITEM_TYPE'
    end if
    jresult = PermissionItemData_jcell_TYPE
  end function

  subroutine PermissionItemData_jsetstatic_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemData_jset_TYPE = .true.
    PermissionItemData_jcell_TYPE = jvalue
  end subroutine

  function PermissionItemData_jstatic_START_TIME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemData_jset_START_TIME) then
      PermissionItemData_jset_START_TIME = .true.
      PermissionItemData_jcell_START_TIME = 'PERMISSIONSITEM_START_TIME'
    end if
    jresult = PermissionItemData_jcell_START_TIME
  end function

  subroutine PermissionItemData_jsetstatic_START_TIME(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemData_jset_START_TIME = .true.
    PermissionItemData_jcell_START_TIME = jvalue
  end subroutine

  function PermissionItemData_jstatic_END_TIME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemData_jset_END_TIME) then
      PermissionItemData_jset_END_TIME = .true.
      PermissionItemData_jcell_END_TIME = 'PERMISSIONSITEM_END_TIME'
    end if
    jresult = PermissionItemData_jcell_END_TIME
  end function

  subroutine PermissionItemData_jsetstatic_END_TIME(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemData_jset_END_TIME = .true.
    PermissionItemData_jcell_END_TIME = jvalue
  end subroutine

  function PermissionItemData_jstatic_REMOTE_ADDR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemData_jset_REMOTE_ADDR) then
      PermissionItemData_jset_REMOTE_ADDR = .true.
      PermissionItemData_jcell_REMOTE_ADDR = 'PERMISSIONSITEM_REMOTE_ADDR'
    end if
    jresult = PermissionItemData_jcell_REMOTE_ADDR
  end function

  subroutine PermissionItemData_jsetstatic_REMOTE_ADDR(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemData_jset_REMOTE_ADDR = .true.
    PermissionItemData_jcell_REMOTE_ADDR = jvalue
  end subroutine

  function PermissionItemData_jnew_0() result(this)
    class(PermissionItemData), pointer :: this
    allocate(this)
    this%jclass = 'PermissionItemData'
  end function
end module PermissionItemData_m

