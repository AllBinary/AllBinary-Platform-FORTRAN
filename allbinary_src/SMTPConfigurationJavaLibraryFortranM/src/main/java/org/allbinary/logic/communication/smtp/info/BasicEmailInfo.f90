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
module BasicEmailInfo_m
  use JR_m
  use LogUtil_m
  use EmailServerConfigurationInterface_m
  use StringMaker_m
  use CommonSeps_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: BasicEmailInfo
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_subject
    character(len=:), allocatable :: f_textBody
    class(EmailServerConfigurationInterface), pointer :: f_emailServerConfigurationInterface => null()
  contains
    procedure :: jm_getSubject_0 => BasicEmailInfo_jm_getSubject_0
    procedure :: jm_getTextBody_0 => BasicEmailInfo_jm_getTextBody_0
    procedure :: jm_getEmailServerConfigurationInterface_0 => BasicEmailInfo_jm_getEmailServerConfigurationInterface_0
    procedure :: jm_setEmailServerConfigurationInterface_1 => BasicEmailInfo_jm_setEmailServerConfigurationInterface_1
    procedure :: jm_toString_0 => BasicEmailInfo_jm_toString_0
    procedure :: jm_init_0 => BasicEmailInfo_jm_init_0
  end type


contains

  function BasicEmailInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicEmailInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicEmailInfo)
      jresult => object
    end select
  end function

  recursive function BasicEmailInfo_jnew_2(j_subject, j_textBody) result(this)
    character(len=*), intent(in) :: j_subject
    character(len=*), intent(in) :: j_textBody
    class(BasicEmailInfo), pointer :: this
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
    this%jclass = 'BasicEmailInfo'
    this%f_subject = ''
    this%f_textBody = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        associate (jstatic_N68490 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68490%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_subject = j_subject
        this%f_textBody = j_textBody
  end function

  recursive function BasicEmailInfo_jm_getSubject_0(this) result(jresult)
    class(BasicEmailInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_subject
        return
  end function

  recursive function BasicEmailInfo_jm_getTextBody_0(this) result(jresult)
    class(BasicEmailInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_textBody
        return
  end function

  recursive function BasicEmailInfo_jm_getEmailServerConfigurationInterface_0(this) result(jresult)
    class(BasicEmailInfo), target :: this
    class(EmailServerConfigurationInterface), pointer :: jresult
        jresult => this%f_emailServerConfigurationInterface
        return
  end function

  recursive subroutine BasicEmailInfo_jm_setEmailServerConfigurationInterface_1(this, j_emailServerConfigurationInterface)
    class(BasicEmailInfo), target :: this
    class(EmailServerConfigurationInterface), target, optional :: j_emailServerConfigurationInterface
        this%f_emailServerConfigurationInterface => j_emailServerConfigurationInterface
  end subroutine

  recursive function BasicEmailInfo_jm_toString_0(this) result(jresult)
    class(BasicEmailInfo), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(EmailServerConfigurationInterface), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp2 => this%jm_getEmailServerConfigurationInterface_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%jm_toString_0())
        jtemp3 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('Subject: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getSubject_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nText Body: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTextBody_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine BasicEmailInfo_jm_init_0(this)
    class(BasicEmailInfo), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module BasicEmailInfo_m

