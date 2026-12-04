Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC593606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXfjH/tC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CEFC112E7E;
	Fri,  4 Dec 2026 09:45:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EBC110E647;
 Fri,  4 Dec 2026 09:45:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3889062437;
 Fri,  4 Dec 2026 09:45:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBF41F000C2;
 Fri,  4 Dec 2026 09:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796377510;
 bh=+NFYS/jW7wDaclXkmpOVFsxXd2m88e2WOc7stz7K5Dg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NXfjH/tCHkFHAfcw53RWmVhOh1/L/EXOdLxQU+71opmKz4yk+Hz0Sf9KZRtuFV2nV
 G6bWt6C48M9rs6vpYAl0e2ScTgg1ToA0Meqame0Kt/NYlcO5/mqx8jalKyP8FEY0RS
 VxYf4kIOCEcuGrgxADAMcsuT0F82Y3bsBSBl7bhVPiIjuPEg/XpfEH75oG8UyCYLr+
 aAvFhOQE+ymt2Hm1gaoRXvV/a2wqrlLSSw7+DMkuB+KOUR+L9s94+cbjYpXGFMosar
 STRvm0kycePogRlKF7geqqgNgaYuLM4LQYmTFgBS1930TmGSJYvfX2u3S/d5fRiM1s
 EfY9+tJrk1nVQ==
Message-ID: <sashiko-outbox-249538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/15] drm/i915/dp: Forget the PCON FRL training
 state on a long HPD
To: "Ankit Nautiyal" <ankit.k.nautiyal@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261204085746.391918-2-ankit.k.nautiyal@intel.com>
References: <20261204085746.391918-1-ankit.k.nautiyal@intel.com>
 <20261204085746.391918-2-ankit.k.nautiyal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:45:10 +0000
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/dp: long HPD without modeset breaks HDMI FRL link
  recovery
- [Medium] drm/i915/dp: unlocked intel_dp->frl.is_trained write races
  with enable
- [Medium] drm/i915/dp: unlocked race on frl.is_trained in
  intel_dp_hpd_pulse()
- [Low] drm/i915/dp: missing Fixes tag for PCON FRL state reset on long
  HPD
--

commit f7ef6c5b005b15275af0bf3883f1f982970ce603
Author: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

> drm/i915/dp: Forget the PCON FRL training state on a long HPD
>
> Currently, the intel_dp->frl.is_trained is cleared only when the HDMI link
> status IRQ reports the link down. A sink disconnect, or a PCON that resets
> itself and drops the HPD, doesn't clear it. As a result, the FRL training
> is skipped at the next enable although the HDMI link is gone.
>
> Clear the flag on a long HPD. The next enable then reads the state of
> the PCON, and trains the link if it is not already in FRL mode.
>
> Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

[Severity: Low]
This looks like a bug fix for PCON FRL training state tracking.  Should
this include:

  Fixes: ced42f2df5fd ("drm/i915: Add support for starting FRL training for=
 HDMI2.1 via PCON")

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 0c7c57d9f3abf..179e0d8b89c2c 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -7140,6 +7140,13 @@ intel_dp_hpd_pulse(struct intel_digital_port *dig_=
port, bool long_hpd)
>  		intel_dp->reset_link_params =3D true;
>  		intel_dp_invalidate_source_oui(intel_dp);
> =20
> +		/*
> +		 * The HDMI link of a PCON is lost with the sink, forget its
> +		 * trained state, so that the FRL training is checked again at
> +		 * the next enable.
> +		 */
> +		intel_dp->frl.is_trained =3D false;

[Severity: Medium]
Can clearing intel_dp->frl.is_trained on a long HPD break FRL link
recovery when no modeset follows?

If a transient long HPD occurs while the upstream DP link stays up and
the sink EDID is unchanged (such as a Type-C HPD deassert/reassert
without unplugging), intel_dp_detect() reports the connector connected
and intel_dp_check_link_state() -> intel_dp_needs_link_retrain() only
checks the upstream DP link via intel_dp_link_ok(), so no encoder enable
runs.

intel_dp->frl.is_trained then stays false while the stream remains
active, causing intel_dp_handle_hdmi_link_status_change() (which gates
recovery on intel_dp->frl.is_trained && !is_active) to silently ignore
later HDMI link drops until a full modeset occurs.

[Severity: Medium]
Can this unlocked write to intel_dp->frl.is_trained race with modeset
enable and lose the long HPD invalidation?

intel_dp_hpd_pulse() runs from i915_digport_work_func() with no modeset
locks held, while mtl_ddi_pre_enable_dp() (and tgl_ddi_pre_enable_dp() /
intel_enable_dp()) calls intel_dp_check_frl_training() before
intel_dp_start_link_train() calls intel_hpd_block():

CPU0 (modeset enable)             CPU1 (dig_port_work)
mtl_ddi_pre_enable_dp()
  intel_dp_check_frl_training()
    intel_dp_pcon_start_frl_training()
      poll intel_dp_pcon_is_frl_trained()
                                  i915_digport_work_func()
                                    intel_dp_hpd_pulse(..., true)
                                      intel_dp->frl.is_trained =3D false
      intel_dp->frl.is_trained =3D true  <-- overwrites long HPD reset

Because intel_dp_pcon_start_frl_training() polls DPCD for up to 1.5s
without blocking HPD, a sink disconnect or PCON reset in that window is
overwritten back to true, so the next enable skips FRL training even
though the HDMI link is gone.  The concurrent plain read/write is also a
data race (contrast intel_dp_invalidate_source_oui() above using
WRITE_ONCE()).

[Severity: Medium]
Can a delayed long HPD in i915_digport_work_func() also clobber a
freshly trained intel_dp->frl.is_trained state back to false?

CPU0 (modeset enable)             CPU1 (dig_port_work)
                                  i915_digport_work_func()
                                    intel_dp_hpd_pulse(..., true)
                                      intel_dp_read_dprx_caps()
mtl_ddi_pre_enable_dp()
  intel_dp_check_frl_training()
    intel_dp_pcon_start_frl_training()
      intel_dp->frl.is_trained =3D true
                                      intel_dp->frl.is_trained =3D false
                                        <-- clobbers trained state

If intel_dp_hpd_pulse() is delayed behind another port or inside
intel_dp_read_dprx_caps(), it can clear intel_dp->frl.is_trained right
after FRL training finishes, disabling later HDMI_LINK_STATUS_CHANGED
recovery.  Later in this series, commit "drm/i915/dp: Store the PCON FRL
rate in the crtc state" adds an unlocked write to
intel_dp->frl.trained_rate_gbps beside this one, which can also leave
torn state with is_trained true and trained_rate_gbps zero.

Serializing FRL state updates with modeset enable, or blocking HPD
across FRL training, would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204085746.3919=
18-1-ankit.k.nautiyal@intel.com?part=3D1
