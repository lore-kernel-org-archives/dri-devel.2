Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67B3606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 14:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLel2JZ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DD0E10F008;
	Sat, 12 Dec 2026 14:12:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A501910E501
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:12:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4999742A85;
 Sat, 12 Dec 2026 14:12:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0505B1F00936;
 Sat, 12 Dec 2026 14:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797084730;
 bh=XPJYrvjTW49QvFmqOzwCuTGq1tzdN8wYRo3mkXAgYDc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SLel2JZ1sKHH6dyu+bdFLGZ0QWUYz1l6iPPKwgJWNcCCoSzTx0YassPZ5TWQye6e+
 2zP7XOPokzCH/w4moqLQoQDpCPWaxDq6PGYhhnib3NvIX5ZBwIdBmPf7Jn4k0Cydte
 j5TsCDJGzbW+iihb6OwUf78/S7mM6LpYdCDcoGpn8+HV4cANjr6il7KqTv/PYn7zya
 QXkh0XtoEbdROTCaRXFuxa17EXCk8HSvzQ1rjwPShfiQo14bredf9ITOmc9wIRVTnx
 vMZuMAhkjH/GuUFA28dFwXZXHVs2jd8kG9Qv/gsTtImzJJrAgZrhFE5MP/aGlk3JJE
 5cvf3NVB9r+7w==
Message-ID: <sashiko-outbox-265643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/meson: dw-hdmi: fix NULL deref in HPD thread
 handler during bind
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261212-b149-v2-v2-1-e64335963b8e@stu.pku.edu.cn>
References: <20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b149-v2-v2-1-e64335963b8e@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:12:09 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/meson: UAF of unpinned drm snapshot in
  dw_hdmi_top_thread_irq()
- [Medium] drm/meson: UAF of snapshotted drm in dw_hdmi_top_thread_irq()
- [Low] drm/meson: unmarked writer stores race with READ_ONCE() in HPD
  IRQ handler
--

commit b23dbd949742ba87159065fda363cbd811816086
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

drm/meson: dw-hdmi: fix NULL deref in HPD thread handler during bind

This commit guards dw_hdmi_top_thread_irq() against NULL pointers by
loading dw_hdmi->hdmi, dw_hdmi->bridge, and bridge->dev once with
READ_ONCE() and returning early if any of them is NULL.

> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meso=
n/meson_dw_hdmi.c
> index eb33c70f29c31..795d19f436135 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c

[ ... ]

> @@ -524,11 +527,19 @@ static irqreturn_t dw_hdmi_top_thread_irq(int irq, =
void *dev_id)
>  		if (stat & HDMITX_TOP_INTR_HPD_RISE)
>  			hpd_connected =3D true;
> =20
> -		dw_hdmi_setup_rx_sense(dw_hdmi->hdmi, hpd_connected,
> -				       hpd_connected);
> +		hdmi =3D READ_ONCE(dw_hdmi->hdmi);
> +		bridge =3D READ_ONCE(dw_hdmi->bridge);
> +		if (!hdmi || !bridge)
> +			return IRQ_HANDLED;
> +
> +		drm =3D READ_ONCE(bridge->dev);
> +		if (!drm)
> +			return IRQ_HANDLED;

[Severity: Low]
Do these READ_ONCE() loads race with unmarked plain stores on the writer
side?

meson_dw_hdmi_bind() writes meson_dw_hdmi->hdmi and meson_dw_hdmi->bridge
with plain stores after requesting the IRQF_SHARED handler, and
drm_bridge_attach() and drm_bridge_detach() update bridge->dev with plain
stores as well.  Under CONFIG_KCSAN_STRICT=3Dy these pairs are reported as
data races, and pointer publication relies on incidental bridge_lock
locking rather than explicit release ordering.

meson_dw_hdmi_bind() also assigns meson_dw_hdmi->hdmi before checking
IS_ERR(), transiently publishing an ERR_PTR to a concurrently read field.
Storing the dw_hdmi_probe() return value in a local, publishing ->hdmi and
->bridge with smp_store_release() after error checks, and pairing
bridge->dev updates with WRITE_ONCE() or smp_store_release() would avoid
these races.

