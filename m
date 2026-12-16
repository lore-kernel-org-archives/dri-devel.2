Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BE2606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cdirNHCI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22EBA10E142;
	Wed, 16 Dec 2026 18:44:35 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 4261510E142
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:44:29 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DA322143D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:44:25 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 53D6B3F628
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797446668; bh=TjS4IY5BfK5+9WHaCh6hJ8zrFZGMppWrW1UzBDOBByk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=cdirNHCIlNnxqZod7BbWr9NRcUSJd7676EJmF80w0x34lkr2Y/IhLs2299UHnXIBY
 xoXkKO+AkIcLQw82czu7t+6UtwE9EbJmRQ73lmIEqUU25P2ZEbaNw7cmaxs39KKnw9
 +i3djGdFwOU61XDyD8uWx8qeoICvXCsDVY12i0FE=
Date: Wed, 16 Dec 2026 18:44:11 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
 fugang.duan@cixtech.com, daniel.almeida@collabora.com,
 aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
 akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
 chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v5 2/5] drm/panthor: Support disabling system cache
 allocation
Message-ID: <ayLb-696Afqcw-Aw@e142607>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:32:23PM +0800, Cunyuan Liu wrote:
> On some SoCs, the display controller or other devices cannot access the
> system-level cache (SLC). When the GPU renders into buffers shared with
> these devices, GPU accesses must not allocate into the SLC, while still
> using the GPU L2 cache.
> 
> Add a sysc_alloc_disabled flag to struct panthor_soc_data. SYSC_ALLOC
> registers are available from GPU architecture 11.0.3 onwards; since this
> implementation configures them before L2 power-on in
> panthor_gpu_l2_power_on(), it currently supports architecture 11.0.3 to
> 13.x. When sysc_alloc_disabled is set, program all SYSC_ALLOC registers
> to NEVER_ALLOC for both reads and writes.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> ---
>  drivers/gpu/drm/panthor/panthor_device.h   |  6 +++++
>  drivers/gpu/drm/panthor/panthor_gpu.c      | 15 +++++++++++
>  drivers/gpu/drm/panthor/panthor_gpu_regs.h | 12 +++++++++
>  drivers/gpu/drm/panthor/panthor_hw.h       | 31 ++++++++++++++++++++++
>  4 files changed, 64 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
> index 562606be9093..ebe57d687ea6 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.h
> +++ b/drivers/gpu/drm/panthor/panthor_device.h
> @@ -50,6 +50,12 @@ struct panthor_soc_data {
>  
>  	/** @devfreq_disabled: True if devfreq is handled external to Panthor */
>  	bool devfreq_disabled;
> +
> +	/**
> +	 * @sysc_alloc_disabled: True if GPU accesses must not allocate into the
> +	 * system-level cache.
> +	 */
> +	bool sysc_alloc_disabled;

I have a small nit with the name here: compared to devfreq_disabled that reflects a state,
this is a flag that triggers an action. I would call it sysc_never_alloc.

>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
> index 2e1b00e86cde..ebd278665618 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> @@ -13,6 +13,7 @@
>  #include <linux/iopoll.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/wordpart.h>
>  
>  #include <drm/drm_drv.h>
>  #include <drm/drm_managed.h>
> @@ -64,6 +65,19 @@ static void panthor_gpu_coherency_set(struct panthor_device *ptdev)
>  		  ptdev->gpu_info.selected_coherency);
>  }
>  
> +static void panthor_gpu_sysc_alloc_set(struct panthor_device *ptdev)
> +{
> +	u32 val = REPEAT_BYTE_U32(GPU_SYSC_ALLOC_POLICY(GPU_SYSC_ALLOC_NEVER_ALLOC,
> +							GPU_SYSC_ALLOC_NEVER_ALLOC));
> +	unsigned int i;
> +
> +	if (!panthor_hw_sysc_alloc_disabled(ptdev))
> +		return;
> +
> +	for (i = 0; i < GPU_SYSC_ALLOC_COUNT; i++)
> +		gpu_write(ptdev->gpu->iomem, GPU_SYSC_ALLOC(i), val);
> +}
> +
>  static void panthor_gpu_l2_config_set(struct panthor_device *ptdev)
>  {
>  	struct panthor_gpu *gpu = ptdev->gpu;
> @@ -320,6 +334,7 @@ int panthor_gpu_l2_power_on(struct panthor_device *ptdev)
>  	/* Set the desired coherency mode and L2 config before the power up of L2 */
>  	panthor_gpu_coherency_set(ptdev);
>  	panthor_gpu_l2_config_set(ptdev);
> +	panthor_gpu_sysc_alloc_set(ptdev);
>  
>  	return panthor_gpu_power_on(ptdev, L2, 1, 20000);
>  }
> diff --git a/drivers/gpu/drm/panthor/panthor_gpu_regs.h b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
> index 60819c4ace42..f85a0b15fcc3 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu_regs.h
> +++ b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
> @@ -4,6 +4,9 @@
>  #ifndef __PANTHOR_GPU_REGS_H__
>  #define __PANTHOR_GPU_REGS_H__
>  
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +
>  #define GPU_ID						0x0
>  #define   GPU_ARCH_MAJOR(x)				((x) >> 28)
>  #define   GPU_ARCH_MINOR(x)				(((x) & GENMASK(27, 24)) >> 24)
> @@ -115,4 +118,13 @@
>  #define   GPU_COHERENCY_ACE				1
>  #define   GPU_COHERENCY_NONE				31
>  
> +#define GPU_SYSC_ALLOC(n)				(0x340 + ((n) * 4))
> +#define   GPU_SYSC_ALLOC_COUNT				8

