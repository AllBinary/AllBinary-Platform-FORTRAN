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
! package org.allbinary.business.time.modified
module TimeLastModified_m
  use JR_m
  use Time_m
  use Long_m
  implicit none

  type, extends(Time) :: TimeLastModified
  end type


contains

  function TimeLastModified_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeLastModified), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeLastModified)
      jresult => object
    end select
  end function

  recursive function TimeLastModified_jnew_1(j_time) result(this)
    character(len=*), intent(in) :: j_time
    class(TimeLastModified), pointer :: this
    allocate(this)
    this%jclass = 'TimeLastModified'
        continue ! super()
  end function

  recursive function TimeLastModified_jnew_1b(j_time) result(this)
    integer(8), value :: j_time
    class(TimeLastModified), pointer :: this
    allocate(this)
    this%jclass = 'TimeLastModified'
        continue ! super()
  end function
end module TimeLastModified_m

function TimeLastModified_jnew_1_jext(p1) result(this)
  use TimeLastModified_m, only: JObject, TimeLastModified_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => TimeLastModified_jnew_1(p1)
end function

