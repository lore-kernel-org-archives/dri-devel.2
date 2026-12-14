Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E34606A687
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYc8HmA7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B05D10F8F5;
	Mon, 14 Dec 2026 17:38:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0445510F90E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:38:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7D2A361B5E;
 Mon, 14 Dec 2026 17:38:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20CB91F00936;
 Mon, 14 Dec 2026 17:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269883;
 bh=3IgcxPLb2I+O1rfu/9M7/Pgt89QeIQmpqVXQoo+v3nY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZYc8HmA7FbuT5+VKYJ9ZXoWhqW3/1nwfI9exJykLkjkr8uDhCkWNu4KDcqUl+s7Qu
 q2r4x9Jvu6gR/+HFhvMIobLlutYP/MM/0Yi8CWF03CbIXYy0OP3MTp+5Qjke90hH4D
 +pW4cmS9LvcClVSOcA7m66z7BCIczFZ7uNcGf4Z0zTVlrgiQtgDntQ0KMDvmTHfmeb
 ukInX2SmvM6DNFxv/mSqiVkRu5P+nGTfBgyUuI1OqYUjJVox2jrExzTFO49R1H5IxQ
 elmamo7m6Yvv3L7qGF4LVF6efsvnKJtTtYum/0d8r6yLeDr/lvefhs3/KXEJONsBZW
 aHqfO+sS9XzgQ==
Message-ID: <sashiko-outbox-269176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] drm/nouveau/gr: Prefer R580 graphics firmware
 on GV100
To: jedace07 <jedacev07@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <179726111636.85809.17524752164287983521@gmail.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
 <179726111636.85809.17524752164287983521@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:38:02 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau: provisional unpublished -580.bin MODULE_FIRMWARE
  ABI in gv100.c
- [Medium] drm/nouveau: prioritizes untested R580 GR firmware without
  post-load fallback
- [Medium] drm/nouveau/gr: 60s sysfs fallback probe stall per GV100 GPU
  on missing -580
- [Low] drm/nouveau/acr: failed ver=3D580 probe deletes NvAcrWpr
  placeholders
--

commit 330bb4c4bc6b94b02a47ca213b02606fc5b05205
Author: jedace07 <jedacev07@gmail.com>

drm/nouveau/gr: Prefer R580 graphics firmware on GV100

This commit declares twelve provisional -580.bin graphics firmware files
for GV100 and prepends a version 580 entry ahead of version 0 in
gv100_gr_fwif[].

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c b/drivers/gpu=
/drm/nouveau/nvkm/engine/gr/gv100.c
> index 883adc7f0b453..0d084fa526595 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
> @@ -315,6 +315,19 @@ gv100_gr =3D {
>  	}
>  };
> =20
> +MODULE_FIRMWARE("nvidia/gv100/gr/fecs_bl-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/fecs_inst-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/fecs_data-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/fecs_sig-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_bl-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_inst-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_data-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_sig-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/sw_ctx-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/sw_nonctx-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/sw_bundle_init-580.bin");
> +MODULE_FIRMWARE("nvidia/gv100/gr/sw_method_init-580.bin");
> +
>  MODULE_FIRMWARE("nvidia/gv100/gr/fecs_bl.bin");
>  MODULE_FIRMWARE("nvidia/gv100/gr/fecs_inst.bin");
>  MODULE_FIRMWARE("nvidia/gv100/gr/fecs_data.bin");

[Severity: Medium]
Should provisional -580.bin paths that are absent from linux-firmware be
exported via MODULE_FIRMWARE()?

Embedding non-existent paths in nouveau.ko .modinfo triggers missing-firmwa=
re
warnings or packaging failures in initramfs builders such as dracut and
mkinitcpio on any system packaging nouveau, even without GV100 hardware.

Baking the NVIDIA major branch number 580 into gv100_gr_fwif[] also locks in
a provisional -580.bin and NvGrFw=3D580 ABI that conflicts with sequential
fwif versioning (as in gp102_sec2_fwif) and cannot distinguish later R580
point releases.

For local testing, nvkm_firmware_load() already supports NvGrFwVer=3D580
against the existing version 0 entry without adding MODULE_FIRMWARE()
declarations.

> @@ -330,6 +343,7 @@ MODULE_FIRMWARE("nvidia/gv100/gr/sw_method_init.bin");
> =20
>  static const struct gf100_gr_fwif
>  gv100_gr_fwif[] =3D {
> +	{ 580, gm200_gr_load, &gv100_gr, &gp108_gr_fecs_acr, &gp108_gr_gpccs_ac=
r },
>  	{  0, gm200_gr_load, &gv100_gr, &gp108_gr_fecs_acr, &gp108_gr_gpccs_acr=
 },
>  	{ -1, gm200_gr_nofw },
>  	{}

[Severity: Medium]
Can putting untested R580 firmware ahead of version 0 break GV100
initialization with no automatic fallback?

During construction, gm200_gr_load() -> nvkm_acr_lsfw_load_bl_inst_data_sig=
()
stores lsfw->sig raw without checking its size or format against
struct lsf_signature_v1.  Once those files load, nvkm_firmware_load() commi=
ts
to version 580 and exits its retry loop.

Later, gp102_acr_wpr_build() populates WPR headers with the version 3
signature while ACR HS ucode_load.bin, SEC2 RTOS, and the hardcoded
gv100_grctx_pack_sw_veid_bundle_init table remain on legacy versions.

If authentication, SEC2 bootstrap in gf100_gr_init_ctxctl_ext(), or GR init
fails when -580.bin files are present, GV100 graphics initialization fails
permanently unless the user manually passes NvGrFw=3D0.

Also, both entries pass identical driver, ACR, and SEC2 descriptors, which
conflicts with the commit message's rationale for splitting filenames to
avoid breaking older kernels.

[Severity: Medium]
Will probing the missing -580.bin files ahead of version 0 introduce a
60-second probe stall per GV100 GPU?

gm200_gr_load() -> nvkm_acr_lsfw_load_bl_inst_data_sig() ->
nvkm_firmware_load_name() -> nvkm_firmware_get() calls
firmware_request_nowarn(), which omits FW_OPT_NOFALLBACK_SYSFS unlike
request_firmware_direct().

On kernels with CONFIG_FW_LOADER_USER_HELPER_FALLBACK or
force_sysfs_fallback=3D1 and no userspace firmware uevent handler, a missing
fecs_bl-580.bin enters firmware_fallback_sysfs() and blocks for the
60-second loading_timeout before falling back to version 0.

Because nouveau_drm_pci_driver probes sequentially, this stalls boot by
60 seconds per GV100 GPU on multi-GPU hosts.

[Severity: Low]
Does a failed version 580 probe break NvAcrWprCompare=3D1 by deleting
pre-added WPR placeholders?

When NvAcrWpr is configured, nvkm_acr_ctor_wpr() calls gp102_acr_wpr_parse()
to pre-add placeholder nvkm_acr_lsfw entries (func =3D=3D NULL) in referenc=
e WPR
order, and nvkm_acr_lsfw_add() reuses them in place to preserve that order.

On the failing version 580 attempt, nvkm_acr_lsfw_load_bl_inst_data_sig()
claims the FECS placeholder and then calls nvkm_acr_lsfw_del() on -ENOENT,
unlinking and freeing it instead of restoring func and falcon to NULL.

When version 0 is retried, nvkm_acr_lsfw_add() appends FECS to the tail of
acr->lsfw after GPCCS and SEC2, breaking the layout comparison for
NvAcrWprCompare=3D1 unless NvGrFw=3D0 is also passed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179726111635.85809.=
18138761194638772466@gmail.com?part=3D2
