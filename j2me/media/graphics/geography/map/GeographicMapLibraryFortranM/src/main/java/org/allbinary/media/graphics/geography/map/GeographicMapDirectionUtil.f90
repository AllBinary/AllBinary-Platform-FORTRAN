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
module GeographicMapDirectionUtil_m
  use JR_m
  use StringMaker_m
  use Direction_m
  use DirectionFactory_m
  use CellPosition_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: GeographicMapDirectionUtil
    character(len=:), allocatable :: f_MESSAGE
    character(len=:), allocatable :: f_ERROR
    character(len=:), allocatable :: f_EQUAL
  contains
    procedure :: jm_getDirectionFromCellPositionToAdjacentCellPosition_2 => GeographicMapDirectionUtil_jm_getDirectionFromCellPosi_8bbfad72
    procedure :: jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 => GeographicMapDirectionUtil_jm_getEightDirectionFromCel_0e08d1bd
    procedure :: jm_getDirectionFromCellPositionToCellPosition_2 => GeographicMapDirectionUtil_jm_getDirectionFromCellPosi_e8650590
    procedure :: jm_getEightDirectionFromCellPositionToCellPosition_2 => GeographicMapDirectionUtil_jm_getEightDirectionFromCel_f4b0a4db
  end type

  class(GeographicMapDirectionUtil), pointer, save :: GeographicMapDirectionUtil_jcell_instance => null()
  logical, save :: GeographicMapDirectionUtil_jset_instance = .false.

