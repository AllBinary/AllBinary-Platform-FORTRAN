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
module GeographicMapCellHistory_m
  use JR_m
  use Font_m
  use Graphics_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CommonStrings_m
  use LogUtil_m
  use BooleanFactory_m
  use Animation_m
  use AnimationBehavior_m
  use TextAnimation_m
  use AllBinaryTiledLayer_m
  use GPoint_m
  use BasicColorFactory_m
  use MyFontProcessor_m
  use UpdateMyFontInterface_m
  use UpdateMyFontProcessor_m
  use BasicDecimal_m
  use Boolean_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  implicit none

  type, extends(UpdateMyFontInterface) :: GeographicMapCellHistory
    class(LogUtil), pointer :: f_logUtil => null()
    class(BooleanFactory), pointer :: f_booleanFactory => null()
    class(BasicArrayList), pointer :: f_list => null()
    class(BasicArrayList), pointer :: f_visitedList => null()
    character(len=:), allocatable :: f_MISSED_INFO
    class(Animation), pointer :: f_animation => null()
    class(MyFontProcessor), pointer :: f_myFontProcessor => null()
    integer(4) :: f_totalVisited = 0
    integer(4) :: f_halfWidth = 0
    integer(4) :: f_fontHeight = 0
    integer(4) :: f_RED = 0
  contains
    procedure :: jm_updateMeasurement_1 => GeographicMapCellHistory_jm_updateMeasurement_1
    procedure :: jm_getTotalVisited_0 => GeographicMapCellHistory_jm_getTotalVisited_0
    procedure :: jm_getTotalNotVisited_0 => GeographicMapCellHistory_jm_getTotalNotVisited_0
    procedure :: jm_getSize_0 => GeographicMapCellHistory_jm_getSize_0
    procedure :: jm_trackAll_1 => GeographicMapCellHistory_jm_trackAll_1
    procedure :: jm_track_1 => GeographicMapCellHistory_jm_track_1
    procedure :: jm_getTracked_0 => GeographicMapCellHistory_jm_getTracked_0
    procedure :: jm_getVisited_0 => GeographicMapCellHistory_jm_getVisited_0
    procedure :: jm_getAfterIfNotLast_1 => GeographicMapCellHistory_jm_getAfterIfNotLast_1
    procedure :: jm_getFirstUnvisited_0 => GeographicMapCellHistory_jm_getFirstUnvisited_0
    procedure :: jm_getFirstUnvisitedIndex_0 => GeographicMapCellHistory_jm_getFirstUnvisitedIndex_0
    procedure :: jm_getInPathButNotTracked_1 => GeographicMapCellHistory_jm_getInPathButNotTracked_1
    procedure :: jm_isVisited_1 => GeographicMapCellHistory_jm_isVisited_1
    procedure :: jm_visit_1 => GeographicMapCellHistory_jm_visit_1
    procedure :: jm_isAllVisited_0 => GeographicMapCellHistory_jm_isAllVisited_0
    procedure :: jm_isAllVisited2_0 => GeographicMapCellHistory_jm_isAllVisited2_0
    procedure :: jm_isPortionVisited_1 => GeographicMapCellHistory_jm_isPortionVisited_1
    procedure :: jm_reset_0 => GeographicMapCellHistory_jm_reset_0
    procedure :: jm_paintNotVisitedRelativeToPoint_3 => GeographicMapCellHistory_jm_paintNotVisitedRelativeToPoint_3
    procedure :: jm_paintNotVisited_2 => GeographicMapCellHistory_jm_paintNotVisited_2
    procedure :: jm_init_0 => GeographicMapCellHistory_jm_init_0
  end type

  type(JRef), allocatable, save :: GeographicMapCellHistory_jcell_NULL_GEOGRPAHIC_MAP_HIS_02a407b4(:)
  logical, save :: GeographicMapCellHistory_jset_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = .false.

