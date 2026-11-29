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
! package org.allbinary.logic.system.security.crypt.jcehelper
module AbBasicCrypt_m
  use JR_m
  use Provider_m
  use Security_m
  use KeySpec_m
  use Cipher_m
  use SecretKey_m
  use SecretKeyFactory_m
  use CryptInterface_m
  use PreLogUtil_m
  use CommonStrings_m
  use SunJCE_m
  use KeySpecFactory_m
  implicit none

  type, extends(CryptInterface) :: AbBasicCrypt
    class(Cipher), pointer :: f_cipher => null()
    class(SecretKey), pointer :: f_secretKey => null()
    character(len=:), allocatable :: f_algorithm
    integer(4), allocatable :: f_key(:)
  contains
    procedure :: jm_init_0 => AbBasicCrypt_jm_init_0
    procedure :: jm_encrypt_1 => AbBasicCrypt_jm_encrypt_1
    procedure :: jm_decrypt_1 => AbBasicCrypt_jm_decrypt_1
  end type


contains

  function AbBasicCrypt_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbBasicCrypt), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbBasicCrypt)
      jresult => object
    end select
  end function

  recursive function AbBasicCrypt_jnew_2(j_algorithm, j_key) result(this)
    character(len=*), intent(in) :: j_algorithm
    character(len=*), intent(in) :: j_key
    class(AbBasicCrypt), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AbBasicCrypt'
    this%f_algorithm = ''
    
    
    
    
        continue ! try
            this%f_algorithm = j_algorithm
            this%f_key = JR_getBytes(j_key)
            call this%jm_init_0()
  end function

  recursive subroutine AbBasicCrypt_jm_init_0(this)
    class(AbBasicCrypt), target :: this
    class(Provider), pointer :: j_sunJce
    class(KeySpec), pointer :: j_keySpec
    class(SecretKeyFactory), pointer :: j_keyFactory
    class(CommonStrings), pointer :: j_commonStrings
    class(KeySpecFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_sunJce => SunJCE_jnew_0()
            call Security_jm_addProvider_1(j_sunJce)
            jtemp1 => KeySpecFactory_jm_getInstance_0()
            j_keySpec => jtemp1%jm_getInstance_2(this%f_algorithm, this%f_key)
            j_keyFactory => SecretKeyFactory_jm_getInstance_1(this%f_algorithm)
            this%f_secretKey => j_keyFactory%jm_generateSecret_1(j_keySpec)
            this%f_cipher => Cipher_jm_getInstance_1(this%f_algorithm)
  end subroutine

  recursive function AbBasicCrypt_jm_encrypt_1(this, j_array) result(jresult)
    class(AbBasicCrypt), target :: this
    integer(4) :: j_array(:)
    integer(4), allocatable :: jresult(:)
    integer(4), allocatable :: j_ivArray(:)
    integer(4), allocatable :: j_encrypted(:)
    integer(4), allocatable :: j_result(:)
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_cipher%jm_init_2(Cipher_jstatic_ENCRYPT_MODE(), this%f_secretKey)
            j_ivArray = this%f_secretKey%jm_getEncoded_0()
            j_encrypted = this%f_cipher%jm_doFinal_1(j_array)
            j_result = JR_newIntArray((size(j_ivArray, 1) + size(j_encrypted, 1)))
            call PreLogUtil_jm_put_3(('ivArray Length: ' // JR_intString(size(j_ivArray, 1))), this, 'encrypt')
            j_index = 0
            do while ((j_index < size(j_ivArray, 1)))
                j_result((j_index) + 1) = j_ivArray((j_index) + 1)
                j_index = j_index + 1
            end do
            j_index = 0
            do while ((j_index < size(j_encrypted, 1)))
                j_result(((j_index + size(j_ivArray, 1))) + 1) = j_encrypted((j_index) + 1)
                j_index = j_index + 1
            end do
            jresult = j_result
            return
  end function

  recursive function AbBasicCrypt_jm_decrypt_1(this, j_array) result(jresult)
    class(AbBasicCrypt), target :: this
    integer(4) :: j_array(:)
    integer(4), allocatable :: jresult(:)
    integer(4), allocatable :: j_ivArray(:)
    integer(4) :: j_index
    integer(4), allocatable :: j_result(:)
    integer(4), allocatable :: j_decrypted(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_cipher%jm_init_2(Cipher_jstatic_DECRYPT_MODE(), this%f_secretKey)
            j_ivArray = JR_newIntArray(8)
            j_index = 0
            do while ((j_index < 8))
                j_ivArray((j_index) + 1) = j_array((j_index) + 1)
                j_index = j_index + 1
            end do
            call PreLogUtil_jm_put_3(('ivArray Length: ' // JR_intString(size(j_ivArray, 1))), this, 'encrypt')
            j_result = JR_newIntArray((size(j_array, 1) - size(j_ivArray, 1)))
            j_index = size(j_ivArray, 1)
            do while ((j_index < size(j_array, 1)))
                j_result(((j_index - size(j_ivArray, 1))) + 1) = j_array((j_index) + 1)
                j_index = j_index + 1
            end do
            j_decrypted = this%f_cipher%jm_doFinal_1(j_result)
            jresult = j_result
            return
  end function
end module AbBasicCrypt_m

