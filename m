Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B470C606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNAUoecv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C5C210E3A2;
	Fri, 11 Dec 2026 17:54:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54BCD10E3A2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:54:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4BFD963753;
 Fri, 11 Dec 2026 17:54:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2BFE1F01562;
 Fri, 11 Dec 2026 17:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797011667;
 bh=/q54v11sI8Q8bfpab+b1yx6Q2QgalFBsXDvhDsf+oSs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MNAUoecvZ3oz0BNVFH2wJOAio4FJKhdqx7RN6Fe0HzIOFeEGocsMR2bi2tzXoebD4
 yo25jajP/LFeUhF6Lbzl7FVCELBGiM7IKacMhrmUZZa+RNHx2o+vFfLcC1dr4jjrkT
 qp4/s9E8ruWRsBqlrcLk66pdbz7KGIZBxb3oc8Gb/utJzWHPq5UF+G2TBHqTgwv6Kl
 sTgVf7KR1H5jSmytzbMYtQXn6HTzdRAA5lJh/gpeXAKYLrYz1Av8mrzwFJDo8LhS1p
 KJ6BHNEEIpADsB3ptduqr+voMZ6Qm5YlADGwpj2He77X32GdRNHw8SzOA7M1TH93qH
 qglrwS+c7WKAA==
Message-ID: <sashiko-outbox-264186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panthor: Ignore FAULT_ADDRESS on SHAREABILITY and
 CACHEABILITY faults.
To: "Liviu Dudau" <liviu.dudau@arm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211174144.259762-1-liviu.dudau@arm.com>
References: <20261211174144.259762-1-liviu.dudau@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:54:26 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/panthor: panthor_gpu_irq_handler() zeroes GPU_FAULT_ADDR
  on v15+ GPUs
- [Low] drm/panthor: missing Fixes trailer for GPU fault logging bug fix
- [Low] drm/panthor: panthor_gpu_irq_handler() omits
  SYS_SHAREABILITY_FAULT check
--

commit 209882cdc8c443744ee87a86bbf27263d91bdd71
Author: Liviu Dudau <liviu.dudau@arm.com>

> drm/panthor: Ignore FAULT_ADDRESS on SHAREABILITY and CACHEABILITY faults.
>
> On GPUs before v15 the FAULT_ADDRESS information reported when
> a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
> should not be trusted. Zero the value before printing it.
>
> Related to CVE-2025-14818.
>
> Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>

[Severity: Low]
This looks like a bug fix for GPU fault logging.  Should this include:

  Fixes: 5cd894e258c4 ("drm/panthor: Add the GPU logical block")

> diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/pant=
hor/panthor_gpu.c
> index 2e1b00e86cdea..d2513a8ce86ad 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> @@ -103,9 +103,17 @@ static void panthor_gpu_irq_handler(struct panthor_i=
rq *pirq, u32 status)
>  	if (status & GPU_IRQ_FAULT) {
>  		u32 fault_status =3D gpu_read(gpu->iomem, GPU_FAULT_STATUS);
>  		u64 address =3D gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> +		u32 exception_type =3D fault_status & 0xFF;
> =20
> +		/*
> +		 * For GPU_SHAREABILITY_FAULT and GPU_CACHEABILITY_FAULT
> +		 * address data is corrupted and cannot be trusted
> +		 */
> +		if (exception_type =3D=3D DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT=
 ||
> +		    exception_type =3D=3D DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT)
> +			address =3D 0;
>  		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
> -			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
> +			 fault_status, panthor_exception_name(ptdev, exception_type),
>  			 address);
>  	}

[Severity: Medium]
Should this check be gated on ptdev->gpu_id.arch_major < 15?

The commit message notes that this erratum only affects GPUs before v15,
and panthor already supports v15 via panthor_hw_arch_v15 using the same
panthor_gpu_irq_handler().  Zeroing address unconditionally discards valid
GPU_FAULT_ADDR values from the drm_warn() log on v15 and newer GPUs.

[Severity: Low]
Does DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT also need to be checked
here?

panthor_device.h defines DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT
alongside the two faults above, and on IO-coherent platforms
mair_to_memattr() mixes CPU and Midgard inner shareability.  If pre-v15
hardware also corrupts GPU_FAULT_ADDR for it, an untrusted address is logge=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211174144.2597=
62-1-liviu.dudau@arm.com?part=3D1
