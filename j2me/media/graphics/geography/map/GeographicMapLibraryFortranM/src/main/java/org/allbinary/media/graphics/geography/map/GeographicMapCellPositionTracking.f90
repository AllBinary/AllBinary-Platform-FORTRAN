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
! package org.allbinary.media.graphics.geography.map
module GeographicMapCellPositionTracking_m
  use JR_m
  use AllBinaryGameCanvasInterface_m
  use AllBinaryLayer_m
  use SimpleGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use BasicGeographicMap_m
  use GeographicMapCompositeInterface_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPositionTracking
    class(GeographicMapCellPosition), pointer :: f_currentGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_previousGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_newGeographicMapCellPosition => null()
    class(GeographicMapCellType), pointer :: f_currentCellType => null()
  contains
    procedure :: jm_getCurrentOverCellType_1 => GeographicMapCellPositionTracking_jm_getCurrentOverCellType_1
    procedure :: jm_updateStart_2 => GeographicMapCellPositionTracking_jm_updateStart_2
    procedure :: jm_updateEnd_0 => GeographicMapCellPositionTracking_jm_updateEnd_0
    procedure :: jm_getPreviousGeographicMapCellPosition_0 => GeographicMapCellPositionTracking_jm_getPreviousGeogra_89619b58
    procedure :: jm_getCurrentGeographicMapCellPosition_0 => GeographicMapCellPositionTracking_jm_getCurrentGeograp_687960fa
  end type


contains

  function GeographicMapCellPositionTracking_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionTracking), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionTracking)
      jresult => object
    end select
  end function

  recursive function GeographicMapCellPositionTracking_jnew_0() result(this)
    class(GeographicMapCellPositionTracking), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionTracking'
    this%f_currentGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_previousGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_newGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_currentCellType => GeographicMapCellType_jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
        continue
  end function

  recursive function GeographicMapCellPositionTracking_jm_getCurrentOverCellType_1(this, j_geographicMap) result(jresult)
    class(GeographicMapCellPositionTracking), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMap
    class(GeographicMapCellType), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
        j_geographicMapCellPosition => this%f_currentGeographicMapCellPosition
        if ((.not. JR_same(j_geographicMapCellPosition, this%f_previousGeographicMapCellPosition))) then
            this%f_currentCellType => j_geographicMap%jm_getCellTypeAt_1(j_geographicMapCellPosition)
        end if
        jresult => this%f_currentCellType
        return
  end function

  recursive function GeographicMapCellPositionTracking_jm_updateStart_2(this, j_gameCanvasInterface, j_layer) result(jresult)
    class(GeographicMapCellPositionTracking), target :: this
    class(AllBinaryGameCanvasInterface), target, optional :: j_gameCanvasInterface
    class(AllBinaryLayer), target, optional :: j_layer
    logical :: jresult
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
        if ((.not. JR_same(j_gameCanvasInterface, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_gameCanvasInterface%jm_getLayerManager_0())
            associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
            j_geographicMapInterface => jstaticref1((0) + 1)
            end associate
            this%f_newGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXY_2((j_layer%jm_getXP_0() + j_layer%jm_getHalfWidth_0()), (j_layer%jm_getYP_0() + j_layer%jm_getHalfHeight_0()))
            if ((.not. JR_same(this%f_newGeographicMapCellPosition, this%f_currentGeographicMapCellPosition))) then
                this%f_currentGeographicMapCellPosition => this%f_newGeographicMapCellPosition
                jresult = .true.
                return
            end if
        end if
        jresult = .false.
        return
  end function

  recursive function GeographicMapCellPositionTracking_jm_updateEnd_0(this) result(jresult)
    class(GeographicMapCellPositionTracking), target :: this
    logical :: jresult
        if ((.not. JR_same(this%f_currentGeographicMapCellPosition, this%f_previousGeographicMapCellPosition))) then
            this%f_previousGeographicMapCellPosition => this%f_currentGeographicMapCellPosition
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function GeographicMapCellPositionTracking_jm_getPreviousGeogra_89619b58(this) result(jresult)
    class(GeographicMapCellPositionTracking), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_previousGeographicMapCellPosition
        return
  end function

  recursive function GeographicMapCellPositionTracking_jm_getCurrentGeograp_687960fa(this) result(jresult)
    class(GeographicMapCellPositionTracking), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_currentGeographicMapCellPosition
        return
  end function
end module GeographicMapCellPositionTracking_m

