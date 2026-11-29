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
! package org.allbinary.logic.communication.smtp.info
module EmailInfo_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicEmailInfo_m
  implicit none

  type, extends(JObject) :: EmailInfo
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicEmailInfo), pointer :: f_basicEmailInfo => null()
    character(len=:), allocatable :: f_htmlAttachment
    character(len=:), allocatable :: f_contentBase
  contains
    procedure :: jm_init_3 => EmailInfo_jm_init_3
    procedure :: jm_getBasicEmailInfo_0 => EmailInfo_jm_getBasicEmailInfo_0
    procedure :: jm_getHtmlAttachment_0 => EmailInfo_jm_getHtmlAttachment_0
    procedure :: jm_getContentBase_0 => EmailInfo_jm_getContentBase_0
    procedure :: jm_toString_0 => EmailInfo_jm_toString_0
  end type


contains

  function EmailInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailInfo)
      jresult => object
    end select
  end function

  recursive function EmailInfo_jnew_1(j_basicEmailInfo) result(this)
    class(BasicEmailInfo), target, optional :: j_basicEmailInfo
    class(EmailInfo), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'EmailInfo'
    this%f_htmlAttachment = ''
    this%f_contentBase = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        associate (jstatic_N68440 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68440%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_init_3(j_basicEmailInfo, null(), null())
  end function

  recursive function EmailInfo_jnew_3(j_basicEmailInfo, j_htmlAttachment, j_contentBase) result(this)
    class(BasicEmailInfo), target, optional :: j_basicEmailInfo
    character(len=*), intent(in) :: j_htmlAttachment
    character(len=*), intent(in) :: j_contentBase
    class(EmailInfo), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'EmailInfo'
    this%f_htmlAttachment = ''
    this%f_contentBase = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        associate (jstatic_N68698 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68698%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_init_3(j_basicEmailInfo, null(), null())
  end function

  recursive subroutine EmailInfo_jm_init_3(this, j_basicEmailInfo, j_htmlAttachment, j_contentBase)
    class(EmailInfo), target :: this
    class(BasicEmailInfo), target, optional :: j_basicEmailInfo
    character(len=*), intent(in) :: j_htmlAttachment
    character(len=*), intent(in) :: j_contentBase
        this%f_basicEmailInfo => j_basicEmailInfo
        this%f_htmlAttachment = j_htmlAttachment
        this%f_contentBase = j_contentBase
  end subroutine

  recursive function EmailInfo_jm_getBasicEmailInfo_0(this) result(jresult)
    class(EmailInfo), target :: this
    class(BasicEmailInfo), pointer :: jresult
        jresult => this%f_basicEmailInfo
        return
  end function

  recursive function EmailInfo_jm_getHtmlAttachment_0(this) result(jresult)
    class(EmailInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_htmlAttachment
        return
  end function

  recursive function EmailInfo_jm_getContentBase_0(this) result(jresult)
    class(EmailInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_contentBase
        return
  end function

  recursive function EmailInfo_jm_toString_0(this) result(jresult)
    class(EmailInfo), target :: this
    character(len=:), allocatable :: jresult
    class(BasicEmailInfo), pointer :: jtemp3
        jtemp3 => this%jm_getBasicEmailInfo_0()
        jresult = (JR_unescape('Email Info: \n ') // jtemp3%jm_toString_0())
        return
  end function
end module EmailInfo_m