Move this line before GPU_SYSC_ALLOC(n) and remove the extra spaces between #define and the name.

> +#define   GPU_SYSC_ALLOC_READ_POLICY			GENMASK(3, 0)
> +#define   GPU_SYSC_ALLOC_WRITE_POLICY			GENMASK(7, 4)
> +#define   GPU_SYSC_ALLOC_POLICY(read, write) \
> +	(FIELD_PREP(GPU_SYSC_ALLOC_READ_POLICY, (read)) | \
> +	 FIELD_PREP(GPU_SYSC_ALLOC_WRITE_POLICY, (write)))
> +#define   GPU_SYSC_ALLOC_NEVER_ALLOC			2
> +
>  #endif /* __PANTHOR_GPU_REGS_H__ */
> diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
> index 8d61a1099aa5..ae4b3d1d53c6 100644
> --- a/drivers/gpu/drm/panthor/panthor_hw.h
> +++ b/drivers/gpu/drm/panthor/panthor_hw.h
> @@ -4,6 +4,8 @@
>  #ifndef __PANTHOR_HW_H__
>  #define __PANTHOR_HW_H__
>  
> +#include <drm/drm_print.h>
> +

Drop this ...

>  #include "panthor_device.h"
>  #include "panthor_gpu_regs.h"
>  
> @@ -105,6 +107,35 @@ static inline bool panthor_hw_is_devfreq_disabled(struct panthor_device *ptdev)
>  	return data->devfreq_disabled;
>  }
>  
> +static inline bool panthor_hw_has_sysc_alloc(struct panthor_device *ptdev)
> +{
> +	const struct panthor_gpu_id *gpu_id = &ptdev->gpu_id;
> +
> +	/*
> +	 * SYSC_ALLOC is available from arch 11.0.3 onwards, and is currently
> +	 * only programmed by panthor_gpu_l2_power_on() (arch < 14).
> +	 */
> +	return (gpu_id->arch_major >= 12 && gpu_id->arch_major < 14) ||
> +	       (gpu_id->arch_major == 11 &&
> +		(gpu_id->arch_minor > 0 || gpu_id->arch_rev >= 3));
> +}
> +
> +static inline bool panthor_hw_sysc_alloc_disabled(struct panthor_device *ptdev)
> +{
> +	const struct panthor_soc_data *data = ptdev->soc_data;
> +
> +	if (!data || !data->sysc_alloc_disabled)
> +		return false;
> +
> +	if (!panthor_hw_has_sysc_alloc(ptdev)) {
> +		drm_err_once(&ptdev->base,
> +			     "sysc_alloc_disabled is only supported on GPU architecture 11.0.3 to 13.x\n");

... and this! Or move it into panthor_gpu_sysc_alloc_set() when this function returns false.

> +		return false;
> +	}
> +
> +	return true;
> +}
> +
>  static inline bool panthor_hw_has_gpu_discover(struct panthor_device *ptdev)
>  {
>  	return ptdev->gpu_id.arch_major >= 15;
> -- 
> 2.53.0
> 

With these changes:

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu


-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