contains

  function GeographicMapDirectionUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapDirectionUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapDirectionUtil)
      jresult => object
    end select
  end function

  function GeographicMapDirectionUtil_jstatic_instance() result(jresult)
    class(GeographicMapDirectionUtil), pointer :: jresult
    if (.not. GeographicMapDirectionUtil_jset_instance) then
      GeographicMapDirectionUtil_jset_instance = .true.
      GeographicMapDirectionUtil_jcell_instance => GeographicMapDirectionUtil_jnew_0()
    end if
    jresult => GeographicMapDirectionUtil_jcell_instance
  end function

  subroutine GeographicMapDirectionUtil_jsetstatic_instance(jvalue)
    class(GeographicMapDirectionUtil), target, optional :: jvalue
    GeographicMapDirectionUtil_jset_instance = .true.
    if (present(jvalue)) then
      GeographicMapDirectionUtil_jcell_instance => jvalue
    else
      GeographicMapDirectionUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function GeographicMapDirectionUtil_jnew_0() result(this)
    class(GeographicMapDirectionUtil), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapDirectionUtil'
    this%f_MESSAGE = ''
    this%f_ERROR = ''
    this%f_EQUAL = ''
    this%f_MESSAGE = 'Cell Position should have been cached!!!'
    this%f_ERROR = 'Error: '
    this%f_EQUAL = ' == '
        continue
  end function

  recursive function GeographicMapDirectionUtil_jm_getInstance_0() result(jresult)
    class(GeographicMapDirectionUtil), pointer :: jresult
        jresult => GeographicMapDirectionUtil_jstatic_instance()
        return
  end function

  recursive function GeographicMapDirectionUtil_jm_getDirectionFromCellPosi_8bbfad72(this, j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition) result(jresult)
    class(GeographicMapDirectionUtil), target :: this
    class(GeographicMapCellPosition), target, optional :: j_fromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_toGeographicMapCellPosition
    class(Direction), pointer :: jresult
    integer(4) :: j_fromColumn
    integer(4) :: j_fromRow
    integer(4) :: j_goColumn
    integer(4) :: j_goRow
    class(DirectionFactory), pointer :: j_directionFactory
        j_fromColumn = j_fromGeographicMapCellPosition%jm_getColumn_0()
        j_fromRow = j_fromGeographicMapCellPosition%jm_getRow_0()
        j_goColumn = j_toGeographicMapCellPosition%jm_getColumn_0()
        j_goRow = j_toGeographicMapCellPosition%jm_getRow_0()
        j_directionFactory => DirectionFactory_jm_getInstance_0()
        if (((j_fromColumn - 1) == j_goColumn)) then
            jresult => j_directionFactory%f_LEFT
            return
        else if (((j_fromColumn + 1) == j_goColumn)) then
            jresult => j_directionFactory%f_RIGHT
            return
        else if (((j_fromRow - 1) == j_goRow)) then
            jresult => j_directionFactory%f_UP
            return
        else if (((j_fromRow + 1) == j_goRow)) then
            jresult => j_directionFactory%f_DOWN
            return
        else if (JR_same(j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition)) then
            jresult => j_directionFactory%f_NO_DIRECTION
            return
        else if (((j_fromRow == j_goRow) .and. (j_fromColumn == j_goColumn))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_directionFactory%f_NOT_BORDERED_WITH
        return
  end function

  recursive function GeographicMapDirectionUtil_jm_getEightDirectionFromCel_0e08d1bd(this, j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition) result(jresult)
    class(GeographicMapDirectionUtil), target :: this
    class(GeographicMapCellPosition), target, optional :: j_fromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_toGeographicMapCellPosition
    class(Direction), pointer :: jresult
    integer(4) :: j_fromColumn
    integer(4) :: j_fromRow
    integer(4) :: j_goColumn
    integer(4) :: j_goRow
    class(DirectionFactory), pointer :: j_directionFactory
        j_fromColumn = j_fromGeographicMapCellPosition%jm_getColumn_0()
        j_fromRow = j_fromGeographicMapCellPosition%jm_getRow_0()
        j_goColumn = j_toGeographicMapCellPosition%jm_getColumn_0()
        j_goRow = j_toGeographicMapCellPosition%jm_getRow_0()
        j_directionFactory => DirectionFactory_jm_getInstance_0()
        if ((j_fromRow == j_goRow)) then
            if (((j_fromColumn - 1) == j_goColumn)) then
                jresult => j_directionFactory%f_LEFT
                return
            else if (((j_fromColumn + 1) == j_goColumn)) then
                jresult => j_directionFactory%f_RIGHT
                return
            end if
        else if (((j_fromRow - 1) == j_goRow)) then
            if ((j_fromColumn == j_goColumn)) then
                jresult => j_directionFactory%f_UP
                return
            end if
            if (((j_fromColumn - 1) == j_goColumn)) then
                jresult => j_directionFactory%f_UP_LEFT
                return
            else if (((j_fromColumn + 1) == j_goColumn)) then
                jresult => j_directionFactory%f_UP_RIGHT
                return
            end if
        else if (((j_fromRow + 1) == j_goRow)) then
            if ((j_fromColumn == j_goColumn)) then
                jresult => j_directionFactory%f_DOWN
                return
            end if
            if (((j_fromColumn - 1) == j_goColumn)) then
                jresult => j_directionFactory%f_DOWN_LEFT
                return
            else if (((j_fromColumn + 1) == j_goColumn)) then
                jresult => j_directionFactory%f_DOWN_RIGHT
                return
            end if
        else if (JR_same(j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition)) then
            jresult => j_directionFactory%f_NO_DIRECTION
            return
        else if (((j_fromRow == j_goRow) .and. (j_fromColumn == j_goColumn))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_directionFactory%f_NOT_BORDERED_WITH
        return
  end function

  recursive function GeographicMapDirectionUtil_jm_getDirectionFromCellPosi_e8650590(this, j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition) result(jresult)
    class(GeographicMapDirectionUtil), target :: this
    class(GeographicMapCellPosition), target, optional :: j_fromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_toGeographicMapCellPosition
    class(Direction), pointer :: jresult
    integer(4) :: j_fromColumn
    integer(4) :: j_fromRow
    integer(4) :: j_goColumn
    integer(4) :: j_goRow
    class(DirectionFactory), pointer :: j_directionFactory
    class(StringMaker), pointer :: j_stringMaker
    character(len=:), allocatable :: j_string
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fromColumn = j_fromGeographicMapCellPosition%jm_getColumn_0()
        j_fromRow = j_fromGeographicMapCellPosition%jm_getRow_0()
        j_goColumn = j_toGeographicMapCellPosition%jm_getColumn_0()
        j_goRow = j_toGeographicMapCellPosition%jm_getRow_0()
        j_directionFactory => DirectionFactory_jm_getInstance_0()
        if ((j_fromColumn > j_goColumn)) then
            jresult => j_directionFactory%f_LEFT
            return
        else if ((j_fromColumn < j_goColumn)) then
            jresult => j_directionFactory%f_RIGHT
            return
        else if ((j_fromRow > j_goRow)) then
            jresult => j_directionFactory%f_UP
            return
        else if ((j_fromRow < j_goRow)) then
            jresult => j_directionFactory%f_DOWN
            return
        end if
        j_stringMaker => StringMaker_jnew_0()
        jtemp3 => j_stringMaker%jm_append_1(CellPosition_jm_toStringCellPosition_1(j_fromGeographicMapCellPosition))
        jtemp2 => jtemp3%jm_append_1(' == ')
        jtemp1 => jtemp2%jm_append_1(CellPosition_jm_toStringCellPosition_1(j_toGeographicMapCellPosition))
        j_string = jtemp1%jm_toString_0()
        jdiscardRef => j_stringMaker%jm_delete_2(0, j_stringMaker%jm_length_0())
        jtemp5 => j_stringMaker%jm_append_1('Error: ')
        jtemp4 => jtemp5%jm_append_1(j_string)
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function GeographicMapDirectionUtil_jm_getEightDirectionFromCel_f4b0a4db(this, j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition) result(jresult)
    class(GeographicMapDirectionUtil), target :: this
    class(GeographicMapCellPosition), target, optional :: j_fromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_toGeographicMapCellPosition
    class(Direction), pointer :: jresult
    integer(4) :: j_fromColumn
    integer(4) :: j_fromRow
    integer(4) :: j_goColumn
    integer(4) :: j_goRow
    class(DirectionFactory), pointer :: j_directionFactory
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fromColumn = j_fromGeographicMapCellPosition%jm_getColumn_0()
        j_fromRow = j_fromGeographicMapCellPosition%jm_getRow_0()
        j_goColumn = j_toGeographicMapCellPosition%jm_getColumn_0()
        j_goRow = j_toGeographicMapCellPosition%jm_getRow_0()
        j_directionFactory => DirectionFactory_jm_getInstance_0()
        if (JR_same(j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition)) then
            jresult => j_directionFactory%f_NO_DIRECTION
            return
        else if ((j_fromRow == j_goRow)) then
            if ((j_fromColumn > j_goColumn)) then
                jresult => j_directionFactory%f_LEFT
                return
            else if ((j_fromColumn < j_goColumn)) then
                jresult => j_directionFactory%f_RIGHT
                return
            end if
        else if ((j_fromRow > j_goRow)) then
            if ((j_fromColumn > j_goColumn)) then
                jresult => j_directionFactory%f_UP_LEFT
                return
            else if ((j_fromColumn < j_goColumn)) then
                jresult => j_directionFactory%f_UP_RIGHT
                return
            else if ((j_fromColumn == j_goColumn)) then
                jresult => j_directionFactory%f_UP
                return
            end if
        else if ((j_fromRow < j_goRow)) then
            if ((j_fromColumn > j_goColumn)) then
                jresult => j_directionFactory%f_DOWN_LEFT
                return
            else if ((j_fromColumn < j_goColumn)) then
                jresult => j_directionFactory%f_DOWN_RIGHT
                return
            else if ((j_fromColumn == j_goColumn)) then
                jresult => j_directionFactory%f_DOWN
                return
            end if
        end if
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_ERROR)
        jdiscardRef => j_stringBuffer%jm_append_1(CellPosition_jm_toStringCellPosition_1(j_fromGeographicMapCellPosition))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_EQUAL)
        jdiscardRef => j_stringBuffer%jm_append_1(CellPosition_jm_toStringCellPosition_1(j_toGeographicMapCellPosition))
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module GeographicMapDirectionUtil_m

