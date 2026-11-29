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
! package org.allbinary.media.graphics.geography.map.event
module GeographicMapCellPositionEvent_m
  use JR_m
  use CellPosition_m
  use CellPositionFactory_m
  use StringMaker_m
  use StringUtil_m
  use AllBinaryEventObject_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(AllBinaryEventObject) :: GeographicMapCellPositionEvent
    class(CellPosition), pointer :: f_geographicMapCellPosition => null()
  contains
    procedure :: jm_init_1 => GeographicMapCellPositionEvent_jm_init_1
    procedure :: jm_setGeographicMapCellPosition_1 => GeographicMapCellPositionEvent_jm_setGeographicMapCell_6107c207
    procedure :: jm_getGeographicMapCellPosition_0 => GeographicMapCellPositionEvent_jm_getGeographicMapCell_58efb692
    procedure :: jm_toString_0 => GeographicMapCellPositionEvent_jm_toString_0
  end type


contains

  function GeographicMapCellPositionEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionEvent)
      jresult => object
    end select
  end function

  recursive function GeographicMapCellPositionEvent_jnew_2(j_anyType, j_geographicMapCellPosition) result(this)
    class(JObject), target, optional :: j_anyType
    class(CellPosition), target, optional :: j_geographicMapCellPosition
    class(GeographicMapCellPositionEvent), pointer :: this
    class(CellPositionFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GeographicMapCellPositionEvent'
    jtemp1 => CellPositionFactory_jm_getInstance_0()
    this%f_geographicMapCellPosition => jtemp1%f_NONE
        continue ! super()
        this%f_geographicMapCellPosition => j_geographicMapCellPosition
  end function

  recursive subroutine GeographicMapCellPositionEvent_jm_init_1(this, j_anyType)
    class(GeographicMapCellPositionEvent), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setSource_1(j_anyType)
  end subroutine

  recursive subroutine GeographicMapCellPositionEvent_jm_setGeographicMapCell_6107c207(this, j_geographicMapCellPosition)
    class(GeographicMapCellPositionEvent), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
        this%f_geographicMapCellPosition => j_geographicMapCellPosition
  end subroutine

  recursive function GeographicMapCellPositionEvent_jm_getGeographicMapCell_58efb692(this) result(jresult)
    class(GeographicMapCellPositionEvent), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => GeographicMapCellPosition_jcast(this%f_geographicMapCellPosition)
        return
  end function

  recursive function GeographicMapCellPositionEvent_jm_toString_0(this) result(jresult)
    class(GeographicMapCellPositionEvent), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('CellPositionEvent: ')
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nGeographicMapCellPosition: '))
        jtemp2 => StringUtil_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%jm_toString_1(this%jm_getGeographicMapCellPosition_0()))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module GeographicMapCellPositionEvent_m

