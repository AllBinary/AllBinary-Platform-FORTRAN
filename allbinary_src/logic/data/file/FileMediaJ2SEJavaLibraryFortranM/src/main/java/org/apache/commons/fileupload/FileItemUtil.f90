! Generated Code Do Not Modify
! package org.apache.commons.fileupload
module FileItemUtil_m
  use JR_m
  use ByteArrayOutputStream_m
  use InputStream_m
  use LogUtil_m
  use StreamUtil_m
  use AbFile_m
  use AbFileNativeUtil_m
  use StringMaker_m
  use FileItemStream_m
  use FileItem_m
  implicit none

  type, extends(JObject) :: FileItemUtil
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_DEFAULT_CHARSET
  contains
    procedure :: jm_getString_1 => FileItemUtil_jm_getString_1
    procedure :: jm_getString_1b => FileItemUtil_jm_getString_1b
    procedure :: jm_getBytes_1 => FileItemUtil_jm_getBytes_1
    procedure :: jm_write_2 => FileItemUtil_jm_write_2
  end type

  class(FileItemUtil), pointer, save :: FileItemUtil_jcell_instance => null()
  logical, save :: FileItemUtil_jset_instance = .false.

contains

  function FileItemUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileItemUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileItemUtil)
      jresult => object
    end select
  end function

  function FileItemUtil_jstatic_instance() result(jresult)
    class(FileItemUtil), pointer :: jresult
    if (.not. FileItemUtil_jset_instance) then
      FileItemUtil_jset_instance = .true.
      FileItemUtil_jcell_instance => FileItemUtil_jnew_0()
    end if
    jresult => FileItemUtil_jcell_instance
  end function

  subroutine FileItemUtil_jsetstatic_instance(jvalue)
    class(FileItemUtil), target, optional :: jvalue
    FileItemUtil_jset_instance = .true.
    if (present(jvalue)) then
      FileItemUtil_jcell_instance => jvalue
    else
      FileItemUtil_jcell_instance => null()
    end if
  end subroutine

  function FileItemUtil_jnew_0() result(this)
    class(FileItemUtil), pointer :: this
    allocate(this)
    this%jclass = 'FileItemUtil'
    this%f_DEFAULT_CHARSET = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_DEFAULT_CHARSET = 'ISO-8859-1'
  end function

  recursive function FileItemUtil_jm_getInstance_0() result(jresult)
    class(FileItemUtil), pointer :: jresult
        jresult => FileItemUtil_jstatic_instance()
        return
  end function

  recursive function FileItemUtil_jm_getString_1(this, j_byteArray) result(jresult)
    class(FileItemUtil), target :: this
    integer(4) :: j_byteArray(:)
    character(len=:), allocatable :: jresult
        jresult = JR_fromChars(j_byteArray, this%f_DEFAULT_CHARSET)
        return
  end function

  recursive function FileItemUtil_jm_getString_1b(this, j_fileItem) result(jresult)
    class(FileItemUtil), target :: this
    class(FileItemStream), target, optional :: j_fileItem
    character(len=:), allocatable :: jresult
        jresult = JR_fromChars(this%jm_getBytes_1(j_fileItem), this%f_DEFAULT_CHARSET)
        return
  end function

  recursive function FileItemUtil_jm_getBytes_1(this, j_fileItem) result(jresult)
    class(FileItemUtil), target :: this
    class(FileItemStream), target, optional :: j_fileItem
    integer(4), allocatable :: jresult(:)
    class(StreamUtil), pointer :: j_streamUtil
    class(InputStream), pointer :: j_inputStream
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_streamUtil => StreamUtil_jm_getInstance_0()
        j_inputStream => null()
        j_outputStream => null()
        continue ! try
            j_inputStream => j_fileItem%jm_openStream_0()
            j_outputStream => ByteArrayOutputStream_jnew_0()
            if (j_fileItem%jm_isFormField_0()) then
                call this%f_logUtil%jm_putF_3(('FileItemStream FieldName: ' // j_fileItem%jm_getFieldName_0()), this, 'write()')
            else
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Uploaded File FieldName: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getFieldName_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' name = ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getName_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'write()')
            end if
            j_outputStream => ByteArrayOutputStream_jcast(j_streamUtil%jm_get_3(j_inputStream, j_outputStream, JR_newIntArray(16384)))
            jresult = j_outputStream%jm_toByteArray_0()
            return
            jdiscardBoolean = j_streamUtil%jm_close_1(j_outputStream)
            jdiscardBoolean = j_streamUtil%jm_close_1(j_inputStream)
  end function

  recursive subroutine FileItemUtil_jm_write_2(this, j_fileItem, j_file)
    class(FileItemUtil), target :: this
    class(FileItem), target, optional :: j_fileItem
    class(AbFile), target, optional :: j_file
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_fileItem%jm_write_1(AbFileNativeUtil_jm_get_1(j_file))
  end subroutine
end module FileItemUtil_m

