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
! package org.allbinary.game.view
module StaticTileLayerViewPositionFactory_m
  use JR_m
  use ViewPositionBase_m
  use ViewPositionFactoryInterface_m
  use StaticTileLayerIntoPositionViewPosition_m
  implicit none

  type, extends(ViewPositionFactoryInterface) :: StaticTileLayerViewPositionFactory
  contains
    procedure :: jm_getInstance_0 => StaticTileLayerViewPositionFactory_jm_getInstance_0
  end type


contains

  function StaticTileLayerViewPositionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticTileLayerViewPositionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticTileLayerViewPositionFactory)
      jresult => object
    end select
  end function

  function StaticTileLayerViewPositionFactory_jnew_0() result(this)
    class(StaticTileLayerViewPositionFactory), pointer :: this
    allocate(this)
    this%jclass = 'StaticTileLayerViewPositionFactory'
  end function

  recursive function StaticTileLayerViewPositionFactory_jm_getInstance_0(this) result(jresult)
    class(StaticTileLayerViewPositionFactory), target :: this
    class(ViewPositionBase), pointer :: jresult
        jresult => StaticTileLayerIntoPositionViewPosition_jnew_0()
        return
  end function
end module StaticTileLayerViewPositionFactory_m

