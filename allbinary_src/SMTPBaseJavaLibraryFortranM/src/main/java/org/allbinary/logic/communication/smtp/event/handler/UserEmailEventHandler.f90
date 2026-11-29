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
! package org.allbinary.logic.communication.smtp.event.handler
module UserEmailEventHandler_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EmailEvent_m
  use UserEmailEventListenerInterface_m
  use UserEmailEventNameData_m
  use EmailInfo_m
  implicit none

  type, extends(JObject) :: UserEmailEventHandler
    class(BasicArrayList), pointer :: f_emailVector => null()
    class(EmailInfo), pointer :: f_emailInfo => null()
    class(UserEmailEventNameData), pointer :: f_userEmailEventNameData => null()
  contains
    procedure :: jm_receiveEmailInfo_2 => UserEmailEventHandler_jm_receiveEmailInfo_2
    procedure :: jm_addListener_1 => UserEmailEventHandler_jm_addListener_1
    procedure :: jm_addListener_1b => UserEmailEventHandler_jm_addListener_1b
    procedure :: jm_removeListener_1 => UserEmailEventHandler_jm_removeListener_1
    procedure :: jm_fireEmailEvent_0 => UserEmailEventHandler_jm_fireEmailEvent_0
  end type


contains

  function UserEmailEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventHandler)
      jresult => object
    end select
  end function

  recursive function UserEmailEventHandler_jnew_0() result(this)
    class(UserEmailEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventHandler'
    
    
    
        this%f_emailVector => BasicArrayListD_jnew_0()
  end function

  recursive subroutine UserEmailEventHandler_jm_receiveEmailInfo_2(this, j_userEmailEventNameData, j_emailInfo)
    class(UserEmailEventHandler), target :: this
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(EmailInfo), target, optional :: j_emailInfo
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_userEmailEventNameData => j_userEmailEventNameData
        this%f_emailInfo => j_emailInfo
        call this%jm_fireEmailEvent_0()
  end subroutine

  recursive subroutine UserEmailEventHandler_jm_addListener_1(this, j_vector)
    class(UserEmailEventHandler), target :: this
    class(BasicArrayList), target, optional :: j_vector
    integer(4) :: j_size
    class(UserEmailEventListenerInterface), pointer :: j_userEmailEventListenerInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_userEmailEventListenerInterface => UserEmailEventListenerInterface_jcast(j_vector%jm_get_1(j_index))
            call this%jm_addListener_1b(j_userEmailEventListenerInterface)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine UserEmailEventHandler_jm_addListener_1b(this, j_emailEventListenerInterface)
    class(UserEmailEventHandler), target :: this
    class(UserEmailEventListenerInterface), target, optional :: j_emailEventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_emailVector%jm_add_1(j_emailEventListenerInterface)
  end subroutine

  recursive subroutine UserEmailEventHandler_jm_removeListener_1(this, j_emailEventListenerInterface)
    class(UserEmailEventHandler), target :: this
    class(UserEmailEventListenerInterface), target, optional :: j_emailEventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_emailVector%jm_remove_1(j_emailEventListenerInterface)
  end subroutine

  recursive subroutine UserEmailEventHandler_jm_fireEmailEvent_0(this)
    class(UserEmailEventHandler), target :: this
    class(EmailEvent), pointer :: j_emailEvent
    integer(4) :: j_size
    class(UserEmailEventListenerInterface), pointer :: j_emailEventListenerInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_emailEvent => EmailEvent_jnew_4(this, this%f_userEmailEventNameData, this%f_emailInfo, 0)
        j_size = this%f_emailVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_emailEventListenerInterface => UserEmailEventListenerInterface_jcast(this%f_emailVector%jm_get_1(j_index))
            call j_emailEventListenerInterface%jm_onEmailSendRequest_1(j_emailEvent)
            j_index = j_index + 1
        end do
  end subroutine
end module UserEmailEventHandler_m