contains

  function GeographicMapCellHistory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellHistory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellHistory)
      jresult => object
    end select
  end function

  function GeographicMapCellHistory_jstatic_NULL_GEOGRPAHIC_MAP_H_61832bc0() result(jresult)
    type(JRef), allocatable :: jresult(:)
    if (.not. GeographicMapCellHistory_jset_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY) then
      GeographicMapCellHistory_jset_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = .true.
      GeographicMapCellHistory_jcell_NULL_GEOGRPAHIC_MAP_HIS_02a407b4 = JR_newRefArray(0)
    end if
    jresult = GeographicMapCellHistory_jcell_NULL_GEOGRPAHIC_MAP_HIS_02a407b4
  end function

  subroutine GeographicMapCellHistory_jsetstatic_NULL_GEOGRPAHIC_MA_105b3932(jvalue)
    type(JRef) :: jvalue(:)
    GeographicMapCellHistory_jset_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = .true.
    GeographicMapCellHistory_jcell_NULL_GEOGRPAHIC_MAP_HIS_02a407b4 = jvalue
  end subroutine

  recursive function GeographicMapCellHistory_jnew_0() result(this)
    class(GeographicMapCellHistory), pointer :: this
    class(BasicColorFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GeographicMapCellHistory'
    this%f_MISSED_INFO = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_booleanFactory => BooleanFactory_jm_getInstance_0()
    
    
    this%f_MISSED_INFO = 'Missed'
    this%f_animation => TextAnimation_jnew_2(this%f_MISSED_INFO, AnimationBehavior_jm_getInstance_0())
    this%f_myFontProcessor => UpdateMyFontProcessor_jnew_1(this)
    
    this%f_halfWidth = 0
    this%f_fontHeight = 0
    jtemp2 => BasicColorFactory_jm_getInstance_0()
    this%f_RED = jtemp2%f_RED%jm_intValue_0()
        this%f_list => BasicArrayListD_jnew_0()
        this%f_visitedList => BasicArrayListD_jnew_0()
        call this%jm_init_0()
  end function

  recursive subroutine GeographicMapCellHistory_jm_updateMeasurement_1(this, j_graphics)
    class(GeographicMapCellHistory), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
        j_font => j_graphics%jm_getFont_0()
        this%f_fontHeight = j_font%jm_getHeight_0()
        this%f_myFontProcessor => MyFontProcessor_jm_getInstance_0()
  end subroutine

  recursive function GeographicMapCellHistory_jm_getTotalVisited_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    integer(4) :: jresult
        jresult = this%f_totalVisited
        return
  end function

  recursive function GeographicMapCellHistory_jm_getTotalNotVisited_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    integer(4) :: jresult
        jresult = (this%jm_getSize_0() - this%f_totalVisited)
        return
  end function

  recursive function GeographicMapCellHistory_jm_getSize_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    integer(4) :: jresult
        jresult = this%f_list%jm_size_0()
        return
  end function

  recursive subroutine GeographicMapCellHistory_jm_trackAll_1(this, j_list)
    class(GeographicMapCellHistory), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_list%jm_size_0()
        call this%f_list%jm_ensureCapacity_1(j_size)
        call this%f_visitedList%jm_ensureCapacity_1(j_size)
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_list%jm_get_1(j_index))
            call this%jm_track_1(j_geographicMapCellPosition)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine GeographicMapCellHistory_jm_track_1(this, j_geographicMapCellPosition)
    class(GeographicMapCellHistory), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_list%jm_contains_1(j_geographicMapCellPosition))) then
            jdiscardBoolean = this%f_list%jm_add_1(j_geographicMapCellPosition)
            jdiscardBoolean = this%f_visitedList%jm_add_1(this%f_booleanFactory%f_FALSE)
        end if
  end subroutine

  recursive function GeographicMapCellHistory_jm_getTracked_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_list
        return
  end function

  recursive function GeographicMapCellHistory_jm_getVisited_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_visitedList
        return
  end function

  recursive function GeographicMapCellHistory_jm_getAfterIfNotLast_1(this, j_geographicMapCellPosition) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: jresult
    class(BasicArrayList), pointer :: j_localList
    integer(4) :: j_index
        j_localList => this%f_list
        j_index = j_localList%jm_indexOf_1(j_geographicMapCellPosition)
        if ((j_localList%jm_size_0() > (j_index + 1))) then
            jresult => GeographicMapCellPosition_jcast(j_localList%jm_get_1((j_index + 1)))
            return
        end if
        jresult => j_geographicMapCellPosition
        return
  end function

  recursive function GeographicMapCellHistory_jm_getFirstUnvisited_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
    class(BasicArrayList), pointer :: j_localList
    class(BasicArrayList), pointer :: j_localVisitedList
    integer(4) :: j_size
    logical :: j_value
    integer(4) :: j_index
        j_localList => this%f_list
        j_localVisitedList => this%f_visitedList
        j_size = j_localVisitedList%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_value = JR_unboxBoolean(this%f_visitedList%jm_get_1(j_index))
            if (JR_same(j_value, this%f_booleanFactory%f_FALSE)) then
                jresult => GeographicMapCellPosition_jcast(j_localList%jm_get_1(j_index))
                return
            end if
            j_index = j_index + 1
        end do
        jresult => GeographicMapCellPosition_jcast(j_localList%jm_get_1(0))
        return
  end function

  recursive function GeographicMapCellHistory_jm_getFirstUnvisitedIndex_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    integer(4) :: jresult
    class(BasicArrayList), pointer :: j_localVisitedList
    integer(4) :: j_size
    logical :: j_value
    integer(4) :: j_index
        j_localVisitedList => this%f_visitedList
        j_size = j_localVisitedList%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_value = JR_unboxBoolean(this%f_visitedList%jm_get_1(j_index))
            if (JR_same(j_value, this%f_booleanFactory%f_FALSE)) then
                jresult = j_index
                return
            end if
            j_index = j_index + 1
        end do
        jresult = 0
        return
  end function

  recursive function GeographicMapCellHistory_jm_getInPathButNotTracked_1(this, j_pathList) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(BasicArrayList), target, optional :: j_pathList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_inPathButNotTrackedList
    class(BasicArrayList), pointer :: j_localList
    integer(4) :: j_size
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inPathButNotTrackedList => BasicArrayListD_jnew_0()
        j_localList => this%f_list
        j_size = j_pathList%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_pathList%jm_get_1(j_index))
            if ((.not. j_localList%jm_contains_1(j_geographicMapCellPosition))) then
                jdiscardBoolean = j_inPathButNotTrackedList%jm_add_1(j_geographicMapCellPosition)
            end if
            j_index = j_index + 1
        end do
        jresult => j_inPathButNotTrackedList
        return
  end function

  recursive function GeographicMapCellHistory_jm_isVisited_1(this, j_geographicMapCellPosition) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
    integer(4) :: j_index
    logical :: j_value
        j_index = this%f_list%jm_indexOf_1(j_geographicMapCellPosition)
        if ((j_index /= (-1))) then
            j_value = JR_unboxBoolean(this%f_visitedList%jm_get_1(j_index))
            if (JR_same(j_value, this%f_booleanFactory%f_TRUE)) then
                jresult = .true.
                return
            end if
        else
            continue
        end if
        jresult = .false.
        return
  end function

  recursive function GeographicMapCellHistory_jm_visit_1(this, j_geographicMapCellPosition) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
    integer(4) :: j_index
    logical :: j_value
    logical :: j_TRUE
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%f_list%jm_indexOf_1(j_geographicMapCellPosition)
        continue
        if ((j_index /= (-1))) then
            j_value = JR_unboxBoolean(this%f_visitedList%jm_get_1(j_index))
            j_TRUE = this%f_booleanFactory%f_TRUE
            if ((j_value .neqv. j_TRUE)) then
                jdiscardRef => this%f_visitedList%jm_set_2(j_index, j_TRUE)
                this%f_totalVisited = this%f_totalVisited + 1
                jresult = .true.
                return
            end if
        else
            continue
        end if
        jresult = .false.
        return
  end function

  recursive function GeographicMapCellHistory_jm_isAllVisited_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    logical :: jresult
        if ((this%f_totalVisited == (this%jm_getSize_0() - 1))) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function GeographicMapCellHistory_jm_isAllVisited2_0(this) result(jresult)
    class(GeographicMapCellHistory), target :: this
    logical :: jresult
        if ((this%f_totalVisited == this%jm_getSize_0())) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function GeographicMapCellHistory_jm_isPortionVisited_1(this, j_basicDecimal) result(jresult)
    class(GeographicMapCellHistory), target :: this
    class(BasicDecimal), target, optional :: j_basicDecimal
    logical :: jresult
    integer(4) :: j_size
    integer(4) :: j_numberRequired
    integer(4) :: j_numberNotVisited
        j_size = this%jm_getSize_0()
        j_numberRequired = ((shiftl(j_size, iand(j_basicDecimal%jm_getScaledFactor_0(), 31))) / JR_l2i(j_basicDecimal%jm_getUnscaled_0()))
        j_numberNotVisited = ((this%jm_getSize_0() - 1) - this%f_totalVisited)
        if (((j_size - j_numberNotVisited) > j_numberRequired)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine GeographicMapCellHistory_jm_reset_0(this)
    class(GeographicMapCellHistory), target :: this
    class(BasicArrayList), pointer :: j_localVisitedList
    logical :: j_localFalseBoolean
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_localVisitedList => this%f_visitedList
        j_localFalseBoolean = this%f_booleanFactory%f_FALSE
        j_size = j_localVisitedList%jm_size_0()
        j_index = (j_size - 1)
        do while ((j_index >= 0))
            jdiscardRef => j_localVisitedList%jm_set_2(j_index, j_localFalseBoolean)
            j_index = j_index - 1
        end do
        this%f_totalVisited = 0
  end subroutine

  recursive subroutine GeographicMapCellHistory_jm_paintNotVisitedRelativeToPoint_3(this, j_graphics, j_tiledLayer, j_point)
    class(GeographicMapCellHistory), target :: this
    class(Graphics), target, optional :: j_graphics
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(GPoint), target, optional :: j_point
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_height
    class(Font), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_x = (j_point%jm_getX_0() - j_tiledLayer%jm_getXP_0())
        j_y = (j_point%jm_getY_0() - j_tiledLayer%jm_getYP_0())
        if ((this%f_halfWidth == 0)) then
            jtemp1 => j_graphics%jm_getFont_0()
            this%f_halfWidth = (shifta(jtemp1%jm_stringWidth_1(this%f_MISSED_INFO), iand(1, 31)))
        end if
        j_height = (2 * this%f_fontHeight)
        call this%f_animation%jm_paintXY_3(j_graphics, (j_x + this%f_halfWidth), (j_y + j_height))
  end subroutine

  recursive subroutine GeographicMapCellHistory_jm_paintNotVisited_2(this, j_graphics, j_geographicMapInterface)
    class(GeographicMapCellHistory), target :: this
    class(Graphics), target, optional :: j_graphics
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BasicArrayList), pointer :: j_localVisitedList
    integer(4) :: j_size
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    logical :: j_isCellVisitedBoolean
    integer(4) :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    integer(4) :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_myFontProcessor%jm_process_1(j_graphics)
            call j_graphics%jm_setColor_1(this%f_RED)
            j_localVisitedList => this%f_visitedList
            j_size = j_localVisitedList%jm_size_0()
            continue
            continue
            j_index = j_size
            do
                j_index = j_index - 1
            jtemp3 = j_index
                if (.not. ((jtemp3 >= 0))) exit
                j_geographicMapCellPosition => GeographicMapCellPosition_jcast(this%f_list%jm_get_1(j_index))
                j_isCellVisitedBoolean = JR_unboxBoolean(j_localVisitedList%jm_get_1(j_index))
                if ((.not. j_isCellVisitedBoolean)) then
                    call this%jm_paintNotVisitedRelativeToPoint_3(j_graphics, j_geographicMapInterface%jm_getAllBinaryTiledLayer_0(), j_geographicMapCellPosition%jm_getPoint_0())
                end if
            end do
  end subroutine

  recursive subroutine GeographicMapCellHistory_jm_init_0(this)
    class(GeographicMapCellHistory), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_list%jm_clear_0()
        call this%f_visitedList%jm_clear_0()
        this%f_totalVisited = 0
  end subroutine
end module GeographicMapCellHistory_m

