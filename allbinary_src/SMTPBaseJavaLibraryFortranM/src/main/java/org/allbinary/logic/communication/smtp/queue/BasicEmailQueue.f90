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
! package org.allbinary.logic.communication.smtp.queue
module BasicEmailQueue_m
  use JR_m
  use LogUtil_m
  use EmailInterface_m
  use BasicQueue_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use EmailQueueInterface_m
  implicit none

  type, extends(BasicQueue) :: BasicEmailQueue
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_offer_1 => BasicEmailQueue_jm_offer_1
    procedure :: jm_remove_1 => BasicEmailQueue_jm_remove_1
    procedure :: jm_remove_0 => BasicEmailQueue_jm_remove_0
    procedure :: jm_post_1 => BasicEmailQueue_jm_post_1
    procedure :: jm_processAllUnsent_0 => BasicEmailQueue_jm_processAllUnsent_0
    procedure :: jm_send_1 => BasicEmailQueue_jm_send_1
  end type

  ! BasicEmailQueue used as a EmailQueueInterface
  type, extends(EmailQueueInterface) :: BasicEmailQueue_jas_EmailQueueInterface
    class(BasicEmailQueue), pointer :: jtarget => null()
  contains
    procedure :: jm_offer_1 => BasicEmailQueue_jas_EmailQueueInterface_jm_offer_1
    procedure :: jm_remove_0 => BasicEmailQueue_jas_EmailQueueInterface_jm_remove_0
  end type

  class(BasicEmailQueue), pointer, save :: BasicEmailQueue_jcell_instance => null()
  logical, save :: BasicEmailQueue_jset_instance = .false.
  class(BasicEmailQueue), pointer, save :: BasicEmailQueue_jcell_basicEmailQueue => null()
  logical, save :: BasicEmailQueue_jset_basicEmailQueue = .false.

contains

  function BasicEmailQueue_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicEmailQueue), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicEmailQueue)
      jresult => object
    class is (BasicEmailQueue_jas_EmailQueueInterface)
      jresult => object%jtarget
    end select
  end function

  function BasicEmailQueue_jas_EmailQueueInterface_jnew(object) result(jresult)
    class(BasicEmailQueue), target :: object
    class(BasicEmailQueue_jas_EmailQueueInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicEmailQueue'
    jresult%jtarget => object
  end function

  recursive function BasicEmailQueue_jas_EmailQueueInterface_jm_offer_1(this, j_emailInterface) result(jresult)
    class(BasicEmailQueue_jas_EmailQueueInterface), target :: this
    class(EmailInterface), target, optional :: j_emailInterface
    logical :: jresult
    jresult = this%jtarget%jm_offer_1(j_emailInterface)
  end function

  recursive function BasicEmailQueue_jas_EmailQueueInterface_jm_remove_0(this) result(jresult)
    class(BasicEmailQueue_jas_EmailQueueInterface), target :: this
    class(EmailInterface), pointer :: jresult
    jresult => this%jtarget%jm_remove_0()
  end function

  function BasicEmailQueue_jstatic_instance() result(jresult)
    class(BasicEmailQueue), pointer :: jresult
    if (.not. BasicEmailQueue_jset_instance) then
      BasicEmailQueue_jset_instance = .true.
      BasicEmailQueue_jcell_instance => BasicEmailQueue_jnew_0()
    end if
    jresult => BasicEmailQueue_jcell_instance
  end function

  subroutine BasicEmailQueue_jsetstatic_instance(jvalue)
    class(BasicEmailQueue), target, optional :: jvalue
    BasicEmailQueue_jset_instance = .true.
    if (present(jvalue)) then
      BasicEmailQueue_jcell_instance => jvalue
    else
      BasicEmailQueue_jcell_instance => null()
    end if
  end subroutine

  function BasicEmailQueue_jstatic_basicEmailQueue() result(jresult)
    class(BasicEmailQueue), pointer :: jresult
    if (.not. BasicEmailQueue_jset_basicEmailQueue) then
      BasicEmailQueue_jset_basicEmailQueue = .true.
    end if
    jresult => BasicEmailQueue_jcell_basicEmailQueue
  end function

  subroutine BasicEmailQueue_jsetstatic_basicEmailQueue(jvalue)
    class(BasicEmailQueue), target, optional :: jvalue
    BasicEmailQueue_jset_basicEmailQueue = .true.
    if (present(jvalue)) then
      BasicEmailQueue_jcell_basicEmailQueue => jvalue
    else
      BasicEmailQueue_jcell_basicEmailQueue => null()
    end if
  end subroutine

  recursive function BasicEmailQueue_jnew_0() result(this)
    class(BasicEmailQueue), pointer :: this
    allocate(this)
    this%jclass = 'BasicEmailQueue'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function BasicEmailQueue_jm_getInstance_0() result(jresult)
    class(BasicEmailQueue), pointer :: jresult
        if ((.not. associated(BasicEmailQueue_jstatic_basicEmailQueue()))) then
            call BasicEmailQueue_jsetstatic_basicEmailQueue(BasicEmailQueue_jnew_0())
        end if
        jresult => BasicEmailQueue_jstatic_basicEmailQueue()
        return
  end function

  recursive function BasicEmailQueue_jm_offer_1(this, j_anyType) result(jresult)
    class(BasicEmailQueue), target :: this
    class(EmailInterface), target, optional :: j_anyType
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%jm_offer_1(j_anyType)
        call this%jm_post_1(j_anyType)
        jresult = .true.
        return
  end function

  recursive subroutine BasicEmailQueue_jm_remove_1(this, j_anyType)
    class(BasicEmailQueue), target :: this
    class(EmailInterface), target, optional :: j_anyType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_remove_1(j_anyType)
  end subroutine

  recursive function BasicEmailQueue_jm_remove_0(this) result(jresult)
    class(BasicEmailQueue), target :: this
    class(EmailInterface), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine BasicEmailQueue_jm_post_1(this, j_emailInterface)
    class(BasicEmailQueue), target :: this
    class(EmailInterface), target, optional :: j_emailInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%jm_send_1(j_emailInterface)) then
            call this%jm_remove_1(j_emailInterface)
            call this%jm_processAllUnsent_0()
        end if
  end subroutine

  recursive subroutine BasicEmailQueue_jm_processAllUnsent_0(this)
    class(BasicEmailQueue), target :: this
    integer(4) :: j_size
    class(EmailInterface), pointer :: j_emailInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = this%f_queueVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_emailInterface => EmailInterface_jcast(this%f_queueVector%jm_get_1(j_index))
            if (this%jm_send_1(j_emailInterface)) then
                call this%jm_remove_1(j_emailInterface)
                call this%jm_processAllUnsent_0()
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function BasicEmailQueue_jm_send_1(this, j_emailInterface) result(jresult)
    class(BasicEmailQueue), target :: this
    class(EmailInterface), target, optional :: j_emailInterface
    logical :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N69424 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69424%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3(('Sending: ' // j_emailInterface%jm_log_0()), this, 'send')
            end if
            end associate
            jdiscardBoolean = Transport_jm_send_1(j_emailInterface%jm_getMimeMessage_0())
            associate (jstatic_N69587 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69587%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3(('Email Send Debug: ' // j_emailInterface%jm_getDebugInfo_0()), this, 'send')
            end if
            end associate
            jresult = .true.
            return
  end function
end module BasicEmailQueue_m

function BasicEmailQueue_jnew_0_jext() result(this)
  use BasicEmailQueue_m, only: JObject, BasicEmailQueue_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicEmailQueue_jnew_0()
end function

