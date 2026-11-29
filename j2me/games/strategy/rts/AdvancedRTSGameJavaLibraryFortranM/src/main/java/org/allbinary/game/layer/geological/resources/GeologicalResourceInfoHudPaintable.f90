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
module GeologicalResourceInfoHudPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use RTSLayer_m
  use WaypointInfoHudPaintable_m
  use BasicArrayList_m
  use KeyValueDrawCharArray_m
  use GeologicalGeographicMapCellPosition_m
  use GeologicalResource_m
  use PrimitiveLongUtil_m
  implicit none

  type, extends(WaypointInfoHudPaintable) :: GeologicalResourceInfoHudPaintable
    integer(4) :: f_fontHeight = 0
  contains
    procedure :: jm_updateMeasurement_1 => GeologicalResourceInfoHudPaintable_jm_updateMeasurement_1
    procedure :: jm_updateSelectionInfo_0 => GeologicalResourceInfoHudPaintable_jm_updateSelectionInfo_0
    procedure :: jm_paint_1 => GeologicalResourceInfoHudPaintable_jm_paint_1
  end type

  character(len=:), allocatable, save :: GeologicalResourceInfoHudPaintable_jcell_RESOURCES
  logical, save :: GeologicalResourceInfoHudPaintable_jset_RESOURCES = .false.

contains

  function GeologicalResourceInfoHudPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeologicalResourceInfoHudPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeologicalResourceInfoHudPaintable)
      jresult => object
    end select
  end function

  function GeologicalResourceInfoHudPaintable_jstatic_RESOURCES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GeologicalResourceInfoHudPaintable_jset_RESOURCES) then
      GeologicalResourceInfoHudPaintable_jset_RESOURCES = .true.
      GeologicalResourceInfoHudPaintable_jcell_RESOURCES = 'Resources: '
    end if
    jresult = GeologicalResourceInfoHudPaintable_jcell_RESOURCES
  end function

  subroutine GeologicalResourceInfoHudPaintable_jsetstatic_RESOURCES(jvalue)
    character(len=*), intent(in) :: jvalue
    GeologicalResourceInfoHudPaintable_jset_RESOURCES = .true.
    GeologicalResourceInfoHudPaintable_jcell_RESOURCES = jvalue
  end subroutine

  recursive function GeologicalResourceInfoHudPaintable_jnew_0() result(this)
    class(GeologicalResourceInfoHudPaintable), pointer :: this
    allocate(this)
    this%jclass = 'GeologicalResourceInfoHudPaintable'
    
    this%f_fontHeight = 0
        this%f_keyvalueDrawString => KeyValueDrawCharArray_jnew_2(GeologicalResourceInfoHudPaintable_jstatic_RESOURCES(), this%f_textX)
  end function

  recursive subroutine GeologicalResourceInfoHudPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(GeologicalResourceInfoHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%WaypointInfoHudPaintable%jm_updateMeasurement_1(j_graphics)
        j_font => j_graphics%jm_getFont_0()
        this%f_fontHeight = ((2 * j_font%jm_getHeight_0()))
  end subroutine

  recursive subroutine GeologicalResourceInfoHudPaintable_jm_updateSelectionInfo_0(this)
    class(GeologicalResourceInfoHudPaintable), target :: this
    class(RTSLayer), pointer :: j_rtsLayer
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_total
    class(GeologicalGeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index
    class(GeologicalResource), pointer :: jtemp1
    integer(4) :: jtemp2
    class(PrimitiveLongUtil), pointer :: jtemp3
    class(PrimitiveLongUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%WaypointInfoHudPaintable%jm_updateSelectionInfo_0()
        j_rtsLayer => RTSLayer_jcast(this%f_rtsLayerP)
        j_list => j_rtsLayer%f_geographicMapCellPositionAreaBase%jm_getOccupyingGeographicMapCellPositionList_0()
        j_total = 0
        j_index = j_list%jm_size_0()
        do
            j_index = j_index - 1
        jtemp2 = j_index
            if (.not. ((jtemp2 >= 0))) exit
            j_geographicMapCellPosition => GeologicalGeographicMapCellPosition_jcast(j_list%jm_get_1(j_index))
            jtemp1 => j_geographicMapCellPosition%jm_getGeologicalResource_0()
            j_total = (j_total + jtemp1%jm_getTotal_0())
        end do
        jtemp3 => this%jm_getPrimitiveLongUtil_0()
        jtemp4 => this%jm_getPrimitiveLongUtil_0()
        call this%f_keyvalueDrawString%jm_update_2(jtemp3%jm_getCharArray_1(j_total), jtemp4%jm_getCurrentTotalDigits_0())
  end subroutine

  recursive subroutine GeologicalResourceInfoHudPaintable_jm_paint_1(this, j_graphics)
    class(GeologicalResourceInfoHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%WaypointInfoHudPaintable%jm_paint_1(j_graphics)
        call this%f_keyvalueDrawString%jm_paint_2(j_graphics, ((this%f_y + this%f_fontHeight)))
  end subroutine
end module GeologicalResourceInfoHudPaintable_m

function GeologicalResourceInfoHudPaintable_jnew_0_jext() result(this)
  use GeologicalResourceInfoHudPaintable_m, only: JObject, GeologicalResourceInfoHudPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GeologicalResourceInfoHudPaintable_jnew_0()
end function

