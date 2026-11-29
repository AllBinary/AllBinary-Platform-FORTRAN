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
! package org.allbinary.business.forward
module ForwardData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ForwardData
    character(len=:), allocatable :: f_PAGE
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_VALUE
  end type

  class(ForwardData), pointer, save :: ForwardData_jcell_instance => null()
  logical, save :: ForwardData_jset_instance = .false.

contains

  function ForwardData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ForwardData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ForwardData)
      jresult => object
    end select
  end function

  function ForwardData_jstatic_instance() result(jresult)
    class(ForwardData), pointer :: jresult
    if (.not. ForwardData_jset_instance) then
      ForwardData_jset_instance = .true.
      ForwardData_jcell_instance => ForwardData_jnew_0()
    end if
    jresult => ForwardData_jcell_instance
  end function

  subroutine ForwardData_jsetstatic_instance(jvalue)
    class(ForwardData), target, optional :: jvalue
    ForwardData_jset_instance = .true.
    if (present(jvalue)) then
      ForwardData_jcell_instance => jvalue
    else
      ForwardData_jcell_instance => null()
    end if
  end subroutine

  recursive function ForwardData_jnew_0() result(this)
    class(ForwardData), pointer :: this
    allocate(this)
    this%jclass = 'ForwardData'
    this%f_PAGE = ''
    this%f_NAME = ''
    this%f_VALUE = ''
    this%f_PAGE = 'FORWARD_PAGE'
    this%f_NAME = 'FORWARD_NAME'
    this%f_VALUE = 'FORWARD_VALUE'
        continue
  end function

  recursive function ForwardData_jm_getInstance_0() result(jresult)
    class(ForwardData), pointer :: jresult
        jresult => ForwardData_jstatic_instance()
        return
  end function
end module ForwardData_m

