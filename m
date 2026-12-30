Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F64606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUfvgmn4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4FEE10E5E5;
	Wed, 30 Dec 2026 19:06:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 092F010E5E5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:06:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CF93142088;
 Wed, 30 Dec 2026 19:06:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55DAE1F000DB;
 Wed, 30 Dec 2026 19:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798657576;
 bh=HDAaTvxKXWPgPUfy2hxAMAYXBcPsomY4D21CmO9f/zc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bUfvgmn4xPaLdwaTOjDxa1RzQglDRQ3RX8UR2t7Jg/Z0IIHYkOfVrhsdaEzIU0Hfk
 5zeHZMfb//Z1QNXkvHpXox2I94Yj9caKUm21THeqJoaKUMU61qduvBQe5f1I0qmR4k
 fmVCl09RHCT5A+/4geQ51e+ANqjJmdzUIhFX4QCiEQIkEOdCRt97oTv0Lf9NGwlrH6
 NLfbfMmyleTv1djui2AhnBTQywYUJfdnS0LopxddV+wjb61Y8WebubSsAwjHxSLR20
 6kTYcTCY8MB9vFHCRnTNUnP718KwTtpg9L6MJ/UpuvGa0Y8Uc7ZOiFyRLeolG+20aM
 qvQ8MaRTxcqCw==
Date: Wed, 30 Dec 2026 13:06:15 -0600
From: Rob Herring <robh@kernel.org>
To: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
Cc: tomeu@tomeuvizoso.net, ogabbay@kernel.org, Frank.Li@nxp.com,
 tzimmermann@suse.de, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] accel: ethosu: Read the NPU ID before configuring AXI
Message-ID: <20261230190615.GC249558-robh@kernel.org>
References: <20261227100404.9310-1-congthanh.ml.2509@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227100404.9310-1-congthanh.ml.2509@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 05:04:04PM +0700, Nguyen Cong Thanh wrote:
> ethosu_reset() uses the NPU ID to tell a U65 from a U85. On probe,
> ethosu_init() can read the ID only after ethosu_device_resume() has
> enabled the clocks, and that call already runs ethosu_reset(). A U65 is
> then set up as a U85: AXILIMIT0 and AXILIMIT2 get the values meant for
> MEM_ATTR0 and MEM_ATTR2.
> 
> They stay wrong until the next reset, normally the first runtime resume.
> On i.MX93, an inference that reads its weights from SRAM hangs at the
> first convolution if it is submitted before that:
> 
>   NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2
> 
> By default only a job soon after probe hits this, as the autosuspend
> delay is 50 ms. With power/control set to "on" before probe, the settings
> stay wrong until something else resets the NPU.
> 
> Read the ID register in ethosu_reset() if npu_info does not have the ID
> yet.
> 
> Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
> ---
> Tested on i.MX93 (Ethos-U65-256, MYIR MYD-LMX9X) with the driver of
> mainline 204d9a62039b. First inference after loading the module, output
> compared byte for byte, number of correct runs:
> 
>                                     without the patch   with it
>   NPU not suspended since probe     0 of 15             15 of 15
>   NPU suspended once                10 of 10            10 of 10
> 
> Of the 15, 10 had power/control "on" before probe and 5 the default
> settings. Every failure is the timeout above. The driver of linux-fslc
> 7.3.9 gives the same four numbers.
> 
> In 10 more runs of four jobs each, with the unpatched driver loaded once
> per run, the first job timed out and the next three were correct (30 of
> 30).
> 
> With the patch, both registers read back the U65 values after the first
> job, a small copy, in 3000 of 3000 module reloads; without it, in 0 of 30.
> On a kernel with KASAN, UBSAN and lockdep, 1000 reloads and 108 inferences
> with the patch gave no report. Not tested on U85 hardware, where the
> branch taken does not change.
> 
> Patch 1 of the v4 fixes series [1], not part of v5, suspends the NPU at
> the end of probe. On an emulated U65 with that patch, the registers were
> still wrong when power/control was "on" before probe, and right in the
> other four sequences tried.
> 
> [1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-1-4aa25e22578e@kernel.org/
> 
> Tools: Used Claude (Anthropic) to spot this ordering bug during code
> review and assist with drafting the patch, test scripts and text. I
> reproduced the hang on my i.MX93 board, verified the register behavior
> and edge cases, reviewed every line, and take full responsibility for
> the patch.
> 
>  drivers/accel/ethosu/ethosu_device.h | 7 ++++++-
>  drivers/accel/ethosu/ethosu_drv.c    | 7 +++++--
>  2 files changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
> index 1eca8590e68d..81d36f829c9b 100644
> --- a/drivers/accel/ethosu/ethosu_device.h
> +++ b/drivers/accel/ethosu/ethosu_device.h
> @@ -221,9 +221,14 @@ struct ethosu_device {
>  #define to_ethosu_device(drm_dev) \
>  	((struct ethosu_device *)container_of(drm_dev, struct ethosu_device, base))
>  
> +static inline bool ethosu_id_is_u65(u32 id)
> +{
> +	return FIELD_GET(ID_ARCH_MAJOR_MASK, id) == 1;
> +}
> +
>  static inline bool ethosu_is_u65(const struct ethosu_device *ethosudev)
>  {
> -	return FIELD_GET(ID_ARCH_MAJOR_MASK, ethosudev->npu_info.id) == 1;
> +	return ethosu_id_is_u65(ethosudev->npu_info.id);

Why the extra indirection?

>  }
>  
>  #endif
> diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
> index 4a24bbd2bb61..924c53f86cce 100644
> --- a/drivers/accel/ethosu/ethosu_drv.c
> +++ b/drivers/accel/ethosu/ethosu_drv.c
> @@ -219,7 +219,7 @@ static const struct drm_driver ethosu_drm_driver = {
>  static int ethosu_reset(struct ethosu_device *ethosudev)
>  {
>  	int ret;
> -	u32 reg;
> +	u32 id, reg;
>  
>  	writel_relaxed(RESET_PENDING_CSL, ethosudev->regs + NPU_REG_RESET);
>  	ret = readl_poll_timeout(ethosudev->regs + NPU_REG_STATUS, reg,
> @@ -233,12 +233,15 @@ static int ethosu_reset(struct ethosu_device *ethosudev)
>  			 readl_relaxed(ethosudev->regs + NPU_REG_PROT));
>  	}
>  
> +	/* The first reset comes before ethosu_init() has filled in npu_info */
> +	id = ethosudev->npu_info.id ?: readl_relaxed(ethosudev->regs + NPU_REG_ID);

Please set all of npu_info (i.e. config too) in one place.

> +
>  	/*
>  	 * Assign region 2 (SRAM) to AXI M0 (AXILIMIT0),
>  	 * everything else to AXI M1 (AXILIMIT2)
>  	 */
>  	writel_relaxed(0x0000aa8a, ethosudev->regs + NPU_REG_REGIONCFG);
> -	if (ethosu_is_u65(ethosudev)) {
> +	if (ethosu_id_is_u65(id)) {

Unnecessary change.

>  		writel_relaxed(U65_SRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT0);
>  		writel_relaxed(U65_DRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT2);
>  	} else {
