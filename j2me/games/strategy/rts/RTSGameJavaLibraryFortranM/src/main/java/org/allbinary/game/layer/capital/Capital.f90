! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.game.layer.capital
module Capital_m
  use JR_m
  implicit none

  type, extends(JObject) :: Capital
    integer(4) :: f_value = 0
  contains
    procedure :: jm_getTotalMoney_0 => Capital_jm_getTotalMoney_0
    procedure :: jm_removeMoney_1 => Capital_jm_removeMoney_1
    procedure :: jm_addMoney_1 => Capital_jm_addMoney_1
  end type


contains

  function Capital_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Capital), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Capital)
      jresult => object
    end select
  end function

  recursive function Capital_jnew_0() result(this)
    class(Capital), pointer :: this
    allocate(this)
    this%jclass = 'Capital'
    
        continue
  end function

  recursive function Capital_jm_getTotalMoney_0(this) result(jresult)
    class(Capital), target :: this
    integer(4) :: jresult
        jresult = this%f_value
        return
  end function

  recursive subroutine Capital_jm_removeMoney_1(this, j_points)
    class(Capital), target :: this
    integer(4), value :: j_points
        this%f_value = (this%f_value - j_points)
  end subroutine

  recursive subroutine Capital_jm_addMoney_1(this, j_points)
    class(Capital), target :: this
    integer(4), value :: j_points
        this%f_value = (this%f_value + j_points)
  end subroutine
end module Capital_m

