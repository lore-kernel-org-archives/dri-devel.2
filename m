Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70BC606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzFWDnLj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57082113B55;
	Fri, 18 Dec 2026 23:33:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33EBD113B55
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ACEC061403;
 Fri, 18 Dec 2026 23:33:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4721F000D9;
 Fri, 18 Dec 2026 23:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636782;
 bh=/lx9pRsKZyr0lYtno+GzoiSClvFWbXW7K5Q6ELs5bBs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LzFWDnLjfyCX3kZnCCMMsn6EPUVAcTsWEhr+zoF9aPfg8fXQnXX+EcpU+Qe2xO6Ly
 XnCBFxkL9pLnsdxO7KE8oeKdx24Ju7nsVcwUSwIhYvd7gmp2oXpl27ZcDJhuC79zFF
 mIptG1zkWGH/sqg/ImA3g1QpAo84LGRBV5ne7MpabVKSZ83jiEunMvAuxu5v+rpNof
 URIR7o0Gfu4JA2BUJEsUkWZZwZoRbwiDfnacq88cZhrC6i7ElAZTbysOi44OuJ5YLo
 fFOqgqpraK0ykHIdHtQUUv68FCw7JKH2IC5FMO/ZTdBQrOLs3d57TsK0KZQC4wDdHb
 jHohz+3c8PT8w==
Message-ID: <sashiko-outbox-278800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 03/70] drm/msm/a5xx: support the GX and rail power
 domains
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-3-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-3-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:33:01 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/msm/a5xx: leaked non-devm gxpd causes EEXIST on deferred
  probe retry
- [Medium] drm/msm/a5xx: early gxpd detach in a5xx_destroy() causes
  use-after-free
- [Medium] drm/msm/a5xx: PD_FLAG_DEV_LINK_ON pins perf domains active
  before GPU load
- [Medium] drm/msm/a5xx: gxpd attach order inverts system suspend/resume
  power sequence
- [Medium] drm/msm/a5xx: a5xx_pm_resume() enables GX before voting OPP
  rail levels
- [Low] drm/msm/a5xx: unchecked power-domain-names parsing in
  a5xx_gpu_init()
--

commit 8cf2393f09597357506efcaab9f64c1a8a60186a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/msm/a5xx: support the GX and rail power domains

This commit adds multi-power-domain support to the Adreno A5xx GPU
driver by manually attaching and toggling the GX power domain around
runtime suspend and resume while attaching the remaining rail and MX
performance domains to the OPP core.

> diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a5xx_gpu.c
> index 647628cc772e1..d31d11ddd34a1 100644
> --- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c

[ ... ]

> @@ -1064,6 +1065,9 @@ static void a5xx_destroy(struct msm_gpu *gpu)
> =20
>  	DBG("%s", gpu->name);
> =20
> +	if (a5xx_gpu->gxpd)
> +		dev_pm_domain_detach(a5xx_gpu->gxpd, true);
> +
>  	a5xx_preempt_fini(gpu);

[Severity: Medium]
Can detaching a5xx_gpu->gxpd before adreno_gpu_cleanup() cause a
use-after-free?

dev_pm_domain_detach() unregisters and frees the virtual gxpd device,
leaving a5xx_gpu->gxpd pointing to freed memory while runtime PM is
still enabled and gpu->worker is still running.  During teardown in
adreno_unbind() or msm_drm_uninit(), if adreno_system_suspend() fails,
a5xx_destroy() still runs and adreno_gpu_cleanup() calls
pm_runtime_dont_use_autosuspend(), which can synchronously invoke
a5xx_pm_suspend() -> pm_runtime_put_sync(a5xx_gpu->gxpd) on the freed
device.

Detaching a5xx_gpu->gxpd after adreno_gpu_cleanup() ensures runtime PM
is disabled and gpu->worker is stopped before gxpd is freed.

[ ... ]

