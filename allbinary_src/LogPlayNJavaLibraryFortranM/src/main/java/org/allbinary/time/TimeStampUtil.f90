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
! package org.allbinary.time
module TimeStampUtil_m
  use JR_m
  use DateTimeFormat_m
  use Date_m
  implicit none

  type, extends(JObject) :: TimeStampUtil
  contains
    procedure :: jm_getAsString_0 => TimeStampUtil_jm_getAsString_0
  end type

  class(TimeStampUtil), pointer, save :: TimeStampUtil_jcell_instance => null()
  logical, save :: TimeStampUtil_jset_instance = .false.

contains

  function TimeStampUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeStampUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeStampUtil)
      jresult => object
    end select
  end function

  function TimeStampUtil_jstatic_instance() result(jresult)
    class(TimeStampUtil), pointer :: jresult
    if (.not. TimeStampUtil_jset_instance) then
      TimeStampUtil_jset_instance = .true.
      TimeStampUtil_jcell_instance => TimeStampUtil_jnew_0()
    end if
    jresult => TimeStampUtil_jcell_instance
  end function

  subroutine TimeStampUtil_jsetstatic_instance(jvalue)
    class(TimeStampUtil), target, optional :: jvalue
    TimeStampUtil_jset_instance = .true.
    if (present(jvalue)) then
      TimeStampUtil_jcell_instance => jvalue
    else
      TimeStampUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function TimeStampUtil_jnew_0() result(this)
    class(TimeStampUtil), pointer :: this
    allocate(this)
    this%jclass = 'TimeStampUtil'
        continue
  end function

  recursive function TimeStampUtil_jm_getInstance_0() result(jresult)
    class(TimeStampUtil), pointer :: jresult
        jresult => TimeStampUtil_jstatic_instance()
        return
  end function

  recursive function TimeStampUtil_jm_getAsString_0(this) result(jresult)
    class(TimeStampUtil), target :: this
    character(len=:), allocatable :: jresult
    class(DateTimeFormat), pointer :: j_simpleDataFormat
    class(Date), pointer :: j_date
        j_simpleDataFormat => DateTimeFormat_jm_getFormat_1('yyyy-MM-dd HH:mm:ss.SSS')
        j_date => Date_jnew_0()
        jresult = j_simpleDataFormat%jm_format_1(j_date)
        return
  end function
end module TimeStampUtil_m

