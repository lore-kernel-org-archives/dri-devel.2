Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C7E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1eMZkWE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E8981122AA;
	Tue, 15 Dec 2026 21:14:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 724791122A8;
 Tue, 15 Dec 2026 21:14:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 49EFA446DC;
 Tue, 15 Dec 2026 21:14:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057B01F01564;
 Tue, 15 Dec 2026 21:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797369258;
 bh=DBN6GbCANJuNW0/hUQHNsCjSdNTfC4iLrurv24jKJuI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R1eMZkWEyrzPaakMJ0YoSaWcRiCLmNskECDLK7oPjEiq151qkVSqtJNMYViU5YHHJ
 /RpDA52ZXmW9Bvm/Lja9vzH8g6yGTknt+cLgwYXhsuGJfERId4ShDuJ9aPHHmTg2of
 YxumeYk/CMr/lS0C5cf+7GVHTayD0ya8Wm0cgbSK794QaKH49IyaHs+aV33MVQeSoQ
 Angpm5Ek0/Sgjie5t09MSAHTYwjrud5N1a3lr52RPRW4CzvFZhUh/AZ1PeB5n+7JeF
 LxGwutSaNJ9T0ENxUfSBD42OarxHdJYcllwem2EXvno0h7Il0ahn0sllmQkr5g/BCx
 FvVKiQMZQQnFA==
Message-ID: <sashiko-outbox-271458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/i915/display: Add quirk for unreliable link
 status on CH7511
To: bitey <s.mavlenkov@mail.ru>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261215210122.12329-3-s.mavlenkov@mail.ru>
References: <20261031182948.5605-1-s.mavlenkov@mail.ru>
 <20261215210122.12329-1-s.mavlenkov@mail.ru>
 <20261215210122.12329-3-s.mavlenkov@mail.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:14:17 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/display: CH7511 OUI byte-order mismatch and missing
  00:00:00 variant
- [Low] drm/i915/display: pure sink CH7511 quirk duplicates shared
  drm_dp_helper table
- [Low] drm/i915/display: data race on intel_dp->quirks.mask in link
  status check
--

commit 2a445a074c51ba7166c7d6b8704a0c924f3cadec
Author: bitey <s.mavlenkov@mail.ru>

drm/i915/display: Add quirk for unreliable link status on CH7511

This commit adds a DPCD quirk for the Chrontel CH7511 bridge to skip the
link status check in intel_dp_needs_link_retrain(), preventing an endless
link retraining loop after training finishes.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..a88f2e8cffe95 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c

[ ... ]

> @@ -2529,6 +2530,17 @@ intel_dp_needs_link_retrain(struct intel_dp *intel=
_dp)
>  	if (link_recovery_autoretrain_pending(link_training))
>  		return true;
> =20
> +	/*
> +	 * The Chrontel CH7511 DP-to-LVDS bridge does not maintain the DPCD
> +	 * link status fields after the training pattern is disabled: the
> +	 * interlane alignment and per-lane status bits all read back as zero
> +	 * even though the link is up. Skip the link status check for such
> +	 * sinks, otherwise the bogus status triggers an endless retrain
> +	 * loop.
> +	 */
> +	if (intel_has_dpcd_quirk(intel_dp, QUIRK_DP_LINK_STATUS_UNRELIABLE))
> +		return false;
> +
>  	/* Retrain if link not ok */
>  	return !intel_dp_link_ok(intel_dp, link_status) &&
>  		!intel_psr_link_ok(intel_dp);

[Severity: Low]
Can intel_has_dpcd_quirk() race with intel_init_dpcd_quirks() on
intel_dp->quirks.mask?

On the short HPD path, i915_digport_work_func() -> intel_dp_hpd_pulse() ->
intel_dp_short_pulse() -> intel_dp_handle_link_service_irq() ->
intel_dp_check_link_state() calls intel_dp_needs_link_retrain() without
holding mode_config.connection_mutex.

