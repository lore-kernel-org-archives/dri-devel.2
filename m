Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622BD606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CQykl6Ka
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C014510E22B;
	Mon, 14 Dec 2026 09:01:39 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DA1610E22B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797238892;
 bh=q8Uoa9CnamPPj5bb1GmRxbSwkrn6t6z4U66aFkxyovs=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=CQykl6KadgUPokzjIvH0fnDjOs6enZFPlmJIQ0nDwkxHMhFfXKrOhbBTF5JOJ5o5w
 ZGpI2H3RO17zgNf4sgEx8p9V7YkREkGq7HZx7/BgpU9EA/aJSjtA+k82DLpqs6+HQZ
 5bywpo7RE5+dvCBOGW6VIL0OYoeLBcQySzWuTaruccq0YHvnQGNQoHvShnAtyxMESn
 UDQZMtffCJCxclR9jeCfPKSS6hlVpdB+Qx9Z3b3J6Pti4Xc0npghp0+dAURnuGU4im
 g0OMD+8oagZUBWDCkP0Va+L9cYT/pVucFFLAnS1aSN7vGQDoe3magnX0mFjVdEdEVo
 0b9lIDcli3D1g==
Received: from fedora-25.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id C446117E013F;
 Mon, 14 Dec 2026 10:01:31 +0100 (CET)
Date: Mon, 14 Dec 2026 10:01:18 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>, Lukas Zapolskas
 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>, Daniel
 Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>,
 Laura Nao <laura.nao@collabora.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Ignore FAULT_ADDRESS on SHAREABILITY and
 CACHEABILITY faults.
Message-ID: <20261214100118.5c33295d@fedora-25.home>
In-Reply-To: <20261211174144.259762-1-liviu.dudau@arm.com>
References: <20261211174144.259762-1-liviu.dudau@arm.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liviu,

On Fri, 11 Dec 2026 17:41:44 +0000
Liviu Dudau <liviu.dudau@arm.com> wrote:

> On GPUs before v15 the FAULT_ADDRESS information reported when
> a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
> should not be trusted. Zero the value before printing it.
> 
> Related to CVE-2025-14818.

Here it says the physical address is disclosed, and the spec seems to
confirm that, so it's not really a corruption, more something we don't
want to expose through kernel logs.

> 
> Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>

We should probably have a Fixes tag here.

> ---
>  drivers/gpu/drm/panthor/panthor_gpu.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
> index d5666264c1fe6..7bc272c1b211e 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> @@ -104,9 +104,17 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
>  	if (status & GPU_IRQ_FAULT) {
>  		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
>  		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> +		u32 exception_type = fault_status & 0xFF;
>  
> +		/*
> +		 * For GPU_SHAREABILITY_FAULT and GPU_CACHEABILITY_FAULT
> +		 * address data is corrupted and cannot be trusted

It's not so much that they are corrupted, the problem is that this register
reflects a physical address instead of a virtual address.

> +		 */
> +		if (exception_type == DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT ||
> +		    exception_type == DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT)

Hm, it seems that GPU_BUS_FAULT and SYSTEM_SHAREABILITY_FAULT are also
exposing a physical addresses. I'd rather make this an opt-in so we don't
have more of these "physical address exposed by mistake" situations:

		u64 va = 0;

		...

		switch (exception_type) {
		case TRANSLATION_FAULT_0..TRANSLATION_FAULT_4:
		case PERMISSION_FAULT_0..PERMISSION_FAULT_3:
		case ACCESS_FLAG_0..ACCESS_FLAG_3:
		case ADDRESS_SIZE_FAULT_IN:
		case ADDRESS_SIZE_FAULT_OUT0..ADDRESS_SIZE_FAULT_OUT3:
		case MEMORY_ATTRIBUTE_FAULT_0..MEMORY_ATTRIBUTE_FAULT_3:
			va = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
			break;
		default:
			break;
		}


> +			address = 0;

nit: can we add a blank line here.

Regards,

Boris

>  		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
> -			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
> +			 fault_status, panthor_exception_name(ptdev, exception_type),
>  			 address);
>  	}
>  	if (status & GPU_IRQ_PROTM_FAULT)


