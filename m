Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCB7606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6FKXbQY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E82B810E983;
	Tue, 15 Dec 2026 14:24:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8552E10E983
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:24:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 67C7262505;
 Tue, 15 Dec 2026 14:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0661F01564;
 Tue, 15 Dec 2026 14:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797344672;
 bh=NNFKfVEaeh6/VxFrkrBRfTjJ0beIcQ+YcNm3J/J2gYs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X6FKXbQYGcFxdAMinUCVbRPnRN4r4cwpY4fsd3qlnYG51S+RqGqgXQay+vkr0nPtV
 xEjl8gFINF53C7TT66frDLY9uUUwrZNG+I9WvgwSywHAv6Q0RuBJzYCpzYR2ndZku9
 hgsPQ3tmAC7fbk5kIq55LbCqUXrbLU/jHqJyt9QnCXrvGWJDOaHn2vmSGG8Sy18Mkz
 kNBA96Iw12rx8D6b10gOpsFawLxwNPrb2By2JK2TQMLaiziWNeiKUQuuanABn6vQSb
 1yhCm0Vnxj9EU73EAQy2IdWCl0WGwaKB4LtPlFMfPCuvh1yo4Kd7rKnG5QwFqLHmvY
 kUfjqUfXs1Y1g==
Message-ID: <sashiko-outbox-270796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/panthor: Don't disclose the fault physical address.
To: "Liviu Dudau" <liviu.dudau@arm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215141602.489845-1-liviu.dudau@arm.com>
References: <20261215141602.489845-1-liviu.dudau@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:24:31 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panthor: panthor_gpu_irq_handler() bitmasks numeric
  exception codes
--

commit fc2bade27631c600b3289d5614bbc11f10b6a272
Author: Liviu Dudau <liviu.dudau@arm.com>

drm/panthor: Don't disclose the fault physical address.

This commit stops reading and printing GPU_FAULT_ADDR in
panthor_gpu_irq_handler(), and separates expected GPU fault types from
unexpected ones when logging.

> diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/pant=
hor/panthor_gpu.c
> index 2e1b00e86cdea..b5c66b920e9f7 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> @@ -102,11 +102,18 @@ static void panthor_gpu_irq_handler(struct panthor_=
irq *pirq, u32 status)
> =20
>  	if (status & GPU_IRQ_FAULT) {
>  		u32 fault_status =3D gpu_read(gpu->iomem, GPU_FAULT_STATUS);
> -		u64 address =3D gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> -
> -		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
> -			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
> -			 address);
> +		u32 exception_mask =3D DRM_PANTHOR_EXCEPTION_GPU_BUS_FAULT |
> +			DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT |
> +			DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT |
> +			DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT;
> +		u32 exception_type =3D fault_status & 0xFF;
> +
> +		if (exception_type & exception_mask)
> +			drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s)\n",
> +				 fault_status, panthor_exception_name(ptdev, exception_type));
> +		else
> +			drm_warn(&ptdev->base, "Unexpected GPU Fault 0x%08x (%s)\n",
> +				 fault_status, panthor_exception_name(ptdev, exception_type));
>  	}

[Severity: Medium]
Does bitwise-ORing the DRM_PANTHOR_EXCEPTION_* values into exception_mask
match only those four fault types?

The enum drm_panthor_exception_type constants are 8-bit numeric codes
(0x80, 0x88, 0x89, and 0x8a), not bitmask flags, so exception_mask is
0x8b.  Any code with bits 0, 1, 3, or 7 set (such as 0xc0 for a
translation fault) matches, misclassifying most unexpected faults.

A switch statement on exception_type would match only the four expected
codes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141602.4898=
45-1-liviu.dudau@arm.com?part=3D1
