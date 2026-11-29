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
module Time_m
  use JR_m
  use Long_m
  use Long_m
  implicit none

  type, extends(JObject) :: Time
    integer(8) :: f_timeLong = 0_8
  contains
    procedure :: jm_getLong_0 => Time_jm_getLong_0
    procedure :: jm_getlong_0 => Time_jm_getlong_0
    procedure :: jm_toString_0 => Time_jm_toString_0
  end type


contains

  function Time_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Time), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Time)
      jresult => object
    end select
  end function

  recursive function Time_jnew_1(j_time) result(this)
    character(len=*), intent(in) :: j_time
    class(Time), pointer :: this
    allocate(this)
    this%jclass = 'Time'
    
        this%f_timeLong = j_time
  end function

  recursive function Time_jnew_1b(j_time) result(this)
    integer(8), value :: j_time
    class(Time), pointer :: this
    allocate(this)
    this%jclass = 'Time'
    
        this%f_timeLong = j_time
  end function

  recursive function Time_jm_getLong_0(this) result(jresult)
    class(Time), target :: this
    integer(8) :: jresult
        jresult = this%f_timeLong
        return
  end function

  recursive function Time_jm_getlong_0(this) result(jresult)
    class(Time), target :: this
    integer(8) :: jresult
        jresult = int(this%f_timeLong, 8)
        return
  end function

  recursive function Time_jm_toString_0(this) result(jresult)
    class(Time), target :: this
    character(len=:), allocatable :: jresult
    integer(8) :: jtemp1
        jtemp1 = this%jm_getLong_0()
        jresult = JR_toString(jtemp1)
        return
  end function
end module Time_m

