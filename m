Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A20606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pof9aPB7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DFAE10E303;
	Wed, 30 Dec 2026 16:20:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A231810E303
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:20:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CC6C1601F9;
 Wed, 30 Dec 2026 16:20:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7260B1F000DA;
 Wed, 30 Dec 2026 16:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798647631;
 bh=sYd917tpikzIaUwOqvCLIj5jLrqZgvTFd+TFgMbkUC0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Pof9aPB7Lwqptw3dmEuDpx9WLLy66Q7OStw2o70X9kyTEkpK1qdb85Tm/v5fp3HVo
 jGnrN+ASUQ6FB/yyLZrs0z5EzRQeYtj3yiXN6Y0nNMsqEl3VnL8Nlo7ZJbO1/Q81+H
 NKzBvgiTaCkNbCzUUvUE/teorqmtwdB1sO6SQHxo116F7hIL3tWQs4lHIlTGTEqV0b
 Ik24xLLNEbg1Tc+nNK+55GFD86ds3T189WTvFYVcm53vYAcw8l3vX6/nZkPgSwfXeL
 zG5+WrUR+x+I8m3xBXrNEVCgYSPzRSbBfitrvRjdgUkd63TCSiyyBa1T848eMYqqiX
 NfOlcoeSBaxBw==
Message-ID: <sashiko-outbox-293060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/disp: honour the display fuse on GB20x
To: =?utf-8?b?Sm/Do28gTWVzc2lhcyBMaW1hIFBlcmVpcmE=?= <jmessiaslp856@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230160606.27636-1-jmessiaslp856@gmail.com>
References: <20261230160606.27636-1-jmessiaslp856@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 16:20:31 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: gb202_disp_new() reads display fuse before FSP
  boot wait
--

commit e5c2db2b4d37c6c4f67bd7d2ffe5bc2fcc2a1841
Author: Jo=C3=A3o Messias Lima Pereira <jmessiaslp856@gmail.com>

drm/nouveau/disp: honour the display fuse on GB20x

This commit checks NV_FUSE_STATUS_OPT_DISPLAY in gb202_disp_new() and
returns -ENODEV when bit 0 is set, preventing display engine creation on
displayless GB20x GPUs.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/538

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gb202.c
> index d0360610f9fad..3b104f8e4aa89 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> @@ -183,9 +183,30 @@ gb202_gsp_disp =3D {
>  	.gsp.hdmi_infoframe_vsi =3D gb202_sor_hdmi_infoframe_vsi,
>  };
> =20
> +/* NV_FUSE_STATUS_OPT_DISPLAY: bit 0 is set when display is fused off. */
> +#define GB202_FUSE_STATUS_OPT_DISPLAY 0x820c04
> +
> +static bool
> +gb202_disp_fused_off(struct nvkm_device *device)
> +{
> +	u32 fuse =3D nvkm_rd32(device, GB202_FUSE_STATUS_OPT_DISPLAY);
> +
> +	/* A failed read says nothing about the fuse, so keep display. */
> +	if (fuse =3D=3D 0xffffffff || (fuse & 0xfff00000) =3D=3D 0xbad00000)
> +		return false;
> +
> +	return fuse & 0x00000001;
> +}
> +
>  int
>  gb202_disp_new(struct nvkm_device *device, enum nvkm_subdev_type type, i=
nt inst,
>  	       struct nvkm_disp **pdisp)
>  {
> +	/* GB20x has no devinit subdev to disable a fused-off display engine. */
> +	if (gb202_disp_fused_off(device)) {
> +		nvdev_debug(device, "display is fused off\n");
> +		return -ENODEV;
> +	}
> +
>  	return r535_disp_new(&gb202_gsp_disp, device, type, inst, pdisp);
>  }

[Severity: Medium]
Can gb202_disp_new() read NV_FUSE_STATUS_OPT_DISPLAY before FSP secure
boot has completed?

gb202_disp_new() runs during nvkm_device_ctor(), whereas
gb202_fsp_wait_secure_boot() only runs later in nvkm_device_preinit() ->
nvkm_fsp_preinit().  Pre-GH100 GPUs check the display fuse in
nvkm_devinit_post() after firmware boot completes.

After a cold reset or D3cold wakeup on a displayless GB20x GPU, a
0xbadxxxxx or 0xffffffff read from 0x820c04 causes gb202_disp_fused_off()
to leave display enabled without re-checking after nvkm_fsp_preinit(), so
r535_disp_oneinit() later halts GSP-RM and fails probe with -110.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230160606.2763=
6-1-jmessiaslp856@gmail.com?part=3D1
