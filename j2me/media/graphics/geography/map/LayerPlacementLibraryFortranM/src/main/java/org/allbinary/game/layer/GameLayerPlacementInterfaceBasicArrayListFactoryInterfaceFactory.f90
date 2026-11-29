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
! package org.allbinary.game.layer
module GameLayerPlacementInterfaceBasicArrayListFactoryInterf_10b627cd
  use JR_m
  use LayerPlacementInterfaceBasicArrayListFactoryInterface_m
  implicit none

  type, extends(JObject) :: GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f
  contains
    procedure :: jm_getInstance_1 => GameLayerPlacementInterfaceBasicArrayListFactoryInterf_1a2ea1a1
    procedure :: jm_size_0 => GameLayerPlacementInterfaceBasicArrayListFactoryInterf_0c2cc54e
  end type


contains

  function GameLayerPlacementInterfaceBasicArrayListFactoryInterf_f697ae09(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f)
      jresult => object
    end select
  end function

  function GameLayerPlacementInterfaceBasicArrayListFactoryInterf_dcfaf3c7() result(this)
    class(GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f), pointer :: this
    allocate(this)
    this%jclass = 'GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f'
  end function

  recursive function GameLayerPlacementInterfaceBasicArrayListFactoryInterf_1a2ea1a1(this, j_level) result(jresult)
    class(GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f), target :: this
    integer(4), value :: j_level
    class(LayerPlacementInterfaceBasicArrayListFactoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f.getInstance'
  end function

  recursive function GameLayerPlacementInterfaceBasicArrayListFactoryInterf_0c2cc54e(this) result(jresult)
    class(GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: GameLayerPlacementInterfaceBasicArrayListFactoryInterf_68f9879f.size'
  end function
end module GameLayerPlacementInterfaceBasicArrayListFactoryInterf_10b627cd

