! 
! To change this license header, choose License Headers in Project Properties. 
! To change this template file, choose Tools | Templates 
! and open the template in the editor.  
! Generated Code Do Not Modify
! package org.allbinary.media.image
module ImagePersistanceUtil_m
  use JR_m
  use BufferedImage_m
  use File_m
  use IOException_m
  use Iterator_m
  use LogUtil_m
  use AbFileOutputStream_m
  use StreamUtil_m
  use AbFile_m
  use CommonStrings_m
  use PNGImageWriter_m
  implicit none

  type, extends(JObject) :: ImagePersistanceUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_saveWithBatik_2 => ImagePersistanceUtil_jm_saveWithBatik_2
    procedure :: jm_saveWithImageIO_2 => ImagePersistanceUtil_jm_saveWithImageIO_2
    procedure :: jm_saveWithImageIO_2b => ImagePersistanceUtil_jm_saveWithImageIO_2b
  end type

  class(ImagePersistanceUtil), pointer, save :: ImagePersistanceUtil_jcell_instance => null()
  logical, save :: ImagePersistanceUtil_jset_instance = .false.

contains

  function ImagePersistanceUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImagePersistanceUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImagePersistanceUtil)
      jresult => object
    end select
  end function

  function ImagePersistanceUtil_jstatic_instance() result(jresult)
    class(ImagePersistanceUtil), pointer :: jresult
    if (.not. ImagePersistanceUtil_jset_instance) then
      ImagePersistanceUtil_jset_instance = .true.
      ImagePersistanceUtil_jcell_instance => ImagePersistanceUtil_jnew_0()
    end if
    jresult => ImagePersistanceUtil_jcell_instance
  end function

  subroutine ImagePersistanceUtil_jsetstatic_instance(jvalue)
    class(ImagePersistanceUtil), target, optional :: jvalue
    ImagePersistanceUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImagePersistanceUtil_jcell_instance => jvalue
    else
      ImagePersistanceUtil_jcell_instance => null()
    end if
  end subroutine

  function ImagePersistanceUtil_jnew_0() result(this)
    class(ImagePersistanceUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImagePersistanceUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function ImagePersistanceUtil_jm_getInstance_0() result(jresult)
    class(ImagePersistanceUtil), pointer :: jresult
        jresult => ImagePersistanceUtil_jstatic_instance()
        return
  end function

  recursive subroutine ImagePersistanceUtil_jm_saveWithBatik_2(this, j_file, j_bufferedImage)
    class(ImagePersistanceUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(BufferedImage), target, optional :: j_bufferedImage
    class(PNGImageWriter), pointer :: j_batikPNGImageWriter
    class(AbFileOutputStream), pointer :: j_fileOutputStream
    class(StreamUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_batikPNGImageWriter => PNGImageWriter_jnew_0()
        j_fileOutputStream => AbFileOutputStream_jm_createFromAbFile_1(j_file)
        continue ! try
            call j_batikPNGImageWriter%jm_writeImage_2(j_bufferedImage, j_fileOutputStream)
            call j_fileOutputStream%jm_flush_0()
            jtemp1 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp1%jm_close_1(j_fileOutputStream)
        call this%f_logUtil%jm_putF_3(('Wrote Image: ' // j_file%jm_getAbsolutePath_0()), this, this%f_commonStrings%f_SAVE)
  end subroutine

  recursive subroutine ImagePersistanceUtil_jm_saveWithImageIO_2(this, j_filePath, j_bufferedImage)
    class(ImagePersistanceUtil), target :: this
    character(len=*), intent(in) :: j_filePath
    class(BufferedImage), target, optional :: j_bufferedImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_saveWithImageIO_2b(File_jnew_1(j_filePath), j_bufferedImage)
  end subroutine

  recursive subroutine ImagePersistanceUtil_jm_saveWithImageIO_2b(this, j_file, j_bufferedImage)
    class(ImagePersistanceUtil), target :: this
    class(File), target, optional :: j_file
    class(BufferedImage), target, optional :: j_bufferedImage
    class(ImageWriter), pointer :: j_writer
    class(ImageOutputStream), pointer :: j_ios
    class(Iterator), pointer :: j_iter
    class(ImageWriteParam), pointer :: j_iwp
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_writer => null()
        j_ios => null()
        continue ! try
            j_iter => ImageIO_jm_getImageWritersByFormatName_1('jpeg')
            if ((.not. j_iter%jm_hasNext_0())) then
                call this%f_logUtil%jm_putF_3('Unable to save image to jpeg file type.', this, this%f_commonStrings%f_SAVE)
                return
            end if
            j_writer => ImageWriter_jcast(j_iter%jm_next_0())
            j_ios => ImageIO_jm_createImageOutputStream_1(j_file)
            call j_writer%jm_setOutput_1(j_ios)
            j_iwp => j_writer%jm_getDefaultWriteParam_0()
            call j_iwp%jm_setCompressionMode_1(ImageWriteParam_jstatic_MODE_EXPLICIT())
            call j_iwp%jm_setCompressionQuality_1(0.95)
            call j_writer%jm_write_3(null(), IIOImage_jnew_3(j_bufferedImage, null(), null()), j_iwp)
            call this%f_logUtil%jm_putF_3(('Wrote Image: ' // j_file%jm_getAbsolutePath_0()), this, this%f_commonStrings%f_SAVE)
            continue ! try
                if (associated(j_ios)) then
                    call j_ios%jm_flush_0()
                    continue ! try
                        if (associated(j_ios)) then
                            call this%f_logUtil%jm_putF_3(j_ios%jm_toString_0(), j_ios, this%f_commonStrings%f_CLOSE)
                            call j_ios%jm_close_0()
                        end if
                end if
                if (associated(j_writer)) then
                    call j_writer%jm_dispose_0()
                end if
  end subroutine
end module ImagePersistanceUtil_m

