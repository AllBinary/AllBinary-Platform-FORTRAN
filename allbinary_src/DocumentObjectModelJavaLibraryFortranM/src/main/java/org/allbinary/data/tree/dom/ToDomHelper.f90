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
! package org.allbinary.data.tree.dom
module ToDomHelper_m
  use JR_m
  use StringUtil_m
  implicit none

  type, extends(JObject) :: ToDomHelper
  end type


contains

  function ToDomHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ToDomHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ToDomHelper)
      jresult => object
    end select
  end function

  recursive function ToDomHelper_jnew_0() result(this)
    class(ToDomHelper), pointer :: this
    allocate(this)
    this%jclass = 'ToDomHelper'
        continue
  end function

  recursive function ToDomHelper_jm_convertNull_1(j_value_jin) result(jresult)
    character(len=*), intent(in) :: j_value_jin
    character(len=:), allocatable :: j_value
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp1
        j_value = j_value_jin
        if (.false.) then
            jtemp1 => StringUtil_jm_getInstance_0()
            j_value = jtemp1%f_NULL_STRING
        end if
        jresult = j_value
        return
  end function
end module ToDomHelper_m

