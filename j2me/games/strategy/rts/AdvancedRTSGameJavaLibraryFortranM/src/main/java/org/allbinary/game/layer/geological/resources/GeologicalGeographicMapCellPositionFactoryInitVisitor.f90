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
module GeologicalGeographicMapCellPositionFactoryInitVisitor_m
  use JR_m
  use AllBinaryTiledLayer_m
  use GeographicMapCellPosition_m
  use GeographicMapCellPositionFactoryInitVisitorInterface_m
  use GeologicalGeographicMapCellPosition_m
  use GeologicalResource_m
  implicit none

  type, extends(GeographicMapCellPositionFactoryInitVisitorInterface) :: GeologicalGeographicMapCellPositionFactoryInitVisitor
  contains
    procedure :: jm_visit_2 => GeologicalGeographicMapCellPositionFactoryInitVisitor__99691d95
  end type


contains

  function GeologicalGeographicMapCellPositionFactoryInitVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeologicalGeographicMapCellPositionFactoryInitVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeologicalGeographicMapCellPositionFactoryInitVisitor)
      jresult => object
    end select
  end function

  function GeologicalGeographicMapCellPositionFactoryInitVisitor_jnew_0() result(this)
    class(GeologicalGeographicMapCellPositionFactoryInitVisitor), pointer :: this
    allocate(this)
    this%jclass = 'GeologicalGeographicMapCellPositionFactoryInitVisitor'
  end function

  recursive subroutine GeologicalGeographicMapCellPositionFactoryInitVisitor__99691d95(this, j_tiledLayer, j_cellPosition)
    class(GeologicalGeographicMapCellPositionFactoryInitVisitor), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    class(GeologicalGeographicMapCellPosition), pointer :: j_geologicalGeographicMapCellPosition
    class(GeologicalResource), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geologicalGeographicMapCellPosition => GeologicalGeographicMapCellPosition_jcast(j_cellPosition)
        jtemp1 => j_geologicalGeographicMapCellPosition%jm_getGeologicalResource_0()
        call jtemp1%jm_init_0()
  end subroutine
end module GeologicalGeographicMapCellPositionFactoryInitVisitor_m

