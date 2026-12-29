Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F7B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT+r+FHP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4B9C10F91F;
	Tue, 29 Dec 2026 20:59:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25E1410F91B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:59:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D08A4401C1;
 Tue, 29 Dec 2026 20:59:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19DD1F000D9;
 Tue, 29 Dec 2026 20:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798577959;
 bh=0BGbBUL7vewzVuk8JQleuWiK3ecANpKIDf02+HemYJw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NT+r+FHPbuOezabDONs9acd6BbgxOWwJilHGAxM1awSJp0iq3SB85GYdusR++NpHC
 Y7eh+93UCpgUXAKeXBrVVqvA4PApN4OZZaY8biwAy+Q4O0Q7l42KgAZOOe4MXDYBCD
 TjY52XbHQfyN+2wjXExoGP54D1G5dYVe68ExwCzwp4qAquVSGjkyBGGvAkG44ijYAc
 FtpCdP7g7x0EgZeREQ2RtDAZRPeCsPa3/uEp8VxLxeZyenlEuHQzi7Z9cKFzsa378U
 hwcyYOyXMHxLecb3uJMBSOUAVGfjbgSjP6AzEUnDlOK3TBnOW9vcgiGUE9q2sSuhDI
 meovJii7o2SYw==
Message-ID: <sashiko-outbox-292086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] drm/nouveau/dp: restart an active link when the
 sink reasserts HPD
To: "David R. Hedges" <linuxdev844@thelittleman.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-nouveau-dp-relink-v2-6-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-6-7dd29fe01bb8@thelittleman.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:59:19 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau: spurious eDP link restarts on HPD plug/unplug
  events
- [Medium] drm/nouveau: relink resets inherited CRTC state without
  mode_blob
- [Medium] drm/nouveau: nouveau_display_fini() leaves stale hpd_pending
  bits on suspend
- [Low] drm/nouveau: relink throttle jiffies wrap, S3 pause, and counter
--

commit 4e999857d0e7fd92673679e105e3c98bb14cdcbb
Author: David R. Hedges <linuxdev844@thelittleman.net>

drm/nouveau/dp: restart an active link when the sink reasserts HPD

When a plug or unplug HPD event leaves a DisplayPort connector connected
while driving an active CRTC, this commit restarts the link with a full
modeset and rate-limits repeated restarts per connector.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/=
nouveau/nouveau_display.c
> index ae4f1dfe6380b..0b99c8b4de19f 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_display.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_display.c
> @@ -418,16 +418,44 @@ nouveau_display_hpd_resume(struct nouveau_drm *drm)
>  	schedule_work(&drm->hpd_work);
>  }
> =20
> +/* A sink that responds to link training by dropping HPD would otherwise=
 have
> + * its link restarted for ever.  Stop after a few restarts that each cam=
e soon
> + * after the one before, until things have been quiet for a while.
> + */
> +#define NOUVEAU_RELINK_MAX	5
> +#define NOUVEAU_RELINK_QUIET	(10 * HZ)
> +
> +static bool
> +nouveau_display_relink_allowed(struct drm_connector *connector)
> +{
> +	struct nouveau_connector *nv_connector =3D nouveau_connector(connector);
> +	unsigned long now =3D jiffies;
> +
> +	if (time_after(now, nv_connector->relink.last + NOUVEAU_RELINK_QUIET))
> +		nv_connector->relink.count =3D 0;
> +	nv_connector->relink.last =3D now;
> +
> +	if (nv_connector->relink.count++ < NOUVEAU_RELINK_MAX)
> +		return true;
> +
> +	if (nv_connector->relink.count =3D=3D NOUVEAU_RELINK_MAX + 1)
> +		NV_WARN(nouveau_drm(connector->dev),
> +			"%s: link restarted %d times in quick succession, giving up\n",
> +			connector->name, NOUVEAU_RELINK_MAX);
> +	return false;
> +}

[Severity: Low]
Can jiffies keep relink suppressed after an S3 suspend?

jiffies stops while the system is suspended, so if a connector hit
NOUVEAU_RELINK_MAX shortly before S3, time_after() stays false even after
hours asleep.  Each suppressed attempt also overwrites relink.last with
now, leaving the sink dark until another 10-second awake quiet window
elapses.

On 32-bit kernels, unsigned long jiffies also wraps after LONG_MAX ticks
(~24.85 days at HZ=3D1000), so a quiet period in the 25-49 day window
silently suppresses the next restart too.  In addition, relink.count++
increments without saturating on suppressed calls.  Using a 64-bit
boottime timestamp such as ktime_get_coarse_boottime() and saturating
relink.count would avoid all three issues.

[ ... ]

