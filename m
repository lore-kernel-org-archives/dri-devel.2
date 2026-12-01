Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833A9606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=M+HleBXw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F29FB10E3AD;
	Tue,  1 Dec 2026 11:22:13 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB1E10E16D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 11:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796124125;
 bh=tINdENL/e8S1zxmrliEqD0H4Ab36IYfq9EomIEAlvS8=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=M+HleBXwiuBBY6i7+TNpL2RO9uV/WyDDZM1Pf3cQ1AFM5t8u11nb5Kcvd5GwUNNb3
 jAw/7bF42F8qY1gZAhaJ++YemKevN3ZGDfv/7xK1JvswBE4G9mos7j9THz2fH+bYkf
 ZK6L50OfDALkQaFclJFgWAtxeqv4Sf+hBSvP5VMw1AZDkYC8c5bhpV6R9agAjJ15R7
 yWhMhpDujqHxX/Hmp/e33x6XyxI1SqyfWUgkgceB9lhHy3/sT4siECqDCgKhV9DstA
 fmfKLLCnndf6Nk7b2nOqc1uHxR8TQFKAiM/o23uwQsOnZrRkZjjgtRKEMSo+srQS2C
 +ZoYKWJKSfdyQ==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 53A7E17E0564;
 Tue, 01 Dec 2026 12:22:04 +0100 (CET)
Date: Tue, 1 Dec 2026 12:21:57 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Ketil Johnsen <ketil.johnsen@arm.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand
 <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Daniel Almeida
 <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v5 11/13] drm/panthor: Support FW init of protm
Message-ID: <20261201122157.49f72e97@fedora1.home>
In-Reply-To: <20261116112601.3483649-12-ketil.johnsen@arm.com>
References: <20261116112601.3483649-1-ketil.johnsen@arm.com>
 <20261116112601.3483649-12-ketil.johnsen@arm.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 12:25:59 +0100
Ketil Johnsen <ketil.johnsen@arm.com> wrote:

> From: Boris Brezillon <boris.brezillon@collabora.com>
> 
> The Mali GPU FW needs some protected memory when executing in protected
> mode. This FW memory section is assigned a VA during device init.
> A user space process with the needed privileges (CAP_SYS_MODULE) must
> provide a suitable memory buffer before the Mali GPU is capable of
> executing in protected mode.
> 
> Adds user query of FW protm state, min FW section size and min protm
> suspend buffer size.
> Adds user initiated init of FW protm section.
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> Co-developed-by: Ketil Johnsen <ketil.johnsen@arm.com>
> Signed-off-by: Ketil Johnsen <ketil.johnsen@arm.com>
> 
> ---
> 
> v5:
> - Ditched the lockless approach, now using a simpler mutex.
> - Handle potential races reported by Sashiko.
> - Do not write to protected FW section memory (during GPU reset).
> - No longer mix guard() and goto error handling in panthor_fw_protm_init()
> 
> v4:
> - First version of this change as a separate commit
> ---
>  drivers/gpu/drm/panthor/panthor_drv.c |  21 +++-
>  drivers/gpu/drm/panthor/panthor_fw.c  | 146 ++++++++++++++++++++++++--
>  drivers/gpu/drm/panthor/panthor_fw.h  |   5 +
>  include/uapi/drm/panthor_drm.h        |  75 +++++++++++++
>  4 files changed, 238 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index 7edb8d329a705..ffea1eef134f5 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -177,11 +177,13 @@ panthor_get_uobj_array(const struct drm_panthor_obj_array *in, u32 min_stride,
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_mmu_info, page_size_bitmap), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_timestamp_info, current_timestamp), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_group_priorities_info, pad), \
> +		 PANTHOR_UOBJ_DECL(struct drm_panthor_protm_info, pad), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_sync_op, timeline_value), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_queue_submit, syncs), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_queue_create, ringbuf_size), \
>  		 PANTHOR_UOBJ_DECL(struct drm_panthor_vm_bind_op, syncs), \
> -		 PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size))
> +		 PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size), \
> +		 PANTHOR_UOBJ_DECL(struct drm_panthor_protm_init, pad))
>  
>  /**
>   * PANTHOR_UOBJ_SET() - Copy a kernel object to a user object.
> @@ -934,6 +936,8 @@ static int panthor_ioctl_dev_query(struct drm_device *ddev, void *data, struct d
>  	struct drm_panthor_dev_query *args = data;
>  	struct drm_panthor_timestamp_info timestamp_info;
>  	struct drm_panthor_group_priorities_info priorities_info;
> +	struct drm_panthor_protm_info protm_info;
> +
>  	int ret;
>  
>  	if (!args->pointer) {
> @@ -958,6 +962,10 @@ static int panthor_ioctl_dev_query(struct drm_device *ddev, void *data, struct d
>  			args->size = sizeof(ptdev->mmu_info);
>  			return 0;
>  
> +		case DRM_PANTHOR_DEV_QUERY_PROTM_INFO:
> +			args->size = sizeof(protm_info);
> +			return 0;
> +
>  		default:
>  			return -EINVAL;
>  		}
> @@ -991,6 +999,10 @@ static int panthor_ioctl_dev_query(struct drm_device *ddev, void *data, struct d
>  	case DRM_PANTHOR_DEV_QUERY_MMU_INFO:
>  		return PANTHOR_UOBJ_SET(args->pointer, args->size, ptdev->mmu_info);
>  
> +	case DRM_PANTHOR_DEV_QUERY_PROTM_INFO:
> +		panthor_fw_query_protm_info(file, &protm_info);
> +		return PANTHOR_UOBJ_SET(args->pointer, args->size, protm_info);
> +
>  	default:
>  		return -EINVAL;
>  	}
> @@ -1584,6 +1596,12 @@ static int panthor_ioctl_bo_query_info(struct drm_device *ddev, void *data,
>  	return 0;
>  }
>  
> +static int panthor_ioctl_protm_init(struct drm_device *ddev, void *data,
> +				    struct drm_file *file)
> +{
> +	return panthor_fw_protm_init(file, data);
> +}
> +
>  static int
>  panthor_open(struct drm_device *ddev, struct drm_file *file)
>  {
> @@ -1660,6 +1678,7 @@ static const struct drm_ioctl_desc panthor_drm_driver_ioctls[] = {
>  	PANTHOR_IOCTL(SET_USER_MMIO_OFFSET, set_user_mmio_offset, DRM_RENDER_ALLOW),
>  	PANTHOR_IOCTL(BO_SYNC, bo_sync, DRM_RENDER_ALLOW),
>  	PANTHOR_IOCTL(BO_QUERY_INFO, bo_query_info, DRM_RENDER_ALLOW),
> +	PANTHOR_IOCTL(PROTM_INIT, protm_init, DRM_RENDER_ALLOW),
>  };
>  
>  static int panthor_mmap(struct file *filp, struct vm_area_struct *vma)
> diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
> index b565b362f401f..af86b1844ead8 100644
> --- a/drivers/gpu/drm/panthor/panthor_fw.c
> +++ b/drivers/gpu/drm/panthor/panthor_fw.c
> @@ -13,8 +13,10 @@
>  #include <linux/mutex.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/capability.h>
>  
>  #include <drm/drm_drv.h>
> +#include <drm/drm_file.h>
>  #include <drm/drm_managed.h>
>  #include <drm/drm_print.h>
>  
> @@ -267,6 +269,18 @@ struct panthor_fw {
>  		struct delayed_work ping_work;
>  	} watchdog;
>  

	/** protm: Protected mode related fields. */

