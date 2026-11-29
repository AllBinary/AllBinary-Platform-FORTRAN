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
! package org.allbinary.game.layer.pickup
module CountedPickedUpLayerInterfaceFactoryInterface_m
  use JR_m
  use LayerInterfaceFactoryInterface_m
  use PickedUpLayerInterfaceFactoryInterface_m
  use AllBinaryLayer_m
  use ABHashtable_m
  implicit none

  type, extends(PickedUpLayerInterfaceFactoryInterface) :: CountedPickedUpLayerInterfaceFactoryInterface
  contains
    procedure :: jm_getId_0 => CountedPickedUpLayerInterfaceFactoryInterface_jm_getId_0
    procedure :: jm_getTotal_0 => CountedPickedUpLayerInterfaceFactoryInterface_jm_getTotal_0
    procedure :: jm_getNextInstance_4 => CountedPickedUpLayerInterfaceFactoryInterface_jm_getNe_efa44e56
  end type

  ! CountedPickedUpLayerInterfaceFactoryInterface used as a LayerInterfaceFactoryInterface
  type, extends(LayerInterfaceFactoryInterface) :: CountedPickedUpLayerInterfaceFactoryInterface_jas_Laye_9d0ea5b9
    class(CountedPickedUpLayerInterfaceFactoryInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_getNextInstance_4 => CountedPickedUpLayerInterfaceFactoryInterface_jas_Laye_0e24ee1d
  end type


contains

  function CountedPickedUpLayerInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CountedPickedUpLayerInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CountedPickedUpLayerInterfaceFactoryInterface)
      jresult => object
    class is (CountedPickedUpLayerInterfaceFactoryInterface_jas_Laye_9d0ea5b9)
      jresult => object%jtarget
    end select
  end function

  function CountedPickedUpLayerInterfaceFactoryInterface_jas_Laye_2c6d97bc(object) result(jresult)
    class(CountedPickedUpLayerInterfaceFactoryInterface), target :: object
    class(CountedPickedUpLayerInterfaceFactoryInterface_jas_Laye_9d0ea5b9), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CountedPickedUpLayerInterfaceFactoryInterface'
    jresult%jtarget => object
  end function

  recursive function CountedPickedUpLayerInterfaceFactoryInterface_jas_Laye_0e24ee1d(this, j_hashtable, j_x, j_y, j_z) result(jresult)
    class(CountedPickedUpLayerInterfaceFactoryInterface_jas_Laye_9d0ea5b9), target :: this
    class(ABHashtable), target, optional :: j_hashtable
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(AllBinaryLayer), pointer :: jresult
    jresult => this%jtarget%jm_getNextInstance_4(j_hashtable, j_x, j_y, j_z)
  end function

  function CountedPickedUpLayerInterfaceFactoryInterface_jnew_0() result(this)
    class(CountedPickedUpLayerInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'CountedPickedUpLayerInterfaceFactoryInterface'
  end function

  recursive function CountedPickedUpLayerInterfaceFactoryInterface_jm_getId_0(this) result(jresult)
    class(CountedPickedUpLayerInterfaceFactoryInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: CountedPickedUpLayerInterfaceFactoryInterface.getId'
  end function

  recursive function CountedPickedUpLayerInterfaceFactoryInterface_jm_getTotal_0(this) result(jresult)
    class(CountedPickedUpLayerInterfaceFactoryInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: CountedPickedUpLayerInterfaceFactoryInterface.getTotal'
  end function

  recursive function CountedPickedUpLayerInterfaceFactoryInterface_jm_getNe_efa44e56(this, j_hashtable, j_x, j_y, j_z) result(jresult)
    class(CountedPickedUpLayerInterfaceFactoryInterface), target :: this
    class(ABHashtable), target, optional :: j_hashtable
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(AllBinaryLayer), pointer :: jresult
    error stop 'AbstractMethodError: CountedPickedUpLayerInterfaceFactoryInterface.getNextInstance'
  end function
end module CountedPickedUpLayerInterfaceFactoryInterface_m

