Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DD9606A333
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fO1Gh/aJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 045F510E4E2;
	Mon,  7 Dec 2026 16:27:20 +0000 (UTC)
X-Greylist: delayed 393 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 16:27:13 UTC
Received: from sender6-op-o13.zoho.com (sender6-op-o13.zoho.com
 [165.173.180.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE8CD10F48A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:27:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796660825; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=gDxmZHkG3liM+fAvOQJc84MJrw7jHS/A6JKoD6H6txW2v27PEx12Jbl9zAGSAB5trKM/vWV4yiJ2o410vUjdNbQOdGHTDBgNzXr9bbIfLewA/t1obXWIXAw2lp646HMjWfee6OEiEjh/Pyo8YM84w6eEBUYXFU8Zl9PH3/mAdfY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796660825;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=LYAkBVwwrj4a5YQk0JPvksTjBJIZW+qWi87t41QQ50o=; 
 b=RtHvlguNZ/1A5BaD52fkwrAc8n2nkGc8tNm/ZSJI70MfUnEwv83lSdmgFyoaUEb/DicYG6BXISsPDKAqo7D4FZ3llyxJFv9AezAF/0xs/aYcKSt+upEKbEEyyiL94B6j+Me+oALThZe1CJOA2XZFXdAMr4199i7W8xy804mJkG0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
 dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=fO1Gh/aJzO5Z1Dy3zDr/NKWcI/7CdZ17kUQc0iUVm+gj+8nbgvQBDOsroczPLFyd8eAiwVcWC6wAamdkGVYRTef6MpWe8BXL4IF10b45aXR0lZOZrUlzfXqO9RvCfKDbmMP5bEUZtwZ+WNn9YjKwGMtMXEJCA6bB2ArMQ0gc4RE=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=LYAkBVwwrj4a5YQk0JPvksTjBJIZW+qWi87t41QQ50o=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796660824403921.6732371487268;
 Mon, 7 Dec 2026 08:27:04 -0800 (PST)
Date: Mon, 7 Dec 2026 16:27:00 +0000
From: Adrian Larumbe <adrian.larumbe@collabora.com>
To: Haoming Gao <Naixumogu@whut.edu.cn>
Cc: boris.brezillon@collabora.com, Steven Price <steven.price@arm.com>, 
 Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Fix overflow in fdinfo engine time conversion
Message-ID: <axbeSpToSyJpd6Xb@sobremesa>
References: <20261121152728.210765-1-Naixumogu@whut.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261121152728.210765-1-Naixumogu@whut.edu.cn>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.651.51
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

Reviewed-by: Adrián Larumbe <adrian.larumbe@collabora.com>

On 21.11.2026 23:27, Haoming Gao wrote:
> The timestamp counter accumulates GPU ticks per DRM client. Multiplying
> that counter by NSEC_PER_SEC in u64 can overflow before the division by
> the timer frequency, even when the result in nanoseconds fits in u64.
> 
> On an RK3588 with a 24 MHz timer, drm-engine-panthor dropped from
> 768569012750 ns to 422647638 ns between two reads of the same client's
> fdinfo. The GPU cycle counter continued to advance.
> 
> Use mul_u64_u64_div_u64_roundup() to preserve the full product and keep
> the existing rounding. The helper was checked against a 128-bit
> reference on the board, including at the first wrap boundary.
> 
> Fixes: e16635d88fa0 ("drm/panthor: add DRM fdinfo support")
> Signed-off-by: Haoming Gao <Naixumogu@whut.edu.cn>
> ---
>  drivers/gpu/drm/panthor/panthor_drv.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index dc8d0191aef4..39b827a9b9cc 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -8,6 +8,7 @@
>  #endif
>  
>  #include <linux/list.h>
> +#include <linux/math64.h>
>  #include <linux/module.h>
>  #include <linux/of_platform.h>
>  #include <linux/pagemap.h>
> @@ -1708,8 +1709,8 @@ static void panthor_gpu_show_fdinfo(struct panthor_device *ptdev,
>  	if (ptdev->profile_mask & PANTHOR_DEVICE_PROFILING_TIMESTAMP) {
>  #ifdef CONFIG_ARM_ARCH_TIMER
>  		drm_printf(p, "drm-engine-panthor:\t%llu ns\n",
> -			   DIV_ROUND_UP_ULL((pfile->stats.time * NSEC_PER_SEC),
> -					    arch_timer_get_cntfrq()));
> +			   mul_u64_u64_div_u64_roundup(pfile->stats.time, NSEC_PER_SEC,
> +						       arch_timer_get_cntfrq()));
>  #endif
>  	}
>  	if (ptdev->profile_mask & PANTHOR_DEVICE_PROFILING_CYCLES)
> 
> base-commit: 878c885830ef004a32e8974c4d1ae14e2ea30c5a
> -- 
> 2.43.0

Adrian Larumbe
