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
! package org.allbinary.business.init
module InitException_m
  use JR_m
  implicit none

  type, extends(JObject) :: InitException
  end type


contains

  function InitException_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitException), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitException)
      jresult => object
    end select
  end function

  recursive function InitException_jnew_0() result(this)
    class(InitException), pointer :: this
    allocate(this)
    this%jclass = 'InitException'
        continue
  end function

  recursive function InitException_jnew_1(j_msg) result(this)
    character(len=*), intent(in) :: j_msg
    class(InitException), pointer :: this
    allocate(this)
    this%jclass = 'InitException'
        continue ! super()
  end function
end module InitException_m

function InitException_jnew_0_jext() result(this)
  use InitException_m, only: JObject, InitException_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InitException_jnew_0()
end function

function InitException_jnew_1_jext(p1) result(this)
  use InitException_m, only: JObject, InitException_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => InitException_jnew_1(p1)
end function

