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
! package org.allbinary.business.time
module TimeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TimeData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_START
    character(len=:), allocatable :: f_END
  end type

  class(TimeData), pointer, save :: TimeData_jcell_instance => null()
  logical, save :: TimeData_jset_instance = .false.

contains

  function TimeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeData)
      jresult => object
    end select
  end function

  function TimeData_jstatic_instance() result(jresult)
    class(TimeData), pointer :: jresult
    if (.not. TimeData_jset_instance) then
      TimeData_jset_instance = .true.
      TimeData_jcell_instance => TimeData_jnew_0()
    end if
    jresult => TimeData_jcell_instance
  end function

  subroutine TimeData_jsetstatic_instance(jvalue)
    class(TimeData), target, optional :: jvalue
    TimeData_jset_instance = .true.
    if (present(jvalue)) then
      TimeData_jcell_instance => jvalue
    else
      TimeData_jcell_instance => null()
    end if
  end subroutine

  recursive function TimeData_jnew_0() result(this)
    class(TimeData), pointer :: this
    allocate(this)
    this%jclass = 'TimeData'
    this%f_NAME = ''
    this%f_START = ''
    this%f_END = ''
    this%f_NAME = 'TIME_NAME'
    this%f_START = 'TIME_START'
    this%f_END = 'TIME_END'
        continue
  end function

  recursive function TimeData_jm_getInstance_0() result(jresult)
    class(TimeData), pointer :: jresult
        jresult => TimeData_jstatic_instance()
        return
  end function
end module TimeData_m

