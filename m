Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CF3606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3UTeT4r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B749F10E87E;
	Thu, 31 Dec 2026 20:43:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D89510EF3A
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:43:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDAC2407B7;
 Thu, 31 Dec 2026 20:43:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD4E1F000C4;
 Thu, 31 Dec 2026 20:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749785;
 bh=dAn8HF7x+zr9w3ARl7vw2Dy4OaP4lJVpxOoCs1UdfwE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b3UTeT4rfvcQOrNcDYIlWRKFaTpUk+Y1tUiUjvDmLVUW3LU/Vpz2EHwi6ozFAcSsU
 FAh0WmIvUNUPSleZfDk3+KirSjxY46yye7c4VzcLV31C3ERML3bo3E/Ed7Ey5liph8
 cjQwF5QzuPnYf48isA1svKiWUQ5cibf84/EKD0WYOPgZAqEBd2mBygl27bLVr+IK8Y
 0eVJDfHhOMCeH73veBqWumb9bGzjZ4pu0JuZF/uecXmWoiVcYjfR4apmMo2QJwroPp
 8tqsyUPQYLQA3qWlrpeSX2skbm7qljYleu0whybCvFoDzWH+2ju315iRY/++eU8xqm
 6SgwUUfgHDouQ==
Message-ID: <sashiko-outbox-294257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: cdns-mhdp8546: free IRQ and cancel hpd_work
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231203049.3227775-1-0xbeac@gmail.com>
References: <20261231203049.3227775-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:43:05 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: cdns-mhdp8546: hpd_work cancelled too late in
  cdns_mhdp_remove()
- [Low] drm/bridge: cdns-mhdp8546: commit message misstates exclusive
  IRQ as shared
--

commit 8107bd848529fe802b57ba169b5530f28c663578
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/bridge: cdns-mhdp8546: free IRQ and cancel hpd_work

This commit frees the platform IRQ before bridge teardown in
cdns_mhdp_remove() and switches flush_work() to cancel_work_sync() for
hpd_work.

> cdns_mhdp_remove() flushes hpd_work but leaves the shared IRQ
> registered until devres teardown.

[Severity: Low]
Is this IRQ actually shared?  cdns_mhdp_probe() requests it with
devm_request_threaded_irq() using IRQF_ONESHOT only, without IRQF_SHARED.

> diff --git a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c b/driver=
s/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
> index f47717bd10798..7192849aa2d2e 100644
> --- a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
> +++ b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
> @@ -2403,7 +2403,11 @@ static void cdns_mhdp_remove(struct platform_devic=
e *pdev)
>  {
>  	struct cdns_mhdp_device *mhdp =3D platform_get_drvdata(pdev);
>  	unsigned long timeout =3D msecs_to_jiffies(100);
> -	int ret;
> +	int irq, ret;
> +
> +	irq =3D platform_get_irq(pdev, 0);
> +	if (irq > 0)
> +		devm_free_irq(&pdev->dev, irq, mhdp);
> =20
>  	drm_bridge_remove(&mhdp->bridge);
> =20
> @@ -2433,7 +2437,7 @@ static void cdns_mhdp_remove(struct platform_device=
 *pdev)
>  	pm_runtime_disable(&pdev->dev);
> =20
>  	cancel_work_sync(&mhdp->modeset_retry_work);
> -	flush_work(&mhdp->hpd_work);
> +	cancel_work_sync(&mhdp->hpd_work);
>  	/* Ignoring mhdp->hdcp.check_work and mhdp->hdcp.prop_work here. */
>  }

[Severity: Medium]
Can an already-queued hpd_work still race with bridge and hardware
teardown here?

devm_free_irq() stops future interrupts from scheduling hpd_work, but
leaves any work item queued just before devm_free_irq() running while
cdns_mhdp_remove() tears down the bridge, firmware, PHY, and runtime PM:

CPU0                              kworker
cdns_mhdp_remove()
  /* IRQ queued hpd_work earlier */
  devm_free_irq(...)
  drm_bridge_remove(&mhdp->bridge)
    mutex_destroy(&bridge->hpd_mutex)
  cdns_mhdp_set_firmware_active(..., false)
  phy_exit(mhdp->phy)
  pm_runtime_put_sync(...)
                                  cdns_mhdp_hpd_work()
                                    cdns_mhdp_update_link_status()
                                      /* MMIO/mailbox, phy_configure() */
                                    drm_bridge_hpd_notify()
                                      mutex_lock(&bridge->hpd_mutex)
                                        <-- use of destroyed mutex
  cancel_work_sync(&mhdp->hpd_work)

This lets cdns_mhdp_hpd_work() touch MMIO registers and PHY after power
and firmware are shut down, and lock bridge->hpd_mutex after
drm_bridge_remove() has destroyed it.

Moving cancel_work_sync(&mhdp->hpd_work) right after devm_free_irq() and
before drm_bridge_remove() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203049.3227=
775-1-0xbeac@gmail.com?part=3D1
