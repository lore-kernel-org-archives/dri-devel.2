Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0B4606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 08:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ih7kGdaY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95DF910E08F;
	Sat, 26 Dec 2026 08:38:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 444E710E08F
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 08:38:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DE52E43625;
 Sat, 26 Dec 2026 08:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC20F1F000D9;
 Sat, 26 Dec 2026 08:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798274280;
 bh=aVE6Xro+U+o82IHbSOKUbdAvVLcC4llf7gp6UzaJ8nE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ih7kGdaYOpgH4yl44BeCG6BWCAdiQuimY0Akaqpytk/iJ3xQd1XNoVkv5Jut1ODGx
 LdPU8QmHNS8KX4l7JtG3DVFJpAGfFPJrto6KXuTNULI96K++kEJJ1VrfT9NLgV8gQH
 Ego+Wqyl5Z7NWvS4/IOQ962O+KVOnxud9ou1yVoUmfyDaiZxd7tOuM7yI6SJM5Qd49
 hembXOuciKi5kwU4qQbKusOFJUcDCKCwKxwJQFGZGyxJ43nC8gNpKTjz2TZgkhjp1L
 TomqB3Tu0xnowh2nqh+Mylob2vef3Dj7uzFx095FhWO0ypKYcg3PUaJSdc6GKxRLPS
 u/RdpDd4lpXmA==
Message-ID: <sashiko-outbox-288762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panfrost: Init coherency features after hw_features
To: "Ilia Snezhkov" <iasnezhkov@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226082828.74531-1-iasnezhkov@gmail.com>
References: <20261226082828.74531-1-iasnezhkov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 08:38:00 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/panfrost: COHERENCY_ACE enabled without writing
  GPU_COHERENCY_ENABLE
- [Medium] drm/panfrost: COHERENCY_NONE fallback leaves pfdev->coherent
  set on probe
--

commit 74b4f0adfd0c88289fb54c9814e0728d5f230db4
Author: Ilia Snezhkov <iasnezhkov@gmail.com>

drm/panfrost: Init coherency features after hw_features

This commit moves coherency feature detection and protocol selection in
panfrost_gpu_init_features() after bitmap_from_u64() populates
pfdev->features.hw_features, so HW_FEATURE_COHERENCY_REG is checked
against the detected GPU model.

> diff --git a/drivers/gpu/drm/panfrost/panfrost_gpu.c b/drivers/gpu/drm/pa=
nfrost/panfrost_gpu.c
> index 5c3fee65c9e3a..98fa16bb0f0aa 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_gpu.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_gpu.c

[ ... ]

> @@ -361,6 +341,26 @@ static int panfrost_gpu_init_features(struct panfros=
t_device *pfdev)
>  	bitmap_from_u64(pfdev->features.hw_features, hw_feat);
>  	bitmap_from_u64(pfdev->features.hw_issues, hw_issues);
> =20
> +	if (panfrost_has_hw_feature(pfdev, HW_FEATURE_COHERENCY_REG))
> +		pfdev->features.coherency_features =3D gpu_read(pfdev, GPU_COHERENCY_F=
EATURES);
> +	else
> +		pfdev->features.coherency_features =3D BIT(COHERENCY_ACE_LITE);
> +
> +	BUILD_BUG_ON(COHERENCY_ACE_LITE !=3D DRM_PANFROST_GPU_COHERENCY_ACE_LIT=
E);
> +	BUILD_BUG_ON(COHERENCY_ACE !=3D DRM_PANFROST_GPU_COHERENCY_ACE);
> +	BUILD_BUG_ON(COHERENCY_NONE !=3D DRM_PANFROST_GPU_COHERENCY_NONE);
> +
> +	if (!pfdev->coherent) {
> +		pfdev->features.selected_coherency =3D COHERENCY_NONE;
> +	} else if (pfdev->features.coherency_features & BIT(COHERENCY_ACE)) {
> +		pfdev->features.selected_coherency =3D COHERENCY_ACE;

[Severity: High]
Can selecting COHERENCY_ACE here break cache coherency when
GPU_COHERENCY_ENABLE is never programmed?

With HW_FEATURE_COHERENCY_REG now active, coherent Bifrost and Valhall
GPUs advertising BIT(COHERENCY_ACE) will select COHERENCY_ACE.  However,
panfrost never writes GPU_COHERENCY_ENABLE anywhere, including in
panfrost_gpu_power_on() before L2_PWRON_LO on probe and soft reset.

Because the reset value of GPU_COHERENCY_ENABLE is implementation-defined
(commit dd7db8d911a1 ("drm/panthor: Explicitly set the coherency mode")),
the GPU may stay in non-ACE mode while panfrost_perfcnt_sample_done()
skips GPU_CMD_CLEAN_CACHES, risking stale CPU reads of GPU-written data.

Should panfrost_gpu_power_on() write pfdev->features.selected_coherency
to GPU_COHERENCY_ENABLE before powering on L2 when
HW_FEATURE_COHERENCY_REG is present?

> +	} else if (pfdev->features.coherency_features & BIT(COHERENCY_ACE_LITE)=
) {
> +		pfdev->features.selected_coherency =3D COHERENCY_ACE_LITE;
> +	} else {
> +		drm_WARN(&pfdev->base, true, "No known coherency protocol supported");
> +		pfdev->features.selected_coherency =3D COHERENCY_NONE;
> +	}

[Severity: Medium]
Does this fallback leave pfdev->coherent set while selected_coherency is
COHERENCY_NONE?

Previously this branch was unreachable, but it can now be hit when
devicetree marks a Bifrost or Valhall GPU as dma-coherent while
GPU_COHERENCY_FEATURES advertises neither BIT(COHERENCY_ACE) nor
BIT(COHERENCY_ACE_LITE).

Returning 0 with pfdev->coherent still true causes
panfrost_mmu_pgtable_alloc() to program AS_MEMATTR_AARCH64_SH_CPU_INNER
(disallowed when coherency is disabled) and should_map_wc() to keep CPU
mappings cached while userspace is told COHERENCY_NONE.

Should probe fail here with an error, as panthor_gpu_coherency_init()
does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226082828.7453=
1-1-iasnezhkov@gmail.com?part=3D1
