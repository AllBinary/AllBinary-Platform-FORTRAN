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
! package org.allbinary.input.automation.module.game
module MagicGameObjectInterface_m
  use JR_m
  use MeteredGameObjectInterface_m
  implicit none

  type, extends(MeteredGameObjectInterface) :: MagicGameObjectInterface
  end type


contains

  function MagicGameObjectInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MagicGameObjectInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MagicGameObjectInterface)
      jresult => object
    end select
  end function

  function MagicGameObjectInterface_jnew_0() result(this)
    class(MagicGameObjectInterface), pointer :: this
    allocate(this)
    this%jclass = 'MagicGameObjectInterface'
  end function
end module MagicGameObjectInterface_m

