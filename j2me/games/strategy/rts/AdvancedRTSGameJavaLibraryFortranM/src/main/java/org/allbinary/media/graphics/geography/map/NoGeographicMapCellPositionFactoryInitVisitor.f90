! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.media.graphics.geography.map
module NoGeographicMapCellPositionFactoryInitVisitor_m
  use JR_m
  use AllBinaryTiledLayer_m
  use GeographicMapCellPositionFactoryInitVisitorInterface_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(GeographicMapCellPositionFactoryInitVisitorInterface) :: NoGeographicMapCellPositionFactoryInitVisitor
  contains
    procedure :: jm_visit_2 => NoGeographicMapCellPositionFactoryInitVisitor_jm_visit_2
  end type


contains

  function NoGeographicMapCellPositionFactoryInitVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoGeographicMapCellPositionFactoryInitVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoGeographicMapCellPositionFactoryInitVisitor)
      jresult => object
    end select
  end function

  function NoGeographicMapCellPositionFactoryInitVisitor_jnew_0() result(this)
    class(NoGeographicMapCellPositionFactoryInitVisitor), pointer :: this
    allocate(this)
    this%jclass = 'NoGeographicMapCellPositionFactoryInitVisitor'
  end function

  recursive subroutine NoGeographicMapCellPositionFactoryInitVisitor_jm_visit_2(this, j_tiledLayer, j_cellPosition)
    class(NoGeographicMapCellPositionFactoryInitVisitor), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    continue
  end subroutine
end module NoGeographicMapCellPositionFactoryInitVisitor_m

