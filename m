Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE113606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=FuEo+11r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 452611133E5;
	Fri, 11 Dec 2026 13:32:19 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21F1F1133B5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=o/3gfxn/DYDzAlVp/dMv9ORHzZj29+cQvBQNTb0T8O8=; t=1796995933; x=2112355933; 
 b=FuEo+11reOkLCQkFltsTBO7v4VCtm1L8VU8xaIQX15hnW3VtNrKBONHNSLf15k7lUrDEt/rkYUp
 gJoEmbo+8ZgWxcXx25R77r8C5B7IRETiArXRu7NDLpjNUN4YiSICyZtQxYzaB0m7DU94Ah6rv2nf2
 fjaW7nYaJHOErwDvBhEXgWZsgX/09r52avgnL/AuQ4V+/PKXp8VJ5O+AQK4Ji1QMAjmx47cc3GnA5
 HsQDm634Ej2sugQXt3mwAgue0k7fq2iFX9wTeisoeuhh1lel/vulOV6+G1xe/GWQL2UGnRdZ4hv+c
 a0DclaQbaRgUPUizBDyWvqeIt6yUxbOuV3IQ==;
Received: from [179.105.94.163] (helo=[192.168.0.4])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xc0jJ-00000004s8d-0wim;
 Fri, 11 Dec 2026 14:32:09 +0100
Message-ID: <d593d2fe-e9e8-475f-bc5c-b6943f8077bd@igalia.com>
Date: Fri, 11 Dec 2026 10:32:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/v3d: request the IRQ after the runtime PM resume
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Melissa Wen <mwen@igalia.com>,
 dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211091933.557855-1-yuanfuxie@stu.pku.edu.cn>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <20261211091933.557855-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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



On 11/12/26 06:19, Yuanfu Xie wrote:
> v3d_platform_drm_probe() registers the v3d_irq() handler with IRQF_SHARED
> through v3d_irq_init() before devm_pm_runtime_enable() and
> pm_runtime_resume_and_get() have powered the GPU.  A shared interrupt
> delivered in that window runs the handler on unpowered hardware: the
> status register access itself can fault on ARM64, and when the status
> read reports V3D_INT_FLDONE, v3d_irq_signal_fence() dereferences
> queue->active_job == NULL.
> 
> Request the interrupt after the runtime PM resume that powers the GPU and
> runs v3d_irq_enable(), so pending interrupts are cleared before the
> handler can be invoked.  Failures after the resume go through
> runtime_pm_put() to undo the pm_runtime_resume_and_get().
> 
> The crash seen when the interrupt arrives during the window:
> 
>   BUG: KASAN: null-ptr-deref in v3d_irq+0x22e/0x670 [v3d]
>   Read of size 8 at addr 0000000000000128 by task insmod/79
>   Call Trace:
>    <IRQ>
>    v3d_irq+0x22e/0x670 [v3d]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    b244_timer_fn+0x3a/0x50 [b244_forge]
>    __hrtimer_run_queues+0xf0/0x4e0
>    </IRQ>
> 
> Fixes: 458f2a712ab42b7d3615208862922dc35fe90ef9 ("drm/v3d: Introduce Runtime Power Management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/gpu/drm/v3d/v3d_drv.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> Tested on the v7.3 forensic kernel (c03c1a14507d, KASAN+LOCKDEP) with the
> unmodified v3d driver reached through a stub platform device that models the
> unpowered register state and injects one interrupt right after
> v3d_irq_init() returns: without this patch v3d_irq() dereferences a NULL

Why are you **injecting** an interrupt to v3d_irq()?

I don't see how this bug would happen in the wild, because a valid GPU
job wouldn't be able to finish before the GPU even probed.

If you have a valid reproducer on how to reproduce this issue on
**real** hardware with a valid use-case, you can submit this patch
again, but so far, this is a no-go for me. This review is also valid for
your v2.

Best regards,
- Maíra

> queue->active_job (BUG: KASAN: null-ptr-deref in v3d_irq, 3/3 runs); with
> this patch the same injection reads a cleared status, the handler returns
> IRQ_NONE and the probe completes (1/1).  v3d.o compiles with zero warnings
> in both W=1 and default builds; checkpatch --strict is clean.
> 
> diff --git a/drivers/gpu/drm/v3d/v3d_drv.c b/drivers/gpu/drm/v3d/v3d_drv.c
> index 8d914dbc3315..8ca394c2e321 100644
> --- a/drivers/gpu/drm/v3d/v3d_drv.c
> +++ b/drivers/gpu/drm/v3d/v3d_drv.c
> @@ -368,10 +368,6 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
>   	if (IS_ERR(v3d->clk))
>   		return dev_err_probe(dev, PTR_ERR(v3d->clk), "Failed to get V3D clock\n");
>   
> -	ret = v3d_irq_init(v3d);
> -	if (ret)
> -		return ret;
> -
>   	v3d_perfmon_init(v3d);
>   
>   	v3d->mmu_scratch = dma_alloc_wc(dev, 4096, &v3d->mmu_scratch_paddr,
> @@ -400,6 +396,10 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
>   			goto gem_destroy;
>   	}
>   
> +	ret = v3d_irq_init(v3d);
> +	if (ret)
> +		goto runtime_pm_put;
> +
>   	mmu_debug = V3D_READ(V3D_MMU_DEBUG_INFO);
>   	mask = DMA_BIT_MASK(30 + V3D_GET_FIELD(mmu_debug, V3D_MMU_PA_WIDTH));
>   	ret = dma_set_mask_and_coherent(dev, mask);

