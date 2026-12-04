Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A8B606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LLSaBrX+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6FBA10E54D;
	Fri,  4 Dec 2026 06:32:15 +0000 (UTC)
Received: from mail-m128158.netease.com (mail-m128158.netease.com
 [103.209.128.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C15810E54D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:32:09 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 5715b1bd8;
 Fri, 4 Dec 2026 14:32:04 +0800 (GMT+08:00)
Message-ID: <e725f663-43ab-4011-8635-f59eb016d148@rock-chips.com>
Date: Fri, 4 Dec 2026 14:32:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/3] iommu/rockchip: Report the reserved regions from
 the devicetree
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
 <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa23fc0b66003a7kunma6e2a3bbfdf9f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGU1IVh4aTkgaGEoeTkJMGVYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=LLSaBrX+RB2ftKVquQ7a0MFpGJFKOEE376iEx2TgpvcK6m0LtqlTKwOkgJQCvKP06CsW3KMGhh4qc14pGvUoqxOUwiM1RI2Fv2QR9Lv8FQmLYvlEsXUJggA3FLTU+WSmIm+h++BUYehr2SWDvN6xLMlCvXHrubb20Ehz02+Q2ps=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=6Bs9CxZVghvSD4aB86l/wdOXLg3WZNnV9usz4W106+Q=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/4/2026 2:24 PM, Francesco Saverio Pavone wrote:
> The driver has no .get_resv_regions callback, so a reserved-memory node
> that lists a device in "iommu-addresses" is ignored: the region is
> neither kept out of the IOVA allocator nor mapped 1:1 in the default
> domain.
> 
> This matters for the VOP when the bootloader leaves a window scanning
> out of its own framebuffer. On RK3588 the default DMA domain is
> installed on the VOP MMU as soon as the MMU is resumed, with an empty
> page table, and the running scanout faults. On a ROCK 5B+ started from
> EDK2 this shows as
> 
>   rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
>   rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b
> 
> Use of_iommu_get_resv_regions() as the callback, so that the core maps
> such a region before the MMU is enabled: the probe does not touch the
> hardware, and the page table is first loaded from the runtime resume.
> 
> The driver is devicetree only, and calling the OF helper directly,
> instead of going through iommu_dma_get_resv_regions(), lets a consumer
> read the regions on 32-bit ARM too, where IOMMU_DMA is not available.
> The default domain is not a DMA domain there, so the core maps nothing
> and this patch alone changes nothing on 32-bit ARM.
> 
> The IOVA space of the driver is 32 bits wide, so a region above 4 GiB
> cannot be mapped 1:1. Nothing checks for that here.

Please consider condensing your commit message. 

It only adds the get_resv_regions functionality. There is no need
to describe it at such length.

> Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
> ---
>  drivers/iommu/rockchip-iommu.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
> index 1fa3110b142ad..757532a86975c 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -20,6 +20,7 @@
>  #include <linux/mm.h>
>  #include <linux/init.h>
>  #include <linux/of.h>
> +#include <linux/of_iommu.h>
>  #include <linux/of_platform.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
> @@ -1204,6 +1205,7 @@ static const struct iommu_ops rk_iommu_ops = {
>  	.probe_device = rk_iommu_probe_device,
>  	.release_device = rk_iommu_release_device,
>  	.device_group = generic_single_device_group,
> +	.get_resv_regions = of_iommu_get_resv_regions,
>  	.of_xlate = rk_iommu_of_xlate,
>  	.default_domain_ops = &(const struct iommu_domain_ops) {
>  		.attach_dev	= rk_iommu_attach_device,

-- 
Best, 
Chaoyi
