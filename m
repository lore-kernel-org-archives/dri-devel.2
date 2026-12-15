Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C3E606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CskXzH2i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB37010E8C7;
	Tue, 15 Dec 2026 09:21:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34DDC10E8C7
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:21:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ADC90609F4;
 Tue, 15 Dec 2026 09:21:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5386D1F01564;
 Tue, 15 Dec 2026 09:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797326500;
 bh=ljA06G236HuLF8RlX8ueeHIo88X3KCyq9QK8KSm5Fj8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CskXzH2iWX1TO7JcaJ9Z5/i7GHi5C4mS8yjt2yhTObTdo90yvxgN/N5KkaGmEL17i
 hdg+KK4wPpbggXEuGMYo97uQCwnNxofMTUpy7ORKkn5kNnyKeiSbMC72Tz4qzoLlVx
 hubf1RAp5ewC/DOMREkODQABs03/JzwGzU68O+8Hm6/MaBNcogdofLC+UsxayUYj8s
 /2c9Y/vOBoqeDrajrX/DhXeheHmOpJCbBIdPh8oPUy6u5vEv+Tt8pflEHWwbk3I0p2
 GFs61du8Iv5oz4cF2aw3DYvBDu+9akLVarlJ0iU+70phawAteAcRQeE7UlagHkgS6/
 isrs6zz+Qr+KA==
Message-ID: <sashiko-outbox-270296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/mediatek: ovl: Disable the interrupt at probe
To: "Karp Arabachyan" <karpacho8@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-mtk-drm-probe-order-v1-1-67d5723e5fba@gmail.com>
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
 <20261215-mtk-drm-probe-order-v1-1-67d5723e5fba@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:21:40 +0000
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
- [High] drm/mediatek: unclocked/unpowered MMIO writes in
  mtk_disp_ovl_probe()
--

commit 91a53a7905a38d6088dc8406a27bff9780e9fcfc
Author: Karp Arabachyan <karpacho8@gmail.com>

drm/mediatek: ovl: Disable the interrupt at probe

This commit disables and clears OVL interrupts in mtk_disp_ovl_probe() befo=
re
requesting the IRQ, preventing a bootloader-enabled frame done interrupt fr=
om
firing before the CRTC is initialized.

> diff --git a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c b/drivers/gpu/drm/me=
diatek/mtk_disp_ovl.c
> index efa19d02ccc14..eab5013b2f6fb 100644
> --- a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
> +++ b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
> @@ -637,6 +637,14 @@ static int mtk_disp_ovl_probe(struct platform_device=
 *pdev)
>  	priv->data =3D of_device_get_match_data(dev);
>  	platform_set_drvdata(pdev, priv);
> =20
> +	/*
> +	 * Disable and clear pending interrupts: the vblank callback is
> +	 * registered when the crtc is created, before it has a state, and a
> +	 * bootloader showing a splash screen may have left the interrupt on.
> +	 */
> +	writel(0x0, priv->regs + DISP_REG_OVL_INTEN);
> +	writel(0x0, priv->regs + DISP_REG_OVL_INTSTA);

[Severity: High]
Can these writes hit a clock-gated or powered-down OVL block?

priv->clk is only fetched with devm_clk_get() in mtk_disp_ovl_probe() and is
not enabled until mtk_ovl_clk_enable() runs later during CRTC setup.  On an
OVL block left disabled by the bootloader, the clock is still gated at prob=
e.

On MT2701/MT7623, the OVL DT node also has no power-domains property, so the
DISP power domain may be off with AXI bus protection asserted.  Accessing
these registers unclocked or unpowered can silently drop the writes or cause
a bus stall or SError abort during probe.

Using IRQ_NOAUTOEN until vblank is enabled, or deferring vblank_cb
registration until after CRTC initialization, would avoid touching OVL
registers during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mtk-drm-pr=
obe-order-v1-0-67d5723e5fba@gmail.com?part=3D1
