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
! package org.allbinary.media.graphics.geography.map.racetrack
module RaceTracksPathPrinter_m
  use JR_m
  use StringMaker_m
  use BasicArrayList_m
  use PreLogUtil_m
  use CommonLabels_m
  use System_m
  implicit none

  type, extends(JObject) :: RaceTracksPathPrinter
  contains
    procedure :: jm_printPath_1 => RaceTracksPathPrinter_jm_printPath_1
    procedure :: jm_printPaths_1 => RaceTracksPathPrinter_jm_printPaths_1
  end type


contains

  function RaceTracksPathPrinter_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTracksPathPrinter), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTracksPathPrinter)
      jresult => object
    end select
  end function

  function RaceTracksPathPrinter_jnew_0() result(this)
    class(RaceTracksPathPrinter), pointer :: this
    allocate(this)
    this%jclass = 'RaceTracksPathPrinter'
  end function

  recursive subroutine RaceTracksPathPrinter_jm_printPath_1(this, j_list)
    class(RaceTracksPathPrinter), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_list%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_anyType => j_list%jm_get_1(j_index)
            jtemp4 => StringMaker_jnew_0()
            jtemp3 => jtemp4%jm_append_1('pathList.add(cellPositionFactory.getInstance')
            jtemp2 => jtemp3%jm_append_1(JR_toString(j_anyType))
            jtemp1 => jtemp2%jm_append_1(');')
            call PreLogUtil_jm_put_3(jtemp1%jm_toString_0(), this, 'printPath')
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine RaceTracksPathPrinter_jm_printPaths_1(this, j_list)
    class(RaceTracksPathPrinter), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(CommonLabels), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_list%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            jtemp8 => StringMaker_jnew_0()
            jtemp9 => CommonLabels_jm_getInstance_0()
            jtemp7 => jtemp8%jm_append_1(' Path ')
            jtemp6 => jtemp7%jm_appendint_1(j_index)
            jtemp5 => jtemp6%jm_append_1(jtemp9%f_COLON_SEP)
            call JR_println(jtemp5%jm_toString_0())
            call this%jm_printPath_1(BasicArrayList_jcast(j_list%jm_get_1(j_index)))
            j_index = j_index + 1
        end do
  end subroutine
end module RaceTracksPathPrinter_m

