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
module RaceTrackPickupLayerFactory_m
  use JR_m
  use AllBinaryLayer_m
  use AllBinaryLayerFactoryInterface_m
  use RaceTrackPickupLayer_m
  implicit none

  type, extends(AllBinaryLayerFactoryInterface) :: RaceTrackPickupLayerFactory
  contains
    procedure :: jm_getInstance_0 => RaceTrackPickupLayerFactory_jm_getInstance_0
  end type


contains

  function RaceTrackPickupLayerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackPickupLayerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackPickupLayerFactory)
      jresult => object
    end select
  end function

  function RaceTrackPickupLayerFactory_jnew_0() result(this)
    class(RaceTrackPickupLayerFactory), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackPickupLayerFactory'
  end function

  recursive function RaceTrackPickupLayerFactory_jm_getInstance_0(this) result(jresult)
    class(RaceTrackPickupLayerFactory), target :: this
    class(AllBinaryLayer), pointer :: jresult
        jresult => RaceTrackPickupLayer_jnew_0()
        return
  end function
end module RaceTrackPickupLayerFactory_m

