Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEDA606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5Zj8X7b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D36C210F8FD;
	Tue, 29 Dec 2026 20:52:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 313BC10F8FD
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:52:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B1DE6020A;
 Tue, 29 Dec 2026 20:52:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0048F1F000DB;
 Tue, 29 Dec 2026 20:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798577526;
 bh=W59bilTjKg+eqv3Vp4pfXRIiussnLxDNXJ3/i6fqmNI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n5Zj8X7bTDsPDbho1KFvMy37/3J0vHXamNrJcHIZK9Ssv1keQe6BMoz7IzYn8tuLI
 Y5u4agZg4nngnnG4lq8NhWV3g/VKtr4RSuDVv4gjO7RnHLX8dBzQ/j2uYgN35qccgn
 +Q+dvZENK40k+0bIbfpfuLiQ8As9ym16LDtCiG6zUo17aY3KvIpZOPfAGLkMjTa8KP
 BvLBbiE6N20M3EiyByYGWjX6/6J3rnbe10n1tSj0/p8isREcoU7REAAc5Lm0cEvO2w
 gfSur0cRmJDbDiRppqxYIuWz/u50f5lgDqQ6palVrq26eXGYQXzkKO21hQPUHND1Za
 5zv3+BeMMDBVQ==
Message-ID: <sashiko-outbox-292084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] drm/nouveau/kms/nv50-: don't enable a DP output
 with no trained link
To: "David R. Hedges" <linuxdev844@thelittleman.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-nouveau-dp-relink-v2-3-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-3-7dd29fe01bb8@thelittleman.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:52:05 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/nouveau: nv50_pior_atomic_enable() ignores
  nouveau_dp_train() -EINVAL
- [Medium] drm/nouveau: nv50_sor_atomic_disable() misses cancelling
  link_bad_work
- [Medium] drm/nouveau: cancel_work() races with running
  nouveau_connector_link_bad()
- [Medium] drm/nouveau: detached DP SOR causes 2s-per-plane polling
  timeouts
- [Medium] drm/nouveau: leaving acquired SOR unarmed breaks later DP
  release
- [Medium] drm/nouveau: stale dp link caps on NOT_PRESENT bypass
  detached-SOR guards
- [Low] drm/nouveau: nv50_sor_atomic_enable() cancels link_bad_work on
  -EIO
--

commit 251ff78287ed20dd6caa194db339bc02556f041a
Author: David R. Hedges <linuxdev844@thelittleman.net>

drm/nouveau/kms/nv50-: don't enable a DP output with no trained link

This commit makes nouveau_dp_train() return -EINVAL when no lane count
and link rate can carry the mode, and updates nv50_sor_atomic_enable()
to leave the SOR detached and report a bad link from a work item.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index cfccb80bc2e50..1983cc922fb1e 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -1874,7 +1880,17 @@ nv50_sor_atomic_enable(struct drm_encoder *encoder=
, struct drm_atomic_commit *st
>  		nvif_outp_lvds(&nv_encoder->outp, lvds_dual, lvds_8bpc);
>  		break;
>  	case DCB_OUTPUT_DP:
> -		nouveau_dp_train(nv_encoder, false, mode->clock, asyh->or.bpc);
> +		/* Attaching the SOR to a link that hasn't been trained can hang
> +		 * the display engine.  If the link can't carry the mode at all,
> +		 * which atomic check doesn't rule out for a DPMS on or a resume,
> +		 * leave the output detached and tell userspace the link is bad.
> +		 */
> +		if (nouveau_dp_train(nv_encoder, false, mode->clock, asyh->or.bpc) =3D=
=3D -EINVAL) {
> +			schedule_work(&nv_connector->link_bad_work);
> +			return;
> +		}

[Severity: Medium]
Can leaving the SOR detached here turn every commit to that head into a
2-second-per-plane polling stall?

nv50_disp_atomic_commit() has already armed plane notifiers before this
runs, so nv50_disp_atomic_commit_tail() still waits serially in
nv50_wndw_wait_armed() for each plane.  Without vblanks,
base507c_ntfy_wait_begun() polls with usleep_range(1, 2) and GPU PTIMER
MMIO reads for the full 2000 ms per plane before sending vblank events
for other CRTCs or calling drm_atomic_helper_commit_hw_done().  That
stalls healthy monitors in multi-CRTC commits, blocks synchronous
resume in nouveau_display_resume(), and delays the recovery modeset in
drm_atomic_helper_wait_for_dependencies().

[Severity: Medium]
Does returning early after nvif_outp_acquire_sor() leave an acquired
SOR unarmed and break later teardown in nvif_outp_release()?

With SOR_SET_CONTROL left at 0, non-GSP GPUs decode the unarmed SOR as
Link A (state->link =3D 1) in g94_sor_state(), gf119_sor_state(), and
gv100_sor_state(), so nvkm_dp_disable() runs the VBIOS DisableLT script
against Link A on a Link B output.  On GSP-RM, r535_dp_release() hits
WARN_ON(!outp->dp.rates) for an unprobed output and sends an unsolicited
DP power-down RPC.

> +		/* Don't mark a link bad that has since been trained. */
> +		cancel_work(&nv_connector->link_bad_work);

[Severity: Low]
Should cancel_work() run only when nouveau_dp_train() returns 0?

Both 0 and -EIO fall through to this line, so a subsequent enable that
attempts training and fails with -EIO cancels a pending link_bad_work
even though the link was never trained.  Saving the return value and
calling cancel_work() only when !ret would match the comment above.

[Severity: Medium]
Can cancel_work() race with an already-running
nouveau_connector_link_bad() worker and mark a newly trained link bad?

CPU0 (blocking commit 2)          kworker (from commit 1)
nv50_disp_atomic_commit()
  [holds connection_mutex]
  nv50_sor_atomic_enable()
                                  nouveau_connector_link_bad()
                                    drm_connector_set_link_status_property()
                                      lock(&connection_mutex)  [blocks]
    nouveau_dp_train() =3D=3D 0
    cancel_work(&link_bad_work)
  unlock(&connection_mutex)
                                      connector->state->link_status =3D BAD
                                      <-- overwrites trained link state
                                    drm_kms_helper_connector_hotplug_event()

Because cancel_work() does not wait for a running worker, the stale
worker sets link-status to BAD and emits a spurious hotplug event on a
healthy display.  Since cancel_work_sync() here would ABBA deadlock on
connection_mutex, nouveau_connector_link_bad() needs to re-check
synchronized link-bad state before updating the property.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/=
nouveau/nouveau_display.c
> index c1e36a004a8ce..bcafecbe4e3c0 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_display.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_display.c
> @@ -603,6 +603,12 @@ nouveau_display_fini(struct drm_device *dev, bool su=
spend, bool runtime)
>  		 * runtime PM.
>  		 */
>  		cancel_work_sync(&conn->irq_work);
> +
> +		/* nouveau_connector_link_bad()'s hotplug event can probe the
> +		 * connector, which waits for runtime PM, like hpd_work.
> +		 */
> +		if (!runtime)
> +			cancel_work_sync(&conn->link_bad_work);
>  	}

