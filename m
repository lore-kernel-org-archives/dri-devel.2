Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1345160A381F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFAZ5E+Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 803E810E7A5;
	Tue,  8 Dec 2026 16:02:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A167310E7A5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:02:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6A34A44433;
 Tue,  8 Dec 2026 16:02:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC711F00A11;
 Tue,  8 Dec 2026 16:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745732;
 bh=iy3BsOdJFr1csYUnOkxbuyQUV1s+CCXQmE7iL9zL5fo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FFAZ5E+ZTMJhBBmcXkxnIVDdIhHNzuz/NG176/nOn3m7C4LgLK0ppYODz7WOwpMvz
 n69RqW3owO8NNB9U79Zt7RZ81CAmqHxMb0WJ9sPwkIxzTZGJLv0w6HGrO0ky7erjQp
 fxUDHm22fv25H2jMPCq5JMsK/vfpmMk8tdMzBDDMmzeqz0rb1fdlZzpLAyMW4zkmlD
 4YbuoWi5Ny0gcNzBVJXjIyihxCRrgNxRDaBdoJ3sSRDNKhtZMp+Ejsjui6YMd1i2S8
 3z7T/x07Kt0hwrzjp5kOMW3axPL09X5Obhi27zMNZtXe8uaSHUIGKrWb3V6fbJusjk
 jdB9sH/L7784A==
Message-ID: <sashiko-outbox-256978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/omapdrm: Handle NULL dereference in
 omap_irq_wait_init()
To: Syh-Xiong <1850029304@qq.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_FADC9C4AD2E448C6FF5D2D17F4FBA13EF509@qq.com>
References: <tencent_FADC9C4AD2E448C6FF5D2D17F4FBA13EF509@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:02:11 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/omapdrm: omap_crtc_set_enabled() skips DISPC wait on
  allocation failure
- [Low] drm/omapdrm: missing Fixes trailer for omap_irq_wait_init() bug
  fix
--

commit 80f6fbaa3ba3d1ba5eb340ac3e6835f959578302
Author: Syh-Xiong <1850029304@qq.com>

> drm/omapdrm: Handle NULL dereference in omap_irq_wait_init()
>
> kzalloc_obj() may return a NULL pointer to wait, causing NULL pointer
> dereferences of wait->irqmask and wait->count. The only caller,
> omap_crtc_set_enabled(), then passes the pointer to omap_irq_wait(),
> which dereferences wait->wq again.
>
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

[Severity: Low]
This fixes a NULL pointer dereference in omap_irq_wait_init().  Should
this include:

  Fixes: f5f9454c2145 ("staging: drm/omap: use omapdss low level API")

> diff --git a/drivers/gpu/drm/omapdrm/omap_crtc.c b/drivers/gpu/drm/omapdr=
m/omap_crtc.c
> index a9f6a76ebb5e7..8691acdbbed9a 100644
> --- a/drivers/gpu/drm/omapdrm/omap_crtc.c
> +++ b/drivers/gpu/drm/omapdrm/omap_crtc.c
> @@ -166,10 +166,14 @@ void omap_crtc_set_enabled(struct drm_crtc *crtc, b=
ool enable)
>  	dispc_mgr_enable(priv->dispc, channel, enable);
>  	omap_crtc->enabled =3D enable;
> =20
> -	ret =3D omap_irq_wait(dev, wait, msecs_to_jiffies(100));
> -	if (ret) {
> -		dev_err(dev->dev, "%s: timeout waiting for %s\n",
> -				omap_crtc->name, enable ? "enable" : "disable");
> +	if (!wait)
> +		dev_warn(dev->dev, "failed to allocate wait object.\n");
> +	else {
> +		ret =3D omap_irq_wait(dev, wait, msecs_to_jiffies(100));
> +		if (ret) {
> +			dev_err(dev->dev, "%s: timeout waiting for %s\n",
> +					omap_crtc->name, enable ? "enable" : "disable");
> +		}
>  	}
> =20
>  	if (omap_crtc->channel =3D=3D OMAP_DSS_CHANNEL_DIGIT) {

[Severity: Medium]
Is it safe to skip omap_irq_wait() when wait is NULL?

On CRTC disable, dispc_mgr_enable() does not stop DISPC synchronously;
hardware keeps scanning out until the current frame finishes.  Returning
without waiting lets callers such as dpi_bridge_disable() disable clocks
and regulators while DISPC is still active.

It also lets omap_atomic_commit_tail() unpin and release the old
framebuffer's TILER mappings while DISPC DMA is still reading them.  On
OMAP_DSS_CHANNEL_DIGIT enable, skipping the wait clears
omap_crtc->ignore_digit_sync_lost before the first frame completes.

Since omap_irq_wait_init() and omap_irq_wait() are only called as a
matched synchronous pair in omap_crtc_set_enabled(), allocating struct
omap_irq_wait on the stack instead of with kzalloc_obj() would remove
the allocation failure path altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_FADC9C4AD2E=
448C6FF5D2D17F4FBA13EF509@qq.com?part=3D1
