Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418AA606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joFkMkxr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77F4110E34D;
	Sat, 26 Dec 2026 12:05:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A76110E34D
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 12:05:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1131A6111C;
 Sat, 26 Dec 2026 12:05:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8DEB1F000DB;
 Sat, 26 Dec 2026 12:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798286732;
 bh=oJaXzpRLCk8DN1m2i8qP6grX/Nzw3KWIZ0+x2bfJHm4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=joFkMkxrTnr/0k2G3riw1cWSYdkkHLtm3WClDNOishbg3ZRymcM9+jvyTmWSB/0NW
 d43XQhroH570+WAs2Ki7pNMPlFkI5RFC/KfbI43KyNaAXrF4VTDceABaF/wCR7/htn
 Rr3O+eTVwNqEZ/LQsaYci4H3wbdWAeVXCbR65R39p9RP6pd0TzJaqomxi/evXja73X
 WfiHJYO6Kh8sBn0oipW6UM4KRdLiXqhx6KfcQad3jGhoCHWSoE+4c+HDNyPGrG6Xz0
 lKxKpvB2m0X/HkIYFxQMW/9hZhFii2Dhx10DtI/ssOA+RxkS3IjzL4GTnsQ6YXDkDm
 Up0FQppzRgXMg==
Message-ID: <sashiko-outbox-288906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/exynos: fimd: Fix teardown ordering in
 fimd_remove()
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-drm-exynos-fimd-fixes-v1-1-0926487bf05e@gmail.com>
References: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
 <20261226-drm-exynos-fimd-fixes-v1-1-0926487bf05e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 12:05:32 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/exynos: fimd: fimd_dp_clock_enable() and fimd_unbind()
  still leak clocks
- [Low] drm/exynos: fimd: missing Fixes trailer for commit f37cd5e80984
--

commit 090d34332463c915b645bc7c8f19c0f9f60b3aaa
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> drm/exynos: fimd: Fix teardown ordering in fimd_remove()
>
> fimd_remove() calls pm_runtime_disable() before component_del(), which
> fails to invert fimd_probe() (pm_runtime_enable() followed by
> component_add()).
>
> component_del() invokes exynos_drm_unbind() ->
> drm_atomic_helper_shutdown() -> fimd_atomic_disable(), which calls
> pm_runtime_put_sync() (and fimd_dp_clock_enable() may call
> pm_runtime_resume_and_get()/pm_runtime_put()). Running those after
> pm_runtime_disable() leaves runtime PM and clocks inconsistent on
> removal.
>
> Call component_del() before pm_runtime_disable().
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes the inverted teardown ordering introduced when component
support was added.  Should this include:

  Fixes: f37cd5e80984 ("drm/exynos: add component framework support")

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/e=
xynos/exynos_drm_fimd.c
> index 60af868ac2141..1b05dc3aac5db 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> @@ -1292,9 +1292,9 @@ static int fimd_probe(struct platform_device *pdev)
> =20
>  static void fimd_remove(struct platform_device *pdev)
>  {
> -	pm_runtime_disable(&pdev->dev);
> -
>  	component_del(&pdev->dev, &fimd_component_ops);
> +
> +	pm_runtime_disable(&pdev->dev);
>  }
> =20
>  static int exynos_fimd_suspend(struct device *dev)

[Severity: Medium]
Can fimd_remove() still leave bus_clk, lcd_clk, and FIMD's runtime PM
usage_count leaked on Exynos5 platforms with DP clock support?

analogix_dp_probe() enables 100ms autosuspend on dp->dev.  After a recent
DP AUX transfer, analogix_dp_bridge_disable() arms the autosuspend timer
instead of calling exynos_dp_suspend() synchronously, so
fimd_atomic_disable() only drops FIMD's usage_count from 2 to 1.

drm_atomic_helper_update_legacy_modeset_state() then clears encoder->crtc
while ctx->dp_clk remains enabled, so pm_runtime_disable() runs with FIMD
still active.  When the timer later fires, exynos_dp_crtc_clock_enable()
returns -EPERM on !encoder->crtc instead of calling fimd_dp_clock_enable().

Even if exynos_dp_suspend() runs before encoder->crtc is cleared,
fimd_dp_clock_enable(false) uses asynchronous pm_runtime_put(), which
pm_runtime_disable() can cancel via __pm_runtime_barrier() without running
exynos_fimd_suspend(), leaving bus_clk and lcd_clk enabled.

Using pm_runtime_put_sync() in fimd_dp_clock_enable() and disabling
ctx->dp_clk in fimd_unbind() would close both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-drm-exynos=
-fimd-fixes-v1-0-0926487bf05e@gmail.com?part=3D1
