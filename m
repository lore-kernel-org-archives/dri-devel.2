Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490AE606A6AB
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqyxQyku
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B354810E57D;
	Tue,  8 Dec 2026 11:45:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 407FA10E57D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:45:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 568386147E;
 Tue,  8 Dec 2026 11:45:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFEFC1F0092B;
 Tue,  8 Dec 2026 11:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730335;
 bh=kIii2NW0yyPM8obgYOYbDw4bzPkIRxLv23kK64R1Suo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eqyxQykux1Tey7fpn4QoxzxyFUVnmOV92uAfT71Gcaz24cxx6s3xRox8jzqgKEa+s
 xEO3bK/3LJ72Bztm8Ydk/c9G4BacxNjon6BGrgaAKoQ6pX7p6fjzHCAJgBvE+cdJB0
 Y2opKXJwZ+L1nqbJoRpAfAsHNPDYNUP1lVWvbk966JaO8ITCP5mGVGkHlkaVOmdcjs
 TR4oGDKorqlHgLNJgYxJhl0jAYVuiDnLzRRlULvDYrHpIWq3m8Y23KKC8eWgJQwxTM
 MX3p2a12ukNGF823iygUcMtu3L7KyAAJF9aSSNei+G4e5udpECL3K6cXjV1A/GJCCD
 v5O7Ni+FOgSpA==
Message-ID: <sashiko-outbox-256315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 27/31] drm/msm/dp: ignore IRQ HPD latched together
 with an unplug
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-27-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-27-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:45:34 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dp: unordered hpd_isr_status still runs IRQ HPD after
  unplug
- [Medium] drm/msm/dp: unlocked dp->mst_active check races in
  msm_dp_bridge_detect()
- [Low] drm/msm/dp: missing Fixes trailer for commit 5043357e75ba
--

commit f017a6e7b0f605316cc54e1fa7e00fe17cc55e60
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

> drm/msm/dp: ignore IRQ HPD latched together with an unplug
>
> IRQ HPD can be reported with a plug or unplug event.
>
> For unplug + IRQ HPD, ignore the IRQ because the link is being torn
> down and the IRQ may be stale.
>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

[Severity: Low]
This fixes a bug where an unplug and an IRQ HPD latched together still
triggered a connected IRQ HPD notification.  Should this include:

  Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index ab6f4ed239c82..30a4ddceba4a6 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -1135,7 +1135,10 @@ static irqreturn_t msm_dp_display_irq_thread(int i=
rq, void *dev_id)
>  		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
>  				      connector_status_connected);
> =20
> -	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
> +	/* Do not access a link torn down by an unplug latched after an IRQ. */
> +	if ((hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK) &&
> +	    (!(hpd_isr_status & DP_DP_HPD_UNPLUG_INT_MASK) ||
> +	     (hpd_isr_status & DP_DP_HPD_PLUG_INT_MASK)))
>  		drm_bridge_hpd_notify_extra(dp->msm_dp_display.bridge,
>  					    connector_status_connected,
>  					    DRM_CONNECTOR_DP_IRQ_HPD);

[Severity: Medium]
Can this still dispatch DRM_CONNECTOR_DP_IRQ_HPD on a disconnected link
when multiple HPD interrupts coalesce?

msm_dp_display_irq_handler() accumulates HPD bits with bitwise OR into
dp->hpd_isr_status, which discards the order in which events arrived
while msm_dp_display_irq_thread() is sleeping in drm_bridge_hpd_notify().
The DP_DP_HPD_PLUG_INT_MASK override assumes a plug always occurred after
an unplug:

irq_thread                            <hardirq>
drm_bridge_hpd_notify() (sleeping)
                                      msm_dp_display_irq_handler()
                                        dp->hpd_isr_status |=3D plug
                                      msm_dp_display_irq_handler()
                                        dp->hpd_isr_status |=3D irq_hpd
                                      msm_dp_display_irq_handler()
                                        dp->hpd_isr_status |=3D unplug
msm_dp_display_irq_thread()
  drm_bridge_hpd_notify(...disconnected)
  drm_bridge_hpd_notify(...connected)
  drm_bridge_hpd_notify_extra(..., DRM_CONNECTOR_DP_IRQ_HPD)
    <-- accesses disconnected link

When plug, IRQ HPD, and unplug coalesce in that order, all three bits are
set while the link is physically disconnected.  The thread notifies
disconnected, then connected (setting dp->plugged =3D true), and the new
plug check lets DRM_CONNECTOR_DP_IRQ_HPD run msm_dp_irq_hpd_handle() on
the torn-down link, causing AUX timeouts.

Conversely, an IRQ HPD followed by unplug and plug delivers a stale
pre-unplug IRQ HPD to the newly connected sink.  Checking the live
hardware HPD state via msm_dp_aux_is_link_connected() before re-plugging
or dispatching DRM_CONNECTOR_DP_IRQ_HPD, or preserving event order, would
avoid acting on stale coalesced bits.

[Severity: Medium]
In msm_dp_bridge_detect(), introduced earlier in this series by commit
"drm/msm/dp: mark the SST bridge disconnected when mst is active", can
the unlocked dp->mst_active check race with MST enablement?

drivers/gpu/drm/msm/dp/dp_display.c:msm_dp_bridge_detect() {
    ...
	if (dp->mst_active)
		return status;

	guard(mutex)(&priv->plugged_lock);
    ...
}

All writers to dp->mst_active hold plugged_lock without holding
dev->mode_config.mutex, while msm_dp_bridge_detect() runs under
dev->mode_config.mutex and checks dp->mst_active before taking
priv->plugged_lock:

CPU0                                  CPU1
msm_dp_bridge_detect()
  if (dp->mst_active)  /* false */
                                      msm_dp_hpd_plug_handle()
                                        mutex_lock(&dp->plugged_lock)
                                        msm_dp_display_mst_enable()
                                          dp->mst_active =3D true
                                        mutex_unlock(&dp->plugged_lock)
  guard(mutex)(&priv->plugged_lock)
  pm_runtime_resume_and_get(...)
  drm_dp_read_dpcd_caps(...)
    <-- SST detect runs on active MST link

If MST is enabled in that window, msm_dp_bridge_detect() proceeds through
the SST detect path on an active MST link, leaking a pm_runtime reference
if DPCD reads succeed or clearing priv->plugged while dp->mst_active
stays true if they fail.  Moving the dp->mst_active check after
guard(mutex)(&priv->plugged_lock) closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D27
