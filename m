Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB201606A32E
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSC0mrh5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C8AE10E87D;
	Sat, 12 Dec 2026 07:53:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 362A510E353
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:53:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EA67E4523A;
 Sat, 12 Dec 2026 07:53:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7DC1F01565;
 Sat, 12 Dec 2026 07:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797061981;
 bh=68fwttetNKbEqoKeZFYVXJg9q6O7w0OKdlBQlOPXFmQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WSC0mrh5oqCTfaYeXA5DcIx30kEEA3SV126v4/gC+Nl96T7mtU5DMZM1OoItoLq9c
 1T9DGWUSl7IrHERoMD1zuPQ2qVR0do1AYponTwliJH+ruUtV426CiNhmdKBrF1gMnk
 IL3nFZuutaxWC2gBGtZouBbc8yQYD4v80OTtDN/xJcA1OWZuDo70aIk4IGvVi8tR7A
 IIHV3Lw/DusrWRYMfMAon6AqayNQRA6sEmqjO4KARjmRR3mNT/rl0xYG4ARWRkHQ4k
 ZMgSzbCTjogbs7YKlz26lQRmZj7X/NMelGc9+LEmqDZ6cHVFhy/rMNrtKveCgdO2rE
 VGg6EglqUS3Iw==
Message-ID: <sashiko-outbox-265181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/meson: dw-hdmi: fix NULL deref in HPD thread
 handler during bind
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:53:01 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/meson: TOCTOU re-read of bridge->dev in
  dw_hdmi_top_thread_irq()
- [Medium] drm/meson: unmarked concurrent pointer checks in
  dw_hdmi_top_thread_irq()
- [Low] drm/meson: missing Fixes trailer for commit e67f6037ae1b
--

commit 1923328762679cc907ccde70bfc9000c8c5891af
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