otherwise sphinxdoc complains.

> +	struct  {
> +		/** @protm.init_lock: Used to serialize protm initialization. */
> +		struct mutex init_lock;
> +
> +		/** @protm.inited: set to true when protm.section is initialized */
> +		bool inited;

		bool initialized;

But also, do we really need this field, can't it be inferred from
protm::section::mem != NULL?

> +
> +		/** @protm.section: The protected mode section. */
> +		struct panthor_fw_section *section;
> +

nit: Drop the extra blank line.

> +	} protm;
> +
>  	/**
>  	 * @req_waitqueue: FW request waitqueue.
>  	 *
> @@ -460,7 +474,7 @@ static int panthor_fw_binary_sub_iter_init(struct panthor_device *ptdev,
>  static void panthor_fw_init_section_mem(struct panthor_device *ptdev,
>  					struct panthor_fw_section *section)
>  {
> -	bool was_mapped = !!section->mem->kmap;
> +	bool was_mapped;
>  	struct sg_table *sgt;
>  	int ret;
>  
> @@ -468,6 +482,14 @@ static void panthor_fw_init_section_mem(struct panthor_device *ptdev,
>  	    !(section->flags & CSF_FW_BINARY_IFACE_ENTRY_ZERO))
>  		return;
>  
> +	if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_PROT)
> +		return;
> +
> +	if (!section->mem)
> +		return;
> +
> +	was_mapped = !!section->mem->kmap;
> +
>  	ret = panthor_kernel_bo_vmap(section->mem);
>  	if (drm_WARN_ON(&ptdev->base, ret))
>  		return;
> @@ -637,12 +659,6 @@ static int panthor_fw_load_section_entry(struct panthor_device *ptdev,
>  		return -EINVAL;
>  	}
>  
> -	if (hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_PROT) {
> -		drm_warn(&ptdev->base,
> -			 "Firmware protected mode entry is not supported, ignoring");
> -		return 0;
> -	}
> -
>  	if (hdr.va.start == CSF_MCU_SHARED_REGION_START &&
>  	    !(hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_SHARED)) {
>  		drm_err(&ptdev->base,
> @@ -694,7 +710,22 @@ static int panthor_fw_load_section_entry(struct panthor_device *ptdev,
>  	section->size = section_size;
>  	section->va = hdr.va.start;
>  
> -	if (section_size) {
> +	if (hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_PROT) {
> +		guard(mutex)(&ptdev->fw->protm.init_lock);
> +
> +		if (ptdev->fw->protm.section) {
> +			drm_err(&ptdev->base,
> +				"Only one protected section supported\n");
> +			return -EINVAL;
> +		}
> +
> +		ptdev->fw->protm.section = section;
> +	}
> +
> +	/* Defer the section->mem creation if this is a protected entry.
> +	 * This will be populated when DRM_IOCTL_PANTHOR_PROTM_INIT is called.
> +	 */
> +	if (section->size && !(hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_PROT)) {
>  		u32 vm_map_flags = section_vm_map_flags(section);
>  
>  		section->mem = panthor_kernel_bo_create(
> @@ -1610,6 +1641,101 @@ int panthor_fw_protm_exit(struct panthor_device *ptdev, u32 timeout_ms)
>  	return panthor_fw_protm_exit_wait(ptdev, timeout_ms);
>  }
>  
> +int panthor_fw_protm_init(struct drm_file *file,
> +			  struct drm_panthor_protm_init *args)
> +{
> +	struct panthor_file *pfile = file->driver_priv;
> +	struct panthor_device *ptdev = pfile->ptdev;
> +	ssize_t vm_pgsz = panthor_vm_page_size(ptdev->fw->vm);
> +	struct panthor_fw_section *protm_section;
> +	struct panthor_kernel_bo *mem;
> +	struct drm_gem_object *obj;
> +	u32 vm_map_flags;
> +	int cookie, ret = 0;
> +
> +	if (!capable(CAP_SYS_MODULE))
> +		return -EPERM;
> +
> +	if (args->pad)
> +		return -EINVAL;
> +
> +	mutex_lock(&ptdev->fw->protm.init_lock);

	guard(mutex)(&ptdev->fw->protm.init_lock);

and you can kill the out_unlock label.

> +
> +	protm_section = ptdev->fw->protm.section;
> +
> +	if (!protm_section || !protm_section->size) {
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +
> +	if (ptdev->fw->protm.inited)
> +		goto out_unlock;
> +
> +	if (!drm_dev_enter(&ptdev->base, &cookie)) {
> +		ret = -ENODEV;
> +		goto out_unlock;
> +	}
> +
> +	obj = drm_gem_object_lookup(file,
> +				    args->fw_protected_sections_bo_handle);
> +	if (!obj) {
> +		ret = -ENOENT;
> +		goto out_dev_exit;
> +	}
> +
> +	if (obj->size < ALIGN(ptdev->fw->protm.section->size, vm_pgsz)) {
> +		ret = -EINVAL;
> +		goto out_gem_put;
> +	}
> +
> +	vm_map_flags = section_vm_map_flags(protm_section);
> +
> +	mem = panthor_kernel_bo_create_from_gem(
> +		ptdev, panthor_fw_vm(ptdev), to_panthor_bo(obj), vm_map_flags,
> +		protm_section->va, protm_section->size);
> +	if (IS_ERR(mem)) {
> +		ret = PTR_ERR(mem);
> +		goto out_gem_put;
> +	}
> +
> +	protm_section->mem = mem;
> +
> +	ptdev->fw->protm.inited = true;
> +
> +out_gem_put:
> +	drm_gem_object_put(obj);
> +
> +out_dev_exit:
> +	drm_dev_exit(cookie);
> +
> +out_unlock:
> +	mutex_unlock(&ptdev->fw->protm.init_lock);
> +
> +	return ret;
> +}
> +
> +bool panthor_fw_protm_is_inited(struct panthor_device *ptdev)
> +{
> +	guard(mutex)(&ptdev->fw->protm.init_lock);
> +	return ptdev->fw->protm.inited;
> +}
> +
> +void panthor_fw_query_protm_info(struct drm_file *file,
> +				 struct drm_panthor_protm_info *arg)
> +{
> +	struct panthor_file *pfile = file->driver_priv;
> +	struct panthor_device *ptdev = pfile->ptdev;
> +	ssize_t vm_pgsz = panthor_vm_page_size(ptdev->fw->vm);
> +
> +	guard(mutex)(&ptdev->fw->protm.init_lock);

	if (!ptdev->fw->protm.section) {
		*args = (struct drm_panthor_protm_info){};
		return;
	}

or you might end up with a NULL deref if the FW doesn't expose a protm section.
I know it's not supposed to happen, but the FW parsing logic let it through,
so we either have to deal with it here, or fail the FW load early on when
the protm section is missing.

> +
> +	memset(arg, 0, sizeof(*arg));
> +	arg->state = ptdev->fw->protm.inited ? DRM_PANTHOR_PROTM_INITIALIZED : 0;
> +	arg->group_protected_suspend_buf_size = ptdev->fw->protm_suspend_size;
> +	arg->fw_protected_sections_size =  ALIGN(ptdev->fw->protm.section->size,
> +						 vm_pgsz);

	*args = (struct drm_panthor_protm_info) {
		.state = ptdev->fw->protm.section->mem ? DRM_PANTHOR_PROTM_INITIALIZED : 0,
		.group_protected_suspend_buf_size = ptdev->fw->protm_suspend_size,
		.fw_protected_sections_size =  ALIGN(ptdev->fw->protm.section->size, vm_pgsz),
	};

> +}
> +

