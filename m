Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2903E606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDrz6obs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8977C10F0D3;
	Thu, 31 Dec 2026 20:44:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2473410F0D3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:44:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3827D6010F;
 Thu, 31 Dec 2026 20:44:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD5A1F000CA;
 Thu, 31 Dec 2026 20:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749874;
 bh=vmeCDuuedAcKZuLAJI4V/Wdj7q5l8S8+saasgvQQRTA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FDrz6obsGWA+uUL8CwL4ex9HTDrcdEVBrDfarMufZroCeLW014YW/vHUxdXG83HSP
 sobraINN/ErETZqrG+mWwPSwVqy0fpECn32fssH+k1656yiRbiVVn9m/it1bwMHsq4
 pagQBAuJQf8wr4c84gcVwjM6wykdI67/LMCf5texGkQsQInMoXDi2G5znMA3ZFvloj
 0PdfVQIkkxq5wr3AflHujLPm2L0dlUPdlGYSG61KnUf7Us7mSppALSZRZsULttmByi
 Kz2wQ5R45aXDuO5IsK00TobnA9UPgcJBD1jZtcNIOtIBIKeIA70CMXhWKrzEHzvSGZ
 ITP7/gRWbJBfA==
Message-ID: <sashiko-outbox-294260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/exynos: clear runqueue_node after G2D wait timeout
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231203158.3229135-1-0xbeac@gmail.com>
References: <20261231203158.3229135-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:44:34 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/exynos: g2d_wait_finish() reset races with
  g2d_irq_handler()
--

commit 0f70264c2aad7ffe91daf2d8f23e41cc73385ffc
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/exynos: clear runqueue_node after G2D wait timeout

This commit clears g2d->runqueue_node to NULL after resetting the G2D engine
on a wait timeout in g2d_wait_finish().

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_g2d.c
> index 280c1a41342ac..5dde591d58f4f 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
> @@ -1004,6 +1004,7 @@ static void g2d_wait_finish(struct g2d_data *g2d, s=
truct drm_file *file)
> =20
>  	dev_err(dev, "wait timed out, resetting engine...\n");
>  	g2d_hw_reset(g2d);
> +	g2d->runqueue_node =3D NULL;

[Severity: High]
Can clearing g2d->runqueue_node here race with an in-flight g2d_irq_handler=
()
and cause a NULL pointer dereference in hardirq context?

g2d_wait_finish() holds only g2d->runqueue_mutex and never disables or
synchronizes g2d->irq before resetting the engine and clearing
g2d->runqueue_node.  g2d_irq_handler() runs in hardirq context without that
lock, and g2d_finish_event() dereferences g2d->runqueue_node unchecked:

CPU0                              CPU1 (<hardirq>)
g2d_close()
  g2d_wait_finish()
    mutex_lock(&g2d->runqueue_mutex)
                                  g2d_irq_handler()
                                    read pending (G2D_INTP_GCMD_FIN)
    g2d_hw_reset(g2d)
    g2d->runqueue_node =3D NULL
                                    g2d_finish_event()
                                      node =3D g2d->runqueue_node
                                      list_empty(&node->event_list)
                                        <-- NULL pointer dereference

If g2d_finish_event() loads g2d->runqueue_node just before it is cleared,
g2d_wait_finish() frees the node (or wakes exynos_g2d_exec_ioctl() to free
it) while the handler is still using it, causing a use-after-free.

An unsynchronized handler can also write G2D_DMA_CONTINUE after
g2d_hw_reset(), or clear G2D_BIT_ENGINE_BUSY and re-queue runqueue_work
after a later job starts.

Disabling and synchronizing g2d->irq around g2d_hw_reset() before clearing
g2d->runqueue_node, and checking for NULL in g2d_finish_event(), would avoid
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203158.3229=
135-1-0xbeac@gmail.com?part=3D1
