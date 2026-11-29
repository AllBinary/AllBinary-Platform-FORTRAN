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
! package org.allbinary.bundle.logic.system.loader
module CryptService_m
  use JR_m
  use ByteArrayInputStream_m
  use InputStream_m
  use Globals_m
  use URLGLOBALS_m
  use BasicTextJDialog_m
  use ExitCloseListener_m
  use LogUtil_m
  use AbCryptUtil_m
  use AbKeys_m
  use AbeClientInformationInterface_m
  use AbeLicenseInterface_m
  use AbeLicenseInterfaceFactory_m
  use AbeNoLicense_m
  use LicensingException_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: CryptService
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbCryptUtil), pointer :: f_abCryptUtil => null()
  contains
    procedure :: jm_getDecryptedInputStream_3 => CryptService_jm_getDecryptedInputStream_3
    procedure :: jm_showLicenseDialog_2 => CryptService_jm_showLicenseDialog_2
  end type


contains

  function CryptService_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CryptService), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CryptService)
      jresult => object
    end select
  end function

  recursive function CryptService_jnew_0() result(this)
    class(CryptService), pointer :: this
    class(Globals), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CryptService'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_abCryptUtil => AbCryptUtil_jm_getInstance_0()
        jtemp2 = JR_className(this)
        jtemp1 => Globals_jm_getInstance_0()
        call jtemp1%jm_init_2(jtemp2%jm_getClassLoader_0(), './')
        call this%f_logUtil%jm_putF_3(('Set Globals: ' // URLGLOBALS_jm_getWebappPath_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function CryptService_jm_getDecryptedInputStream_3(this, j_abeClientInformation, j_name, j_inputStream) result(jresult)
    class(CryptService), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_name
    class(InputStream), target, optional :: j_inputStream
    class(InputStream), pointer :: jresult
    character(len=:), allocatable :: j_key
    integer(4), allocatable :: j_decrypted(:)
    class(AbKeys), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => AbKeys_jm_getInstance_0()
            j_key = jtemp3%jm_getKey_2(j_abeClientInformation, j_name)
            j_decrypted = this%f_abCryptUtil%jm_decrypt_2(j_inputStream, j_key)
            jresult => ByteArrayInputStream_jnew_1(j_decrypted)
            return
        jresult => null()
        return
  end function

  recursive subroutine CryptService_jm_showLicenseDialog_2(this, j_abeClientInformation, j_e)
    class(CryptService), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(JObject), target, optional :: j_e
    class(BasicTextJDialog), pointer :: j_basicTextJDialog
    class(AbeLicenseInterface), pointer :: j_abeLicenseInterface
    class(AbeLicenseInterfaceFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_put_4(this%f_commonStrings%f_EXCEPTION, this, this%f_commonStrings%f_INIT, j_e)
            j_basicTextJDialog => BasicTextJDialog_jnew_1(j_e%jm_getMessage_0())
            continue ! try
                jtemp4 => AbeLicenseInterfaceFactory_jm_getInstance_0()
                j_abeLicenseInterface => jtemp4%jm_getLicenseInstance_1(j_abeClientInformation)
                if ((.not. JR_same(j_abeLicenseInterface, AbeNoLicense_jm_getInstance_0()))) then
                    if (j_abeLicenseInterface%jm_isValid_0()) then
                        call j_basicTextJDialog%jm_setText_1('Subscription Invalid')
                    end if
                end if
            call j_basicTextJDialog%jm_addCloseListener_1(ExitCloseListener_jnew_0())
            call j_basicTextJDialog%jm_setVisible_1(.true.)
  end subroutine
end module CryptService_m

