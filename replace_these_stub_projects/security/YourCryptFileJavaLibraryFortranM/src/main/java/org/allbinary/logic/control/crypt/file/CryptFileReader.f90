! Generated Code Do Not Modify
! package org.allbinary.logic.control.crypt.file
module CryptFileReader_m
  use JR_m
  use InputStream_m
  use AbPath_m
  implicit none

  type, extends(JObject) :: CryptFileReader
  contains
    procedure :: jm_get_1 => CryptFileReader_jm_get_1
    procedure :: jm_getInputStream_1 => CryptFileReader_jm_getInputStream_1
  end type


contains

  function CryptFileReader_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CryptFileReader), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CryptFileReader)
      jresult => object
    end select
  end function

  recursive function CryptFileReader_jnew_2(j_decryptedExtension, j_encryptedExtension) result(this)
    character(len=*), intent(in) :: j_decryptedExtension
    character(len=*), intent(in) :: j_encryptedExtension
    class(CryptFileReader), pointer :: this
    allocate(this)
    this%jclass = 'CryptFileReader'
        continue
  end function

  recursive function CryptFileReader_jm_get_1(this, j_fileAbPath) result(jresult)
    class(CryptFileReader), target :: this
    class(AbPath), target, optional :: j_fileAbPath
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function CryptFileReader_jm_getInputStream_1(this, j_fileAbPath) result(jresult)
    class(CryptFileReader), target :: this
    class(AbPath), target, optional :: j_fileAbPath
    class(InputStream), pointer :: jresult
        jresult => null()
        return
  end function
end module CryptFileReader_m

