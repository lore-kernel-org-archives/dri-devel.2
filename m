Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6934B606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 16:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EL+4G5Bn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BFD510E0A9;
	Sat, 26 Dec 2026 16:29:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39D9810E0A9
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 16:29:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 352BB60E57;
 Sat, 26 Dec 2026 16:29:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD881F000DB;
 Sat, 26 Dec 2026 16:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798302583;
 bh=c1lkBOxPJ3cTM4/2sfjfT9yr/WptqaqRmCB/vi0IZpg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EL+4G5BnR9ONYfxnR+KdlJ7xFhjpPKifqOGvzbE5LzxjDeR00SAZRkQXrGf91+6pD
 TPDY4jcuCy45Xne8pQuGvyVZw58ri5+2tizg0KudSfv2EQIx4N6jUbx2F42bcO1arK
 f9iiba12Fao2petgTYB6Wouk2p/XHnP1D+NbAWvt7Yu3yJ4lfMHrhpdPF6BNS2QJhz
 J8G8/1WcjSbMLUZK1FBPHLYGlBsT3W6Vje06BJPAJmBj4iNpD3ST59dB2qjP9OGRcd
 jTt3/z1/macBPIA4nFgUeV7fo/9GgXF3sfLD0ps9y/DdA/E1E6PYnrv60ffafaXCLp
 KyZS+DIhr1xrQ==
Message-ID: <sashiko-outbox-289090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau: Support reclocking on gv11b
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-gv11b-devfreq-v1-1-ba291b05db47@gmail.com>
References: <20261226-gv11b-devfreq-v1-1-ba291b05db47@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 16:29:43 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/nouveau: gv11b_clk_new() SKU check via clk_get_rate()
  breaks probe
--

commit 4451f5185671bc56a045bdbf349d0c9caa0908df
Author: Aaron Kling <webgeek1234@gmail.com>

drm/nouveau: Support reclocking on gv11b

This commit adds a clk subdev for GV11B using the GP10B clock callbacks
and a GV11B-specific pstate table, selecting between two SKU frequency
ceilings based on the GPU clock rate.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gv11b.c b/drivers/gp=
u/drm/nouveau/nvkm/subdev/clk/gv11b.c
> new file mode 100644
> index 0000000000000..c07a2ef5b7f36
> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gv11b.c

[ ... ]

> +int
> +gv11b_clk_new(struct nvkm_device *device, enum nvkm_subdev_type type, in=
t inst,
> +	      struct nvkm_clk **pclk)
> +{
> +	struct nvkm_device_tegra *tdev =3D device->func->tegra(device);
> +	const struct nvkm_clk_func *func;
> +	struct gp10b_clk *clk;
> +	int ret, i;
> +
> +	/* BPMP default is max clock, so this effectively gets max frequency */
> +	switch (clk_get_rate(tdev->clk) / GK20A_CLK_GPC_MDIV) {
> +	/* P2888, full spec */
> +	case 1377000:
> +		func =3D &gv11b_clk;
> +		break;
> +	/* P3668, lower max clock */
> +	case 1109250:
> +		func =3D &gv11b_p3668_clk;
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}

[Severity: High]
Can this clk_get_rate() check break GPU probe on driver reload or on
other GV11B SKUs?

clk_get_rate() returns the currently programmed rate, not the maximum.
Once devfreq lowers gpcclk while idle, unbinding leaves that rate intact
because nvkm_device_tegra_new() only raises it to ULONG_MAX when it is
zero, so re-probe hits default and returns -EOPNOTSUPP.

In nvkm_device_ctor(), only -ENODEV is ignored as an absent subdevice;
-EOPNOTSUPP aborts the entire GPU probe.  That also regresses boot on any
GV11B SKU or BPMP configuration whose initial rate is not 1377000 or
1109250 kHz.

clk_round_rate(tdev->clk, ULONG_MAX) queries BPMP for the maximum rate
regardless of the current frequency.  If default is changed to return
-ENODEV for unrecognized SKUs, dev_to_gk20a_devfreq() will also need to
check drm->nvkm->clk for NULL before dereferencing gp10b_clk(clk).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-gv11b-devf=
req-v1-1-ba291b05db47@gmail.com?part=3D1
