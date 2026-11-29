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
! package org.allbinary.logic.system.security.licensing
module MobileClientInformation_m
  use JR_m
  use StringMaker_m
  use RegistrationConfiguration_m
  use CommonSeps_m
  use CommonStrings_m
  use ABHashtable_m
  use Integer_m
  use AbeClientInformation_m
  use PartnerIdentifierFileUtil_m
  implicit none

  type, extends(AbeClientInformation) :: MobileClientInformation
  contains
    procedure :: jm_toHashtable_0 => MobileClientInformation_jm_toHashtable_0
  end type

  character(len=:), allocatable, save :: MobileClientInformation_jcell_DESC
  logical, save :: MobileClientInformation_jset_DESC = .false.
  character(len=:), allocatable, save :: MobileClientInformation_jcell_ANDROID_DESC
  logical, save :: MobileClientInformation_jset_ANDROID_DESC = .false.

contains

  function MobileClientInformation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MobileClientInformation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MobileClientInformation)
      jresult => object
    end select
  end function

  function MobileClientInformation_jstatic_DESC() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MobileClientInformation_jset_DESC) then
      MobileClientInformation_jset_DESC = .true.
      MobileClientInformation_jcell_DESC = 'Mobile'
    end if
    jresult = MobileClientInformation_jcell_DESC
  end function

  subroutine MobileClientInformation_jsetstatic_DESC(jvalue)
    character(len=*), intent(in) :: jvalue
    MobileClientInformation_jset_DESC = .true.
    MobileClientInformation_jcell_DESC = jvalue
  end subroutine

  function MobileClientInformation_jstatic_ANDROID_DESC() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MobileClientInformation_jset_ANDROID_DESC) then
      MobileClientInformation_jset_ANDROID_DESC = .true.
      MobileClientInformation_jcell_ANDROID_DESC = ('Android' // MobileClientInformation_jstatic_DESC())
    end if
    jresult = MobileClientInformation_jcell_ANDROID_DESC
  end function

  subroutine MobileClientInformation_jsetstatic_ANDROID_DESC(jvalue)
    character(len=*), intent(in) :: jvalue
    MobileClientInformation_jset_ANDROID_DESC = .true.
    MobileClientInformation_jcell_ANDROID_DESC = jvalue
  end subroutine

  recursive function MobileClientInformation_jnew_4(j_name, j_version, j_specialName, j_shortName) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_version
    character(len=*), intent(in) :: j_specialName
    character(len=*), intent(in) :: j_shortName
    class(MobileClientInformation), pointer :: this
    character(len=:), allocatable :: j_string
    character(len=:), allocatable :: j_number
    class(CommonStrings), pointer :: j_commonStrings
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    class(PartnerIdentifierFileUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MobileClientInformation'
        jtemp5 => CommonSeps_jm_getInstance_0()
        jtemp4 => StringMaker_jnew_0()
        jtemp6 => PartnerIdentifierFileUtil_jm_getInstance_0()
        jtemp3 => jtemp4%jm_append_1(j_specialName)
        jtemp2 => jtemp3%jm_append_1(jtemp5%f_SPACE)
        jtemp1 => jtemp2%jm_append_1(jtemp6%jm_get_0())
        continue ! super()
        j_string = this%jm_getSpecialName_0()
        j_number = JR_substring(j_string, (len(j_string) - 1))
        if ((.not. associated(Integer_jm_getInteger_1(j_number)))) then
            call this%jm_setHardSale_1(.false.)
        end if
        j_commonStrings => CommonStrings_jm_getInstance_0()
        if (this%jm_isHardSale_0()) then
            call this%f_logUtil%jm_putF_3('Use Hard Coded Selling', this, j_commonStrings%f_CONSTRUCTOR)
        else
            call this%f_logUtil%jm_putF_3('Don''t Use Hard Coded Selling', this, j_commonStrings%f_CONSTRUCTOR)
        end if
  end function

  recursive function MobileClientInformation_jm_toHashtable_0(this) result(jresult)
    class(MobileClientInformation), target :: this
    class(ABHashtable), pointer :: jresult
    class(ABHashtable), pointer :: j_hashtable
    class(RegistrationConfiguration), pointer :: j_registrationConfiguration
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashtable => this%AbeClientInformation%jm_toHashtable_0()
        j_registrationConfiguration => RegistrationConfiguration_jm_getInstance_0()
        jdiscardRef => j_hashtable%jm_put_2(j_registrationConfiguration%f_NAME, j_registrationConfiguration%jm_getRegistrationCode_0())
        jresult => j_hashtable
        return
  end function
end module MobileClientInformation_m

function MobileClientInformation_jnew_4_jext(p1, p2, p3, p4) result(this)
  use MobileClientInformation_m, only: JObject, MobileClientInformation_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => MobileClientInformation_jnew_4(p1, p2, p3, p4)
end function

