Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14AB606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFbnUmRk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 264F710E445;
	Thu, 17 Dec 2026 16:23:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 440FE10E7AF
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:23:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D057432ED;
 Thu, 17 Dec 2026 16:23:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D239C1F000D9;
 Thu, 17 Dec 2026 16:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797524597;
 bh=SIKE4GJ+awjHv0PYfeczoZsgIqHgcTGMOMZLkKwOIEI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SFbnUmRkqGO29XnapER4J86BmFvaJtuAclpHtParFtugUvyo7BGNPyhYZfuqj1KkN
 NZLORiFxx+eMYx5jDCnXegRHW2PicSBNRKIx5rG5Jcn1Li9FL9AaKkrlVO7IsZ9Sx5
 5ta/z93FwIbG5Lm4SV5W4WmirzN6uQ97ltxywyce9Ps+BuyRfBnaThUz8NY1wFdb4D
 wD3qD0la+xJ9PSJevE1Cg2vQ6SrhyvE8WjRkfpIp5hsrL7XntTRmxkBH/CLNPB9WrI
 jj0C2FSdauFMfLafT00QlYVMBFaR6hPT888VBC9YZZWbZ+psz9GLMITUmuYD9JQ+s/
 C7UHg1twl1BNQ==
Message-ID: <sashiko-outbox-275646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/bridge: samsung-dsim: Unregister the TE
 interrupt before detaching
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261217160917.2405309-2-m.szyprowski@samsung.com>
References: <20261217160917.2405309-1-m.szyprowski@samsung.com>
 <CGME20261217160926eucas1p1646fe091fa497246c627650faf4c1d28@eucas1p1.samsung.com>
 <20261217160917.2405309-2-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:23:17 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/bridge: samsung-dsim: stale te_gpio used in detach teardown
--

commit c42f6d064cd28e7c81f2b5f5038e51a995bb88a9
Author: Marek Szyprowski <m.szyprowski@samsung.com>

drm/bridge: samsung-dsim: Unregister the TE interrupt before detaching

This commit moves samsung_dsim_unregister_te_irq() to the start of
samsung_dsim_host_detach(), before invoking pdata->host_ops->detach().

> diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/brid=
ge/samsung-dsim.c
> index 480e568dd2c9d..ebb7e8571c50f 100644
> --- a/drivers/gpu/drm/bridge/samsung-dsim.c
> +++ b/drivers/gpu/drm/bridge/samsung-dsim.c
> @@ -1989,13 +1989,17 @@ static int samsung_dsim_host_detach(struct mipi_d=
si_host *host,
>  	struct samsung_dsim *dsi =3D host_to_dsi(host);
>  	const struct samsung_dsim_plat_data *pdata =3D dsi->plat_data;
> =20
> +	/*
> +	 * The TE interrupt handler may use objects owned by the DRM device,
> +	 * which can be torn down by the detach hook. Stop it first.
> +	 */
> +	samsung_dsim_unregister_te_irq(dsi);
> +
>  	if (pdata->host_ops && pdata->host_ops->detach)
>  		pdata->host_ops->detach(dsi, device);

[Severity: High]
Can pdata->host_ops->detach() still use the stale dsi->te_gpio after
samsung_dsim_unregister_te_irq() releases it?

samsung_dsim_unregister_te_irq() calls free_irq() and gpiod_put() without
clearing dsi->te_gpio.  When pdata->host_ops->detach() shuts down an active
display (e.g. via drm_atomic_helper_shutdown()), runtime suspend in
samsung_dsim_atomic_post_disable() calls samsung_dsim_disable_irq().

Because dsi->te_gpio is still non-NULL, samsung_dsim_disable_irq() passes t=
he
released descriptor to gpiod_to_irq() and calls disable_irq() on the
already-freed IRQ, unbalancing desc->depth and risking a use-after-free if
the GPIO controller unbinds.

If a video-mode DSI device later attaches and detaches without re-registeri=
ng
a TE GPIO, the stale pointer also causes a second free_irq() and gpiod_put(=
),
underflowing the GPIO device and module refcounts.

Clearing dsi->te_gpio =3D NULL in samsung_dsim_unregister_te_irq() (and
synchronizing with samsung_dsim_enable_irq() and samsung_dsim_disable_irq())
would avoid these stale uses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217160917.2405=
309-1-m.szyprowski@samsung.com?part=3D1