> +
> +		dw_hdmi_setup_rx_sense(hdmi, hpd_connected, hpd_connected);
> =20
> -		drm_helper_hpd_irq_event(dw_hdmi->bridge->dev);
> -		drm_bridge_hpd_notify(dw_hdmi->bridge,
> +		drm_helper_hpd_irq_event(drm);

[Severity: Medium]
Can caching bridge->dev across dw_hdmi_setup_rx_sense() turn the
-EPROBE_DEFER rollback NULL dereference into a slab use-after-free of drm?

dw_hdmi_top_thread_irq() snapshots bridge->dev without taking a
drm_dev_get() reference and then sleeps on hdmi->mutex inside
dw_hdmi_setup_rx_sense().  When dw_hdmi_bridge_attach() returns
-EPROBE_DEFER, meson_drv_bind_master() unwinds to free_drm: and calls
drm_dev_put(drm) before component_unbind_all() calls
meson_dw_hdmi_unbind() -> devm_free_irq():

CPU0 (meson_drv_bind_master)          CPU1 (dw_hdmi_top_thread_irq)
drm_bridge_attach()
  bridge->dev =3D encoder->dev
                                      drm =3D READ_ONCE(bridge->dev)
                                      dw_hdmi_setup_rx_sense(hdmi, ...)
                                        mutex_lock(&hdmi->mutex)
  dw_hdmi_bridge_attach() -> -EPROBE_DEFER
  bridge->dev =3D NULL
free_drm:
  drm_dev_put(drm)
    drm_dev_release() -> kfree(drm)
  component_unbind_all()
    devm_free_irq() [waits]
                                      drm_helper_hpd_irq_event(drm)
                                        <-- use-after-free

Because drm has refcount 1 on the bind path, drm_dev_put(drm)
synchronously frees struct drm_device while devm_free_irq() waits for the
IRQ thread to finish.  When the thread resumes, drm_helper_hpd_irq_event()
dereferences dev->mode_config.poll_enabled on freed slab memory.

> +		drm_bridge_hpd_notify(bridge,
>  				      hpd_connected ? connector_status_connected
>  						    : connector_status_disconnected);

[Severity: High]
Does the same unpinned drm snapshot also widen a use-after-free window
during meson_drv_unbind()?

In meson_drv_unbind(), drm_atomic_helper_shutdown(drm) calls
dw_hdmi_bridge_atomic_disable(), which takes hdmi->mutex right before
drm_dev_put(drm) frees struct drm_device and before component_unbind_all()
frees the IRQ:

CPU0 (meson_drv_unbind)               CPU1 (dw_hdmi_top_thread_irq)
drm_atomic_helper_shutdown(drm)
  dw_hdmi_bridge_atomic_disable()
    mutex_lock(&hdmi->mutex)
                                      drm =3D READ_ONCE(bridge->dev)
                                      dw_hdmi_setup_rx_sense(hdmi, ...)
                                        mutex_lock(&hdmi->mutex) [blocks]
    mutex_unlock(&hdmi->mutex)
drm_dev_put(drm)
  drm_dev_release() -> kfree(drm)
component_unbind_all()
  devm_free_irq() [waits]
                                      drm_helper_hpd_irq_event(drm)
                                        <-- use-after-free

Contention on hdmi->mutex stalls the IRQ thread with the cached drm
pointer until after drm_dev_put(drm) has freed it, so
drm_helper_hpd_irq_event(drm) reads dev->mode_config.poll_enabled (and may
lock dev->mode_config.mutex if the slab is poisoned or reused) on freed
memory.  If drm_dev_register() fails on the bind error path after
drm_kms_helper_poll_init(), drm_bridge_hpd_notify() can also invoke
drm_bridge_connector_hpd_cb() on a freed drm_bridge_connector.

Calling component_unbind_all() before drm_dev_put(drm) in meson_drv.c, or
pinning drm across the handler, would keep struct drm_device alive until
the IRQ thread has exited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b149-v2-v2=
-1-e64335963b8e@stu.pku.edu.cn?part=3D1
