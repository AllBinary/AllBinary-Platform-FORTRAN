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
! package org.allbinary.logic.io.file.zip
module ZipFileUtil_m
  use JR_m
  use ZipEntry_m
  use ZipInputStream_m
  use ZipOutputStream_m
  use LogUtil_m
  use AbDataOutputStream_m
  use AbFileInputStream_m
  use AbFileOutputStream_m
  use DataOutputStreamFactory_m
  use StreamUtil_m
  use AbFile_m
  use FileUtil_m
  use StringMaker_m
  use CommonStrings_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: ZipFileUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_create_2 => ZipFileUtil_jm_create_2
    procedure :: jm_unzip_3 => ZipFileUtil_jm_unzip_3
  end type

  class(ZipFileUtil), pointer, save :: ZipFileUtil_jcell_instance => null()
  logical, save :: ZipFileUtil_jset_instance = .false.

contains

  function ZipFileUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ZipFileUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ZipFileUtil)
      jresult => object
    end select
  end function

  function ZipFileUtil_jstatic_instance() result(jresult)
    class(ZipFileUtil), pointer :: jresult
    if (.not. ZipFileUtil_jset_instance) then
      ZipFileUtil_jset_instance = .true.
      ZipFileUtil_jcell_instance => ZipFileUtil_jnew_0()
    end if
    jresult => ZipFileUtil_jcell_instance
  end function

  subroutine ZipFileUtil_jsetstatic_instance(jvalue)
    class(ZipFileUtil), target, optional :: jvalue
    ZipFileUtil_jset_instance = .true.
    if (present(jvalue)) then
      ZipFileUtil_jcell_instance => jvalue
    else
      ZipFileUtil_jcell_instance => null()
    end if
  end subroutine

  function ZipFileUtil_jnew_0() result(this)
    class(ZipFileUtil), pointer :: this
    allocate(this)
    this%jclass = 'ZipFileUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function ZipFileUtil_jm_getInstance_0() result(jresult)
    class(ZipFileUtil), pointer :: jresult
        jresult => ZipFileUtil_jstatic_instance()
        return
  end function

  recursive subroutine ZipFileUtil_jm_create_2(this, j_outFilename, j_fileBasicArrayList)
    class(ZipFileUtil), target :: this
    character(len=*), intent(in) :: j_outFilename
    class(BasicArrayList), target, optional :: j_fileBasicArrayList
    class(AbFile), pointer :: j_zipFile
    class(ZipOutputStream), pointer :: j_outputStream
    class(StreamUtil), pointer :: j_streamUtil
    class(StringMaker), pointer :: j_stringBuffer
    integer(4), allocatable :: j_byteArray(:)
    class(AbFileInputStream), pointer :: j_fileInputStream
    integer(4) :: j_size
    integer(4) :: j_current
    class(AbFile), pointer :: j_file
    integer(4) :: j_i
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_zipFile => AbFile_jm_createAbFile_1(j_outFilename)
            if (j_zipFile%jm_exists_0()) then
                jdiscardBoolean = j_zipFile%jm_delete_0()
            end if
            jdiscardBoolean = j_zipFile%jm_createNewFile_0()
            j_outputStream => ZipOutputStream_jnew_1(AbFileOutputStream_jm_createFromAbFile_1(j_zipFile))
            j_streamUtil => StreamUtil_jm_getInstance_0()
            j_stringBuffer => StringMaker_jnew_0()
            j_byteArray = JR_newIntArray(16384)
            continue
            j_size = j_fileBasicArrayList%jm_size_0()
            j_current = 0
            j_i = 0
            do while ((j_i < j_size))
                j_file => AbFile_jcast(j_fileBasicArrayList%jm_get_1(j_i))
                if (j_file%jm_isDirectory_0()) then
                    continue
                else if (j_file%jm_isFile_0()) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_current)
                    jdiscardRef => j_stringBuffer%jm_append_1(' Creating Zip File Entry: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_file%jm_getPath_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'create()')
                    continue ! try
                        j_fileInputStream => AbFileInputStream_jm_createFromAbFile_1(j_file)
                        call j_outputStream%jm_putNextEntry_1(ZipEntry_jnew_1(j_file%jm_getPath_0()))
                        jdiscardRef => j_streamUtil%jm_get_3(j_fileInputStream, j_outputStream, j_byteArray)
                        call j_outputStream%jm_closeEntry_0()
                        jdiscardBoolean = j_streamUtil%jm_close_1(j_fileInputStream)
                end if
                j_current = j_current + 1
                j_i = j_i + 1
            end do
            jdiscardBoolean = j_streamUtil%jm_close_1(j_outputStream)
  end subroutine

  recursive subroutine ZipFileUtil_jm_unzip_3(this, j_path, j_zipFile, j_fileName)
    class(ZipFileUtil), target :: this
    character(len=*), intent(in) :: j_path
    class(AbFile), target, optional :: j_zipFile
    character(len=*), intent(in) :: j_fileName
    integer(4), allocatable :: j_buffer(:)
    class(ZipInputStream), pointer :: j_inputStream
    class(ZipEntry), pointer :: j_zipEntry
    class(StringMaker), pointer :: j_stringBuffer
    class(FileUtil), pointer :: j_fileUtil
    character(len=:), allocatable :: j_entryName
    class(AbFile), pointer :: j_entryFile
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(StreamUtil), pointer :: jtemp1
    class(DataOutputStreamFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_buffer = JR_newIntArray(16384)
        j_inputStream => null()
        continue ! try
            j_inputStream => ZipInputStream_jnew_1(AbFileInputStream_jm_createFromAbFile_1(j_zipFile))
            continue
            j_stringBuffer => StringMaker_jnew_0()
            j_fileUtil => FileUtil_jm_getInstance_0()
            do while (associated((j_zipEntry => j_inputStream%jm_getNextEntry_0())))
                j_entryName = j_zipEntry%jm_getName_0()
                if (j_zipEntry%jm_isDirectory_0()) then
                    continue
                else
                    j_entryFile => AbFile_jm_createAbFile_1((j_path // j_entryName))
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('ZipEntry Name: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_entryName)
                    jdiscardRef => j_stringBuffer%jm_append_1(' isFile: ')
                    jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_entryFile%jm_isFile_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' isDirectory: ')
                    jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_entryFile%jm_isDirectory_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' getParent: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_entryFile%jm_getParent_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'unzip')
                    jtemp2 => DataOutputStreamFactory_jm_getInstance_0()
                    j_dataOutputStream => jtemp2%jm_getInstanceForAbFile_1(j_entryFile)
                    call j_fileUtil%jm_write_3(j_inputStream, j_dataOutputStream, j_buffer)
                end if
                call j_inputStream%jm_closeEntry_0()
            end do
            jtemp1 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp1%jm_close_1(j_inputStream)
  end subroutine
end module ZipFileUtil_m

