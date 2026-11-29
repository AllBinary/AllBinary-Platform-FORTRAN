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
module MagicCharacterGameObjectInterface_m
  use JR_m
  use HitPointGameObjectInterface_m
  use MagicGameObjectInterface_m
  implicit none

  type, extends(JObject) :: MagicCharacterGameObjectInterface
  contains
    procedure :: jm_getHitPointGameObjectInterface_0 => MagicCharacterGameObjectInterface_jm_getHitPointGameOb_654f4c0f
    procedure :: jm_getMagicGameObjectInterface_0 => MagicCharacterGameObjectInterface_jm_getMagicGameObjec_96714799
  end type


contains

  function MagicCharacterGameObjectInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MagicCharacterGameObjectInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MagicCharacterGameObjectInterface)
      jresult => object
    end select
  end function

  function MagicCharacterGameObjectInterface_jnew_0() result(this)
    class(MagicCharacterGameObjectInterface), pointer :: this
    allocate(this)
    this%jclass = 'MagicCharacterGameObjectInterface'
  end function

  recursive function MagicCharacterGameObjectInterface_jm_getHitPointGameOb_654f4c0f(this) result(jresult)
    class(MagicCharacterGameObjectInterface), target :: this
    class(HitPointGameObjectInterface), pointer :: jresult
    error stop 'AbstractMethodError: MagicCharacterGameObjectInterface.getHitPointGameObjectInterface'
  end function

  recursive function MagicCharacterGameObjectInterface_jm_getMagicGameObjec_96714799(this) result(jresult)
    class(MagicCharacterGameObjectInterface), target :: this
    class(MagicGameObjectInterface), pointer :: jresult
    error stop 'AbstractMethodError: MagicCharacterGameObjectInterface.getMagicGameObjectInterface'
  end function
end module MagicCharacterGameObjectInterface_m