Meanwhile, connector re-detection in intel_dp_detect() ->
intel_dp_detect_dpcd() -> intel_dp_get_dpcd() -> intel_init_dpcd_quirks()
clears intel_dp->quirks.mask in place before repopulating it:

CPU0                                  CPU1
intel_dp_detect()
  ...
    intel_init_dpcd_quirks()
      intel_dp->quirks.mask =3D 0;
                                      i915_digport_work_func()
                                        ...
                                          intel_dp_needs_link_retrain()
                                            intel_has_dpcd_quirk()
                                            <-- reads 0 (data race)
      intel_set_dpcd_quirk()
        intel_dp->quirks.mask |=3D ...

If the short HPD handler reads zero during that window,
intel_dp_check_link_state() misses QUIRK_DP_LINK_STATUS_UNRELIABLE, logs a
spurious link-not-ok dump, and queues link_check_work.

Building the mask in a local variable and publishing it with WRITE_ONCE(),
paired with READ_ONCE() in intel_has_dpcd_quirk(), avoids both the data
race and the transient zero value.

> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/dr=
m/i915/display/intel_quirks.c
> index 4c9ba3887bf29..2ad6451772bc1 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.c

[ ... ]

> @@ -327,6 +335,15 @@ static const struct intel_dpcd_quirk intel_dpcd_quir=
ks[] =3D {
>  		.sink_oui =3D SINK_OUI(0x38, 0xec, 0x11),
>  		.hook =3D quirk_enable_dpcd_backlight,
>  	},
> +	/* Chrontel CH7511 DP-to-LVDS bridge */
> +	{
> +		.device =3D DEVICE_ID_ANY,
> +		.subsystem_vendor =3D PCI_ANY_ID,
> +		.subsystem_device =3D PCI_ANY_ID,
> +		.sink_oui =3D SINK_OUI(0x2b, 0x02, 0xf0),
> +		.sink_device_id =3D SINK_DEVICE_ID('C', 'H', '7', '5', '1', '1'),
> +		.hook =3D quirk_dp_link_status_unreliable,
> +	},
>  };

[Severity: Medium]
Are the bytes in SINK_OUI(0x2b, 0x02, 0xf0) reversed?  The commit message
says the quirk matches the Chrontel IEEE OUI F0:02:2B, and other DPCD OUI
entries across DRM use MSB-first order.

If CH7511 sinks report f0:02:2b, this entry will not match and the endless
retrain loop will remain.  If the tested adapter actually transmits the OUI
in reverse byte order, that contradicts the commit message and needs a
comment explaining it.

In addition, drivers/gpu/drm/display/drm_dp_helper.c already lists a CH7511
bridge with a zeroed OUI (00:00:00) from commit 7974033e527a ("drm/dp: Add
DP_DPCD_QUIRK_NO_SINK_COUNT").  Because intel_init_dpcd_quirks() requires
an exact 3-byte memcmp() on ident->oui, those CH7511 bridges will not match
this entry either.

Also, the commit message says this was tested on a CH7511 DP-to-HDMI
adapter, whereas the new comments in intel_dp_link_training.c and
intel_quirks.c describe it as a DP-to-LVDS bridge.

[Severity: Low]
Should this quirk live in the shared dpcd_quirk_list[] table in
drivers/gpu/drm/display/drm_dp_helper.c instead of intel_dpcd_quirks[]?

This entry uses DEVICE_ID_ANY and PCI_ANY_ID, so it is a host-independent
sink quirk rather than a GPU-plus-panel combination.

dpcd_quirk_list[] and enum drm_dp_quirk already host the existing CH7511
quirk (DP_DPCD_QUIRK_NO_SINK_COUNT), and i915 already queries them via
drm_dp_has_quirk().  Adding it there keeps CH7511 quirks in one place and
allows other DRM DP drivers to share the workaround.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215210122.1232=
9-1-s.mavlenkov@mail.ru?part=3D2
