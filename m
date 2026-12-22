Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0CE606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y45MfnEX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19A1010E613;
	Tue, 22 Dec 2026 21:32:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51B4410E613
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:32:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 196EA43AA4;
 Tue, 22 Dec 2026 21:32:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD60A1F00AC4;
 Tue, 22 Dec 2026 21:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797975165;
 bh=SeysF28gsdgRAARc+2XK8syjUTcOjYAGapKwch5SSFA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Y45MfnEXQYxhomsmgGY/mRnwA+8djqzCuHFmeZDxsrWGEoDvrjHdSy/vWsZdj+/ll
 Wt6AEgYV7ji4Pq/ne6xjWjlvm+DT5kaRrqblauGpzXcuaiVMtayKUFVSsSSnv2Kl9+
 cLRIWhHW6dq1Jd+kaBlz8T6Oh7/XRxNyFfTz1Jk4e7imcG14DG7iJKHGwinkvlbgv7
 zrVFjgEGRptJ1GIOYUoDH+gFdyCaBPrlWJQFgZ9cU+V13g7JoDQaIyBe5ugVD1ZdLZ
 qUGw8fDD18gejfEfM1JzoDzqIbbF8uf52Jdp6mVagd9su0//jtqnl4YY669L3xDXGO
 FDA4yYnfoHPGQ==
Message-ID: <sashiko-outbox-285048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/gma500: bound the Oak Trail suspend and resume
 waits
To: "Alexander Kamanin" <alex@kmn.io>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222212100.3012608-3-alex@kmn.io>
References: <20261222212100.3012608-1-alex@kmn.io>
 <20261222212100.3012608-3-alex@kmn.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:32:44 +0000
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
- [Medium] drm/gma500: oaktrail_power_down() clobbers other bits in
  PSB_PM_SSC
--

commit b3e776b2be6568f53ad07707111e7b636f1dc4fa
Author: Alexander Kamanin <alex@kmn.io>

drm/gma500: bound the Oak Trail suspend and resume waits

This commit replaces unbounded polling loops for the panel power
sequencer and display power island on Oak Trail with read_poll_timeout()
helpers that log an error on timeout.

> diff --git a/drivers/gpu/drm/gma500/oaktrail_device.c b/drivers/gpu/drm/g=
ma500/oaktrail_device.c
> index 5e224a23c736f..50caa28a18cca 100644
> --- a/drivers/gpu/drm/gma500/oaktrail_device.c
> +++ b/drivers/gpu/drm/gma500/oaktrail_device.c

[ ... ]

> @@ -374,23 +396,13 @@ static void oaktrail_init_pm(struct drm_device *dev)
>  static int oaktrail_power_down(struct drm_device *dev)
>  {
>  	struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
> -	u32 pwr_mask ;
> -	u32 pwr_sts;
> =20
>  	if (!dev_priv->ospm_base)
>  		return 0;
> =20
> -	pwr_mask =3D PSB_PWRGT_DISPLAY_MASK;
> -	outl(pwr_mask, dev_priv->ospm_base + PSB_PM_SSC);
> +	outl(PSB_PWRGT_DISPLAY_MASK, dev_priv->ospm_base + PSB_PM_SSC);

[Severity: Medium]
Does this outl() clobber the other power-gating fields in PSB_PM_SSC?

PSB_PWRGT_DISPLAY_MASK covers only bits 3:2 (0xc) of PSB_PM_SSC, where
0 requests power-on as in oaktrail_power_up()'s read-modify-write.
Writing PSB_PWRGT_DISPLAY_MASK directly zeroes all other island fields
on suspend, requesting power-on for other power-gated subsystems.

Reading PSB_PM_SSC and setting PSB_PWRGT_DISPLAY_MASK before writing it
back would preserve the other islands.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222212100.3012=
608-1-alex@kmn.io?part=3D2