[Severity: Medium]
Does nv50_sor_atomic_disable() need to cancel link_bad_work, or should
nouveau_connector_link_bad() check whether the connector is still
enabled?

If userspace disables the CRTC before a queued link_bad_work runs, the
worker still sets link-status to BAD on the disabled connector and emits
a spurious hotplug event.  Because runtime suspend skips cancelling
link_bad_work here, disabling the last active CRTC lets that stale
worker fire after runtime suspend and wake the GPU via a userspace
reprobe.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_dp.c b/drivers/gpu/drm/nouve=
au/nouveau_dp.c
> index 019af307c669a..96a3ef5c82b59 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_dp.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_dp.c
> @@ -401,14 +401,17 @@ nouveau_dp_train_link(struct nouveau_encoder *outp,=
 bool retrain)
>  	return ret =3D=3D 0;
>  }
> =20
> -bool
> +/* Returns -EINVAL if no lane count and link rate can carry the mode, in=
 which
> + * case nothing has been trained and dp.lt.nr is 0, or -EIO if training =
failed.
> + */
> +int
>  nouveau_dp_train(struct nouveau_encoder *outp, bool mst, u32 khz, u8 bpc)

[Severity: Medium]
Should nv50_pior_atomic_enable() also handle the -EINVAL return from
nouveau_dp_train()?

nv50_pior_atomic_check() shares nv50_outp_atomic_check() and doubles
adjusted_mode.clock afterward, so DPMS-on and resume commits can reach
nv50_pior_atomic_enable() with a mode the link cannot carry.  Ignoring
-EINVAL there still attaches the PIOR without a trained link and never
schedules link_bad_work, leaving the output dark without notifying
userspace.

[ ... ]

> @@ -434,13 +438,15 @@ nouveau_dp_train(struct nouveau_encoder *outp, bool=
 mst, u32 khz, u8 bpc)
>  				outp->dp.lt.nr =3D nr;
>  				outp->dp.lt.bw =3D outp->dp.rate[rate].rate;
>  				outp->dp.lt.mst =3D mst;
> -				if (nouveau_dp_train_link(outp, false))
> +				if (nouveau_dp_train_link(outp, false)) {
> +					ret =3D 0;
>  					goto done;
> +				}
> +				ret =3D -EIO;
>  			}
>  		}
>  	}

[Severity: Medium]
Can stale dp.link_nr and dp.rate_nr after a NOT_PRESENT detect bypass
the new -EINVAL and dp.lt.nr guards?

When a previously connected DP monitor drops HPD, nouveau_dp_detect()
jumps to out on NOT_PRESENT without clearing dp.link_nr, dp.rate_nr, or
dp.link_bw.  A DPMS-on or resume commit before userspace disables the
CRTC then enters this loop, sets dp.lt.nr non-zero, and returns -EIO
instead of -EINVAL.  That bypasses the detached-SOR check in
nv50_sor_atomic_enable() and the !nv_encoder->dp.lt.nr guard in
nv50_audio_enable(), attaching the SOR and enabling audio on a
disconnected output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-nouveau-dp=
-relink-v2-0-7dd29fe01bb8@thelittleman.net?part=3D3