> @@ -436,28 +464,37 @@ nouveau_display_relink(struct drm_connector *connec=
tor)
[ ... ]
> -	if (crtc->state->active) {
> -		drm_dbg_kms(dev, "[CONNECTOR:%d:%s] restarting link\n",
> -			    connector->base.id, connector->name);
> -		ret =3D drm_atomic_helper_reset_crtc(crtc, &ctx);
> +	if (!crtc->state->active)
> +		goto out;
> =20
> -		/* The sink may now advertise less than the mode needs.  Mark
> -		 * the link bad while holding the connection mutex, as
> -		 * drm_connector_set_link_status_property() would, so that it's
> -		 * done before any hotplug event goes out.
> -		 */
> -		if (ret =3D=3D -EINVAL) {
> -			connector->state->link_status =3D DRM_LINK_STATUS_BAD;
> -			link_bad =3D true;
> -		}
> +	if (!counted) {
> +		if (!nouveau_display_relink_allowed(connector))
> +			goto out;
> +		counted =3D true;
> +	}
> +
> +	drm_dbg_kms(dev, "[CONNECTOR:%d:%s] restarting link\n",
> +		    connector->base.id, connector->name);
> +	ret =3D drm_atomic_helper_reset_crtc(crtc, &ctx);

[Severity: Medium]
Can drm_atomic_helper_reset_crtc() be called on an inherited firmware CRTC
state with mode_blob NULL and mode zeroed?

nv50_display_read_hw_or_state() marks firmware-active DP outputs with
active and enable set and conn->state->{crtc,best_encoder} populated, but
leaves mode_blob NULL and mode all-zero.  Before this patch,
nouveau_display_relink() was only reached through nouveau_dp_link_check(),
which requires outp->dp.lt.nr !=3D 0 from a real modeset; now a DP plug or
unplug before the first driver modeset reaches it directly.

Under default atomic KMS, drm_atomic_crtc_check() then hits
WARN_ON(new_crtc_state->enable && !new_crtc_state->mode_blob) and returns
-EINVAL, causing nouveau_display_relink() to set DRM_LINK_STATUS_BAD.
With nouveau.atomic=3D0 on NV50+, drm_atomic_crtc_check() skips that check
and nv50_head_atomic_check_mode() divides by zero at
blankus /=3D mode->crtc_clock.

Checking !crtc->state->mode_blob (or !crtc->state->mode.clock) alongside
!crtc->state->active would avoid resetting uninitialized firmware state.

[ ... ]

> @@ -523,6 +560,14 @@ nouveau_display_hpd_work(struct work_struct *work)
>  			    !!(bits & NVIF_CONN_EVENT_V0_UNPLUG),
>  			    !!(bits & NVIF_CONN_EVENT_V0_IRQ));
> =20
> +		/* If a DP sink dropped HPD while we were driving it, it may have
> +		 * reset its end of the link whatever its link status says, and
> +		 * userspace won't modeset again if nothing else has changed.
> +		 */
> +		if (nv_connector->dp_encoder &&
> +		    (bits & (NVIF_CONN_EVENT_V0_PLUG | NVIF_CONN_EVENT_V0_UNPLUG)))
> +			modeset =3D true;

[Severity: Medium]
Should DRM_MODE_CONNECTOR_eDP be excluded from setting modeset here?

nv50_sor_create() sets dp_encoder on eDP connectors, and
nouveau_connector_create() subscribes them to PLUG and UNPLUG events.
Because eDP panels toggle HPD during normal panel power sequencing and
nouveau_dp_detect() unconditionally returns NOUVEAU_DP_SST once an eDP
panel is connected, any power-sequencing HPD pulse while the CRTC is
active triggers a spurious CRTC, eDP link, and backlight reset,
potentially feeding back up to NOUVEAU_RELINK_MAX times before giving up.

[Severity: Medium]
Can stale pre-suspend PLUG/UNPLUG bits in nv_connector->hpd_pending
trigger an extra link restart on resume?

During system suspend, nouveau_display_suspend() runs
drm_atomic_helper_suspend() while conn->hpd and conn->irq are still
enabled, and nouveau_display_fini() then cancels drm->hpd_work without
clearing nv_connector->hpd_pending.  When nouveau_display_hpd_resume()
later sets drm->hpd_pending =3D ~0 after drm_atomic_helper_resume() has
already trained the link, nouveau_display_hpd_work() reads any latched
pre-suspend bits and runs an unnecessary second CRTC reset, causing an
extra flicker and consuming a NOUVEAU_RELINK_MAX slot.

Clearing drm->hpd_pending and each connector's nv_connector->hpd_pending
under drm->hpd_lock in nouveau_display_fini() after
cancel_work_sync(&drm->hpd_work) would prevent pre-suspend events from
leaking into resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-nouveau-dp=
-relink-v2-0-7dd29fe01bb8@thelittleman.net?part=3D6
