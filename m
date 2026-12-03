Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252A9606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MapeSKxZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 794D010EB81;
	Thu,  3 Dec 2026 20:41:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B7C210EB75
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 20:41:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5D22660245;
 Thu,  3 Dec 2026 20:41:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E361F1F000CE;
 Thu,  3 Dec 2026 20:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796330480;
 bh=RlhD15kZ3/mnY+/Ynr0I0Ys+s3P0RROuZepzWYnheCM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MapeSKxZERxR5UvmGuUDysPad2YwduPW2aqU9arLWMgZtHvU0WYQlvV1PYDrRsFHp
 +G5bXNRqyFk+gXUMjgMlWw5bZZfG05svzGYGxZJr8U8kozmde2cw9bWRlCoGfj5p43
 pGxX3vmSpxntW0Y0qPAvuHtaTshD5svIbS/uSCJobJ6ixV4grAmjDP6DN/O381cZbz
 U7yxhqILqVPDaY4P85n6isRAqhf/yVhwH9ZqMo4tBWj8TFMXivzynXw5wSrA7lAIkp
 XKBGFF16MXD0BXZz5tFD70nNbDzHSXSuzhX+WRkmbvXEvPD6vcRm2JxlD8plftIBtR
 mfz/yFY/b2Lpw==
Message-ID: <sashiko-outbox-248645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] drm/meson: clear pending primary updates while
 disabled
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261203-meson-g12a-osd2-v3-8-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
 <20261203-meson-g12a-osd2-v3-8-2cf76729b5d5@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:41:19 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/meson: stale osd[0].commit race remains after
  meson_crtc_atomic_flush()
--

commit a6c0c91ee07dba45520e5b6a8a5a8aea3e7d0fd6
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: clear pending primary updates while disabled

This commit moves clearing priv->viu.osd[0].commit in meson_crtc_irq() outs=
ide
the enabled check so pending primary plane updates are cleared on vsync even
when OSD1 is disabled.

> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/m=
eson_crtc.c
> index 70acb034b8125..19412d0d74328 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>  			priv->afbcd.ops->enable(priv);
>  			meson_crtc->vsync_forced =3D true;
>  		}
> -
> -		priv->viu.osd[0].commit =3D false;
>  	}
> +	priv->viu.osd[0].commit =3D false;
> =20
>  	spin_unlock_irqrestore(&priv->drm->event_lock, flags);

[Severity: Medium]
Can priv->viu.osd[0].commit still remain set when OSD1 is re-enabled?

meson_crtc_atomic_begin() arms meson_crtc->event before atomic_flush(), and
meson_crtc_atomic_flush() still sets priv->viu.osd[0].commit =3D true even =
when
OSD1 is disabled.  If a vsync IRQ runs between the two on a nonblocking
commit, it clears the flag and signals flip_done before atomic_flush():

CPU0                                  CPU1 (<hardirq>)
/* Commit 1: OSD1 disabled */
meson_crtc_atomic_begin()
  meson_crtc->event =3D state->event
                                      meson_crtc_irq()
                                        osd[0].commit =3D false
                                        drm_crtc_send_vblank_event()
                                        /* signals Commit 1 flip_done */
meson_crtc_atomic_flush()
  osd[0].commit =3D true
drm_atomic_helper_commit_hw_done()

/* Commit 2: re-enables OSD1 */
drm_crtc_commit_wait() /* passes */
meson_plane_atomic_update()
  osd[0].enabled =3D true
                                      meson_crtc_irq()
                                        /* enabled && commit are true */
                                        meson_crtc_flush_osd() <-- early

Because Commit 2 only waits on Commit 1's hw_done and flip_done,
meson_plane_atomic_update() can re-enable OSD1 while the stale commit flag =
is
still set.  A vsync IRQ before Commit 2's atomic_flush() then latches the n=
ew
register cache prematurely, causing tearing or desynchronized plane updates.

Gating priv->viu.osd[0].commit =3D true on priv->viu.osd[0].enabled in
meson_crtc_atomic_flush(), clearing commit in meson_plane_atomic_disable(),
and arming meson_crtc->event in meson_crtc_atomic_flush() under event_lock
would prevent the stale flag from surviving across commits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-meson-g12a=
-osd2-v3-0-2cf76729b5d5@baylibre.com?part=3D8