> @@ -1383,12 +1387,23 @@ static void a5xx_dump(struct msm_gpu *gpu)
>  static int a5xx_pm_resume(struct msm_gpu *gpu)
>  {
>  	struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
> +	struct a5xx_gpu *a5xx_gpu =3D to_a5xx_gpu(adreno_gpu);
>  	int ret;
> =20
> +	/* Power the GX domain up first when it is under manual control */
> +	if (a5xx_gpu->gxpd) {
> +		ret =3D pm_runtime_resume_and_get(a5xx_gpu->gxpd);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
>  	/* Turn on the core power */
>  	ret =3D msm_gpu_pm_resume(gpu);

[Severity: Medium]
Does this enable the GX GDSC before any voltage corner is voted on the
rail and MX performance domains?

Neither a5xx_gpu_init() nor adreno_gpu_init() sets an initial OPP, so on
the first resume pm_runtime_resume_and_get(a5xx_gpu->gxpd) turns on
gpu_gx_gdsc before msm_gpu_pm_resume() -> enable_clk() ->
dev_pm_opp_set_rate() votes on the cpr and mx domains.  On MSM8998 and
SDM630/SDM660, gpu_gx_gdsc has no regulator supply of its own and
depends on those external domains, unlike a6xx_pm_resume() which votes
the OPP before enabling gxpd.

In addition, enable_clk() ignores the return value of
dev_pm_opp_set_rate(), so a failed required-OPP vote lets clocks,
RBCCU/SP GDSCs, and register accesses proceed without the required rail
voltage.

[ ... ]

> @@ -1848,6 +1868,44 @@ static struct msm_gpu *a5xx_gpu_init(struct drm_de=
vice *dev)
>  	if (config->info->revn =3D=3D 510)
>  		nr_rings =3D 1;
> =20
> +	/* With several power domains the core attaches none of them */
> +	if (of_count_phandle_with_args(pdev->dev.of_node, "power-domains",
> +				       "#power-domain-cells") > 1) {
> +		const char *names[4], *perf_pds[3];
> +		struct dev_pm_domain_attach_data perf_data =3D {
> +			.pd_names =3D perf_pds,
> +			.pd_flags =3D PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
> +		};

[Severity: Medium]
Does PD_FLAG_DEV_LINK_ON keep the cpr and mx performance domains pinned
active if the GPU is never opened?

devm_pm_domain_attach_list() turns PD_FLAG_DEV_LINK_ON into a
DL_FLAG_RPM_ACTIVE device link, which immediately calls
pm_runtime_get_sync() on each performance domain during bind.  Because
pdev->dev stays runtime-PM disabled and RPM_SUSPENDED until
adreno_load_gpu() runs on the first DRM open, those domains never drop
their active reference if no client opens the GPU or firmware loading
fails, preventing idle power collapse even across system suspend where
pm_runtime_force_suspend() returns early on an already suspended device.

Omitting PD_FLAG_DEV_LINK_ON still creates DL_FLAG_PM_RUNTIME links so
the performance domains track the GPU's runtime PM state.

> +		struct device *pd;
> +		int i, n;
> +
> +		/* Every domain but GX carries the rail levels of the OPPs */
> +		n =3D of_property_read_string_array(pdev->dev.of_node,
> +						  "power-domain-names",
> +						  names, ARRAY_SIZE(names));
> +		for (i =3D 0; i < n; i++) {
> +			if (strcmp(names[i], "gx") &&
> +			    perf_data.num_pd_names < ARRAY_SIZE(perf_pds))
> +				perf_pds[perf_data.num_pd_names++] =3D names[i];
> +		}

[Severity: Low]
Should the return value of of_property_read_string_array() be checked
for errors and compared against the power-domains count?

If power-domain-names is malformed (for example -EILSEQ after "gx") or
omits a non-GX entry, the loop leaves perf_data.num_pd_names at 0 or
incomplete.  dev_pm_domain_attach_by_name(&pdev->dev, "gx") still
matches index 0, and devm_pm_domain_attach_list() returns 0 when
num_pd_names is 0, silently skipping the rail and MX OPP domains.

> +
> +		pd =3D dev_pm_domain_attach_by_name(&pdev->dev, "gx");
> +		if (IS_ERR_OR_NULL(pd)) {
> +			kfree(a5xx_gpu);
> +			return pd ? ERR_CAST(pd) : ERR_PTR(-ENODEV);
> +		}
> +
> +		a5xx_gpu->gxpd =3D pd;

[Severity: High]
Does attaching gxpd without devres leak the virtual genpd device and
turn deferred probe retries into permanent -EEXIST failures?

Later paths such as qcom_ubwc_config_get_data() in a5xx_gpu_init() (when
SMEM is not yet available) or dev_pm_opp_of_find_icc_paths() in
adreno_bind() return -EPROBE_DEFER without calling a5xx_destroy().
Because genpd_dev_pm_attach_by_id() registers the virtual device with
the fixed name genpd:<index>:<dev_name(dev)>, leaving gxpd attached
causes device_register() on the next probe attempt to fail with -EEXIST,
preventing the MSM DRM component from binding.

Registering a devm cleanup action for gxpd (and calling a5xx_destroy()
on error paths) avoids the leak.

> +
> +		ret =3D devm_pm_domain_attach_list(&pdev->dev, &perf_data,
> +						 &a5xx_gpu->pd_list);
> +		if (ret < 0) {
> +			dev_pm_domain_detach(pd, true);
> +			kfree(a5xx_gpu);
> +			return ERR_PTR(ret);
> +		}

[Severity: Medium]
Does attaching gxpd before the rail and MX domains invert the system
suspend and resume power sequence?

Attaching gxpd first without a device link ordering it after cpr and mx
places the virtual devices on dpm_list as gxpd -> cpr -> mx ->
pdev->dev.  During dpm_resume_noirq(), genpd_finish_resume() walks
dpm_list forward and enables gpu_gx_gdsc before cpr (and its parent
VDDCX on SDM630/SDM660) and mx (VDDMX) are powered on, risking GDSC
enable timeouts or hangs.  Similarly, if the GPU was active entering
suspend, device_prepare() holds a pm_runtime_get_noresume() reference on
gxpd so dpm_suspend_noirq() powers off mx and cpr before gxpd.

Attaching the rail and MX domains before gxpd keeps them ahead of gxpd
on dpm_list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D3