> drm/meson: dw-hdmi: fix NULL deref in HPD thread handler during bind
>
> dw_hdmi_top_thread_irq() consumes meson_dw_hdmi->hdmi and
> meson_dw_hdmi->bridge without checking them, but the handler is
> runnable long before either is assigned: devm_request_threaded_irq()
> in meson_dw_hdmi_bind() publishes it, while ->hdmi is only set by
> dw_hdmi_probe() and ->bridge by of_drm_find_and_get_bridge() at the
> end of bind(). bridge->dev is set later still, by drm_bridge_attach()
> when the encoder attaches, so it is NULL even after ->bridge itself
> is valid.
>
> An HPD event latched inside that window wakes the thread and it
> dereferences NULL. HPD interrupts are unmasked inside dw_hdmi_probe(),
> and the line is requested IRQF_SHARED, so any other device on the line
> can also raise it. dw_hdmi_setup_rx_sense() then takes a mutex at
> NULL + offsetof(struct dw_hdmi, mutex), and drm_helper_hpd_irq_event()
> reads dev->mode_config.poll_enabled at NULL + 0x870; both are oopses.
>
> Seen on Linux 7.4-rc6 (KASAN + LOCKDEP) under QEMU, driver unmodified,
> after an interrupt raised inside the window:
>
>   BUG: KASAN: user-memory-access in __mutex_lock+0x104/0x1510
>   Read of size 8 at addr 00000000000012a0 by task irq/4-dw_hdmi_t/84
>
>   Call Trace:
>    <TASK>
>    __mutex_lock+0x104/0x1510
>    dw_hdmi_setup_rx_sense+0x37/0x130 [meson_b149]
>    dw_hdmi_top_thread_irq+0xba/0xf0 [meson_b149]
>    irq_thread_fn+0x45/0xb0
>    irq_thread+0x28f/0x4b0
>    kthread+0x1dc/0x220
>    ret_from_fork+0x3ca/0x530
>    </TASK>
>
> Return early from dw_hdmi_top_thread_irq() until ->hdmi, ->bridge and
> ->bridge->dev are all in place. HPD edges arriving before bind
> completes are dropped, the same way the Synopsys driver keeps its own
> HPD handler out until hdmi->bridge.dev is set. A separately posted
> guard on ->bridge alone does not cover the bridge->dev =3D=3D NULL crash.
>
> Fixes: c32048d9e93a ("drm/bridge/synopsys: dw-hdmi: fix dw_hdmi_setup_rx_=
sense")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[Severity: Low]
Commit c32048d9e93a ("drm/bridge/synopsys: dw-hdmi: fix
dw_hdmi_setup_rx_sense") introduced the dw_hdmi->hdmi dereference, while
the dw_hdmi->bridge and dw_hdmi->bridge->dev dereferences were introduced
when the encoder was split out.  Should this also include:

  Fixes: e67f6037ae1b ("drm/meson: split out encoder from meson_dw_hdmi")

> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meso=
n/meson_dw_hdmi.c
> index eb33c70f29c31..bd82cba611cff 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> @@ -524,6 +524,10 @@ static irqreturn_t dw_hdmi_top_thread_irq(int irq, v=
oid *dev_id)
>  		if (stat & HDMITX_TOP_INTR_HPD_RISE)
>  			hpd_connected =3D true;
> =20
> +		if (!dw_hdmi->hdmi || !dw_hdmi->bridge ||
> +		    !dw_hdmi->bridge->dev)
> +			return IRQ_HANDLED;
> +
>  		dw_hdmi_setup_rx_sense(dw_hdmi->hdmi, hpd_connected,
>  				       hpd_connected);
> =20

[Severity: Medium]
Can dw_hdmi->bridge->dev become NULL between this check and the call to
drm_helper_hpd_irq_event()?

dw_hdmi_setup_rx_sense() is an external call that acquires hdmi->mutex
and can sleep, so the compiler reloads dw_hdmi->bridge->dev afterward.
During drm_bridge_attach(), bridge->dev is set before calling
dw_hdmi_bridge_attach(), and reset to NULL if that returns -EPROBE_DEFER:

CPU0                              CPU1 (irq thread)
drm_bridge_attach()
  bridge->dev =3D encoder->dev
  dw_hdmi_bridge_attach()
                                  dw_hdmi_top_thread_irq()
                                    if (!dw_hdmi->bridge->dev) // false
                                    dw_hdmi_setup_rx_sense(...)
    return -EPROBE_DEFER
  bridge->dev =3D NULL
                                    drm_helper_hpd_irq_event(
                                        dw_hdmi->bridge->dev)
                                      <-- NULL pointer dereference

If that reload sees NULL, drm_helper_hpd_irq_event() immediately
dereferences dev->mode_config.poll_enabled and oopses.

Caching bridge->dev in a local avoids the NULL dereference on attach
rollback.  On unbind, drm_dev_put() also runs drm_bridge_detach() before
meson_dw_hdmi_unbind() frees the IRQ, so freeing the IRQ before
drm_dev_put() is still needed to avoid a drm_device use-after-free.

[Severity: Medium]
Do these plain reads of dw_hdmi->hdmi, dw_hdmi->bridge, and
dw_hdmi->bridge->dev create data races with their writers?

meson_dw_hdmi_bind() requests the shared IRQ before assigning
meson_dw_hdmi->hdmi and meson_dw_hdmi->bridge with plain stores, and
drm_bridge_attach() and drm_bridge_detach() update bridge->dev with plain
stores as well.  Neither the IRQ thread nor those writers share a lock or
use READ_ONCE()/WRITE_ONCE() or acquire/release semantics.

This triggers KCSAN data races on all three pointers and leaves the
compiler free to reorder, tear, or reload them across
dw_hdmi_setup_rx_sense() on weakly ordered ARM/ARM64 Meson platforms.
Using READ_ONCE()/WRITE_ONCE() (or smp_load_acquire()/smp_store_release()
for publication) and holding local snapshots of the pointers would
address this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212073814.3134=
592-1-yuanfuxie@stu.pku.edu.cn?part=3D1
