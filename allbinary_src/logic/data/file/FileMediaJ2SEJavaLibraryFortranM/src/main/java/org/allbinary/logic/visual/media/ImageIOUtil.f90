! Generated Code Do Not Modify
! package org.allbinary.logic.visual.media
module ImageIOUtil_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use AbFile_m
  use AbFileNativeUtil_m
  implicit none

  type, extends(JObject) :: ImageIOUtil
  end type


contains

  function ImageIOUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageIOUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageIOUtil)
      jresult => object
    end select
  end function

  function ImageIOUtil_jnew_0() result(this)
    class(ImageIOUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageIOUtil'
  end function

  recursive function ImageIOUtil_jm_read_1(j_file) result(jresult)
    class(AbFile), target, optional :: j_file
    class(BufferedImage), pointer :: jresult
        jresult => ImageIO_jm_read_1(AbFileNativeUtil_jm_get_1(j_file))
        return
  end function

  recursive function ImageIOUtil_jm_write_3(j_renderedImage, j_name, j_file) result(jresult)
    class(RenderedImage), target, optional :: j_renderedImage
    character(len=*), intent(in) :: j_name
    class(AbFile), target, optional :: j_file
    logical :: jresult
        jresult = ImageIO_jm_write_3(j_renderedImage, j_name, AbFileNativeUtil_jm_get_1(j_file))
        return
  end function
end module ImageIOUtil_m

