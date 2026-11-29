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
! package org.allbinary.logic.communication.http
module AbFileItemFactory_m
  use JR_m
  use DefaultFileItemFactory_m
  implicit none

  type, extends(DefaultFileItemFactory) :: AbFileItemFactory
  end type


contains

  function AbFileItemFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbFileItemFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbFileItemFactory)
      jresult => object
    end select
  end function

  recursive function AbFileItemFactory_jnew_0() result(this)
    class(AbFileItemFactory), pointer :: this
    allocate(this)
    this%jclass = 'AbFileItemFactory'
        continue ! super()
  end function
end module AbFileItemFactory_m

function AbFileItemFactory_jnew_0_jext() result(this)
  use AbFileItemFactory_m, only: JObject, AbFileItemFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AbFileItemFactory_jnew_0()
end function

