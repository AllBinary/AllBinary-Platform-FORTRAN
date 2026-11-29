! Generated Code Do Not Modify
! package org.allbinary.logic.control.crypt.file
module CryptFileWriter_m
  use JR_m
  use AbPath_m
  use Document_m
  implicit none

  type, extends(JObject) :: CryptFileWriter
  contains
    procedure :: jm_write_2 => CryptFileWriter_jm_write_2
  end type


contains

  function CryptFileWriter_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CryptFileWriter), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CryptFileWriter)
      jresult => object
    end select
  end function

  recursive function CryptFileWriter_jnew_2(j_decryptedExtension, j_encryptedExtension) result(this)
    character(len=*), intent(in) :: j_decryptedExtension
    character(len=*), intent(in) :: j_encryptedExtension
    class(CryptFileWriter), pointer :: this
    allocate(this)
    this%jclass = 'CryptFileWriter'
        continue
  end function

  recursive subroutine CryptFileWriter_jm_write_2(this, j_fileAbPath, j_document)
    class(CryptFileWriter), target :: this
    class(AbPath), target, optional :: j_fileAbPath
    class(Document), target, optional :: j_document
    continue
  end subroutine
end module CryptFileWriter_m

