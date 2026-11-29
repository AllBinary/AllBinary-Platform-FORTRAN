! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.geological.resources
module ResourceWaypointLayer_m
  use JR_m
  use SelectionHudPaintable_m
  use WaypointLayer_m
  use AnimationInterfaceFactoryInterface_m
  use ProceduralAnimationInterfaceFactoryInterface_m
  use Group_m
  use PathFindingLayerInterface_m
  use Rectangle_m
  use RemoteInfo_m
  use GeologicalResourceInfoHudPaintableSingleton_m
  use GeologicalResourceInfoHudPaintable_m
  implicit none

  type, extends(WaypointLayer) :: ResourceWaypointLayer
  contains
    procedure :: jm_createHudPaintable_0 => ResourceWaypointLayer_jm_createHudPaintable_0
    procedure :: jm_getHudPaintable_0 => ResourceWaypointLayer_jm_getHudPaintable_0
  end type


contains

  function ResourceWaypointLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ResourceWaypointLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ResourceWaypointLayer)
      jresult => object
    end select
  end function

  recursive function ResourceWaypointLayer_jnew_10(j_remoteInfo, j_parentLayer, j_groupInterface, j_rootName, j_name, j_animationInterfaceFactoryInterface, j_proceduralAnimationInterfaceFactoryInterface, j_rectangle, j_x, j_y) result(this)
    class(RemoteInfo), target, optional :: j_remoteInfo
    class(PathFindingLayerInterface), target, optional :: j_parentLayer
    type(JRef) :: j_groupInterface(:)
    character(len=*), intent(in) :: j_rootName
    character(len=*), intent(in) :: j_name
    class(AnimationInterfaceFactoryInterface), target, optional :: j_animationInterfaceFactoryInterface
    class(ProceduralAnimationInterfaceFactoryInterface), target, optional :: j_proceduralAnimationInterfaceFactoryInterface
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(ResourceWaypointLayer), pointer :: this
    allocate(this)
    this%jclass = 'ResourceWaypointLayer'
        continue ! super()
  end function

  recursive function ResourceWaypointLayer_jm_createHudPaintable_0(this) result(jresult)
    class(ResourceWaypointLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    class(GeologicalResourceInfoHudPaintable), pointer :: j_rtsLayerHudPaintable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rtsLayerHudPaintable => GeologicalResourceInfoHudPaintableSingleton_jm_getInstance_0()
        call j_rtsLayerHudPaintable%jm_setBasicColorP_1(this%f_allBinaryGameLayerManagerP%jm_getForegroundBasicColor_0())
        call j_rtsLayerHudPaintable%jm_setRtsLayer_1(this)
        jresult => j_rtsLayerHudPaintable
        return
  end function

  recursive function ResourceWaypointLayer_jm_getHudPaintable_0(this) result(jresult)
    class(ResourceWaypointLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    class(GeologicalResourceInfoHudPaintable), pointer :: j_rtsLayerHudPaintable
        j_rtsLayerHudPaintable => GeologicalResourceInfoHudPaintableSingleton_jm_getInstance_0()
        jresult => j_rtsLayerHudPaintable
        return
  end function
end module ResourceWaypointLayer_m

