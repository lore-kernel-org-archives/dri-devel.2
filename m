Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FDB606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1QXQZ+0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3BFC10E842;
	Thu, 31 Dec 2026 20:41:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5259E10E842
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:41:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0EABC43E32;
 Thu, 31 Dec 2026 20:41:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20A81F000C4;
 Thu, 31 Dec 2026 20:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749693;
 bh=8uY1GulSxq27POw3H/WW+Cqs43LYgkgRned/Qsd/24s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=C1QXQZ+0hlKovq04zlnoozKj1bVj1MCWmWL8kk9ygeg3DEdWKfIcUr9/0uCBC4Ih6
 ZZ0AI2QvROQBkfWygbAmDbHU1y5ablsUuDLehaItaUX1hoFJBlLS9/uRALaau2pWmD
 wZACI7kt6jtPXF7TyChEj2KD0nHybnwscupQzStMjdTFvX3AwybZXTr6Uibfue5n7n
 3dfoWrCynw7eJPutaWYlaprA/jKy0LLpoG59UBueusn+DL6vL6N84Llrwp0yrCrGEt
 jCcohlzE5Mt/3B/4vVzlL1V8f6KwD1YElzkTomHaSfB05XRUw/Az5YyEJ6gfJ2s+OK
 7fdbkShI5fFAA==
Message-ID: <sashiko-outbox-294253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: ti-sn65dsi83: cancel reset_work on remove
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231203033.3227529-1-0xbeac@gmail.com>
References: <20261231203033.3227529-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:41:33 +0000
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
- [High] drm/bridge: ti-sn65dsi83: cancel_work_sync() before
  drm_bridge_unplug() UAF
--

commit 0e63f6c049f1ae052ecd4eb4bf834738ebae0c5a
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/bridge: ti-sn65dsi83: cancel reset_work on remove

This commit adds a cancel_work_sync(&ctx->reset_work) call in
sn65dsi83_remove() before drm_bridge_unplug(&ctx->bridge).

> diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/brid=
ge/ti-sn65dsi83.c
> index 77ef1613c5f51..4beeff2396e85 100644
> --- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
> +++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
> @@ -1064,6 +1064,7 @@ static void sn65dsi83_remove(struct i2c_client *cli=
ent)
>  {
>  	struct sn65dsi83 *ctx =3D i2c_get_clientdata(client);
> =20
> +	cancel_work_sync(&ctx->reset_work);
>  	drm_bridge_unplug(&ctx->bridge);
>  }

[Severity: High]
Can reset_work still be re-queued after cancel_work_sync() returns and
cause a use-after-free on struct sn65dsi83?

When cancel_work_sync() runs, bridge->unplugged is still false and
sn65dsi83_irq() / sn65dsi83_monitor_work() are still active until
devres_release_all().  Either can enter sn65dsi83_handle_errors() and
re-queue reset_work after cancel_work_sync() returns:

CPU0                                CPU1 / kworker
sn65dsi83_remove()
  cancel_work_sync(&ctx->reset_work)
                                    sn65dsi83_irq()
                                      sn65dsi83_handle_errors()
                                        drm_bridge_enter(...)
                                        schedule_work(&ctx->reset_work)
                                        drm_bridge_exit(...)
  drm_bridge_unplug(&ctx->bridge)
    bridge->unplugged =3D true
    synchronize_srcu(...)
devres_release_all()
  drm_bridge_put_void(&ctx->bridge)
    __drm_bridge_free()
                                    sn65dsi83_reset_work()
                                      <-- use-after-free

drm_bridge_unplug() only waits for sn65dsi83_handle_errors() to exit
SRCU; it does not drain the newly queued reset_work.  Once
sn65dsi83_remove() returns, devres_release_all() frees struct sn65dsi83
while reset_work is still pending on system_wq.

Calling drm_bridge_unplug(&ctx->bridge) before
cancel_work_sync(&ctx->reset_work) closes this race, since SRCU
synchronization ensures no further handler can schedule reset_work
before it is cancelled (with the commit message updated to match).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203033.3227=
529-1-0xbeac@gmail.com?part=3D1
