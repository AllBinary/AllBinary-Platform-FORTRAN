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
module GeographicMapEventHandler_m
  use JR_m
  use AllBinaryGameLayer_m
  use EventListenerInterface_m
  use BasicEventHandler_m
  use EventStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(BasicEventHandler) :: GeographicMapEventHandler
    class(BasicArrayList), pointer :: f_list => null()
  contains
    procedure :: jm_addListener_1 => GeographicMapEventHandler_jm_addListener_1
    procedure :: jm_removeAllListeners_0 => GeographicMapEventHandler_jm_removeAllListeners_0
    procedure :: jm_removeListener_1 => GeographicMapEventHandler_jm_removeListener_1
    procedure :: jm_fireEvent_0 => GeographicMapEventHandler_jm_fireEvent_0
  end type

  class(GeographicMapEventHandler), pointer, save :: GeographicMapEventHandler_jcell_instance => null()
  logical, save :: GeographicMapEventHandler_jset_instance = .false.

contains

  function GeographicMapEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapEventHandler)
      jresult => object
    end select
  end function

  function GeographicMapEventHandler_jstatic_instance() result(jresult)
    class(GeographicMapEventHandler), pointer :: jresult
    if (.not. GeographicMapEventHandler_jset_instance) then
      GeographicMapEventHandler_jset_instance = .true.
      GeographicMapEventHandler_jcell_instance => GeographicMapEventHandler_jnew_0()
    end if
    jresult => GeographicMapEventHandler_jcell_instance
  end function

  subroutine GeographicMapEventHandler_jsetstatic_instance(jvalue)
    class(GeographicMapEventHandler), target, optional :: jvalue
    GeographicMapEventHandler_jset_instance = .true.
    if (present(jvalue)) then
      GeographicMapEventHandler_jcell_instance => jvalue
    else
      GeographicMapEventHandler_jcell_instance => null()
    end if
  end subroutine

  recursive function GeographicMapEventHandler_jnew_0() result(this)
    class(GeographicMapEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapEventHandler'
    this%f_list => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function GeographicMapEventHandler_jm_getInstance_0() result(jresult)
    class(GeographicMapEventHandler), pointer :: jresult
        jresult => GeographicMapEventHandler_jstatic_instance()
        return
  end function

  recursive subroutine GeographicMapEventHandler_jm_addListener_1(this, j_gameLayer)
    class(GeographicMapEventHandler), target :: this
    class(AllBinaryGameLayer), target, optional :: j_gameLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_list%jm_contains_1(j_gameLayer))) then
            jdiscardBoolean = this%f_list%jm_add_1(j_gameLayer)
        end if
  end subroutine

  recursive subroutine GeographicMapEventHandler_jm_removeAllListeners_0(this)
    class(GeographicMapEventHandler), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_list%jm_clear_0()
        call this%BasicEventHandler%jm_removeAllListeners_0()
  end subroutine

  recursive subroutine GeographicMapEventHandler_jm_removeListener_1(this, j_eventListenerInterface)
    class(GeographicMapEventHandler), target :: this
    class(EventListenerInterface), target, optional :: j_eventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_list%jm_remove_1(j_eventListenerInterface)
        call this%BasicEventHandler%jm_removeListener_1(j_eventListenerInterface)
  end subroutine

  recursive subroutine GeographicMapEventHandler_jm_fireEvent_0(this)
    class(GeographicMapEventHandler), target :: this
    class(AllBinaryGameLayer), pointer :: j_gameLayer
    integer(4) :: j_index
    class(EventStrings), pointer :: jtemp1
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%f_list%jm_size_0()
        do
            j_index = j_index - 1
        jtemp2 = j_index
            if (.not. ((jtemp2 >= 0))) exit
            continue ! try
                j_gameLayer => AllBinaryGameLayer_jcast(this%f_list%jm_get_1(j_index))
                call j_gameLayer%jm_move_0()
        end do
  end subroutine
end module GeographicMapEventHandler_m

function GeographicMapEventHandler_jnew_0_jext() result(this)
  use GeographicMapEventHandler_m, only: JObject, GeographicMapEventHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GeographicMapEventHandler_jnew_0()
end function

