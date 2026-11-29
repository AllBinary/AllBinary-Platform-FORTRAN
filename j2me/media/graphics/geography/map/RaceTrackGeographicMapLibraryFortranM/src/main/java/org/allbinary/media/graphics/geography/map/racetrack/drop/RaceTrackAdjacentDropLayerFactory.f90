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
! package org.allbinary.media.graphics.geography.map.racetrack.drop
module RaceTrackAdjacentDropLayerFactory_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListUtil_m
  use LayerInterfaceFactoryInterface_m
  implicit none

  type, extends(JObject) :: RaceTrackAdjacentDropLayerFactory
    class(BasicArrayList), pointer :: f_list => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
  contains
    procedure :: jm_clear_0 => RaceTrackAdjacentDropLayerFactory_jm_clear_0
    procedure :: jm_getSize_0 => RaceTrackAdjacentDropLayerFactory_jm_getSize_0
    procedure :: jm_getRandomInstance_0 => RaceTrackAdjacentDropLayerFactory_jm_getRandomInstance_0
    procedure :: jm_add_1 => RaceTrackAdjacentDropLayerFactory_jm_add_1
  end type

  class(RaceTrackAdjacentDropLayerFactory), pointer, save :: RaceTrackAdjacentDropLayerFactory_jcell_DROP_LAYER_FACTORY => null()
  logical, save :: RaceTrackAdjacentDropLayerFactory_jset_DROP_LAYER_FACTORY = .false.

contains

  function RaceTrackAdjacentDropLayerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackAdjacentDropLayerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackAdjacentDropLayerFactory)
      jresult => object
    end select
  end function

  function RaceTrackAdjacentDropLayerFactory_jstatic_DROP_LAYER_FACTORY() result(jresult)
    class(RaceTrackAdjacentDropLayerFactory), pointer :: jresult
    if (.not. RaceTrackAdjacentDropLayerFactory_jset_DROP_LAYER_FACTORY) then
      RaceTrackAdjacentDropLayerFactory_jset_DROP_LAYER_FACTORY = .true.
      RaceTrackAdjacentDropLayerFactory_jcell_DROP_LAYER_FACTORY => RaceTrackAdjacentDropLayerFactory_jnew_0()
    end if
    jresult => RaceTrackAdjacentDropLayerFactory_jcell_DROP_LAYER_FACTORY
  end function

  subroutine RaceTrackAdjacentDropLayerFactory_jsetstatic_DROP_LAYER_FACTORY(jvalue)
    class(RaceTrackAdjacentDropLayerFactory), target, optional :: jvalue
    RaceTrackAdjacentDropLayerFactory_jset_DROP_LAYER_FACTORY = .true.
    if (present(jvalue)) then
      RaceTrackAdjacentDropLayerFactory_jcell_DROP_LAYER_FACTORY => jvalue
    else
      RaceTrackAdjacentDropLayerFactory_jcell_DROP_LAYER_FACTORY => null()
    end if
  end subroutine

  recursive function RaceTrackAdjacentDropLayerFactory_jnew_0() result(this)
    class(RaceTrackAdjacentDropLayerFactory), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackAdjacentDropLayerFactory'
    this%f_list => BasicArrayListD_jnew_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine RaceTrackAdjacentDropLayerFactory_jm_clear_0(this)
    class(RaceTrackAdjacentDropLayerFactory), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_list%jm_clear_0()
  end subroutine

  recursive function RaceTrackAdjacentDropLayerFactory_jm_getInstance_0() result(jresult)
    class(RaceTrackAdjacentDropLayerFactory), pointer :: jresult
        jresult => RaceTrackAdjacentDropLayerFactory_jstatic_DROP_LAYER_FACTORY()
        return
  end function

  recursive function RaceTrackAdjacentDropLayerFactory_jm_getSize_0(this) result(jresult)
    class(RaceTrackAdjacentDropLayerFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_list%jm_size_0()
        return
  end function

  recursive function RaceTrackAdjacentDropLayerFactory_jm_getRandomInstance_0(this) result(jresult)
    class(RaceTrackAdjacentDropLayerFactory), target :: this
    class(LayerInterfaceFactoryInterface), pointer :: jresult
        jresult => LayerInterfaceFactoryInterface_jcast(this%f_basicArrayListUtil%jm_getRandom_1(this%f_list))
        return
  end function

  recursive subroutine RaceTrackAdjacentDropLayerFactory_jm_add_1(this, j_layerInterfaceFactoryInterface)
    class(RaceTrackAdjacentDropLayerFactory), target :: this
    class(LayerInterfaceFactoryInterface), target, optional :: j_layerInterfaceFactoryInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_list%jm_add_1(j_layerInterfaceFactoryInterface)
  end subroutine
end module RaceTrackAdjacentDropLayerFactory_m

