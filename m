Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C893A606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNguYA5X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0EDD10ED58;
	Wed, 16 Dec 2026 13:45:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F3BC10E7E7;
 Wed, 16 Dec 2026 13:44:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 391FC4321F;
 Wed, 16 Dec 2026 13:44:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0001F01567;
 Wed, 16 Dec 2026 13:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428698;
 bh=QG3eZCg9hU0XMUiqfjHceN/uPsBzsBy/38DQK+RMyts=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fNguYA5XNI2VU7QzLZQx+sTZCJtccG2CjlW1DTLVq8aT0LZvLTgLMgmYMShMjl5aB
 foXpzTlN99ecDp0PkN+TRrBc18hqeX421TFws8K4iTsefQTdEEkpNnd6uXfWDVavYS
 Af871I7KMeB403feP0864FDhBhm3MTl8MCFMOZh1H4aJ+KwDGIIIQcLuvKO/IPXgD6
 xy25DQ8u+urz66Vhrwzmj4LDhIGlrPbYIgdcoE18VKViaC7OLuLoDF3oMPooZ9f48L
 LPE477WIGXGgAcTwHHVn5BnS853KHUv3cIv1JuT7Z4CnN0UknUNap1gAEr+kMg4t7w
 oLR4mG5iYZqJw==
Message-ID: <sashiko-outbox-273092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] drm/i915/display: Add quirk for unreliable link
 status on CH7511
To: bitey <s.mavlenkov@mail.ru>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216132857.10189-3-s.mavlenkov@mail.ru>
References: <20261215210122.12329-1-s.mavlenkov@mail.ru>
 <20261216132857.10189-1-s.mavlenkov@mail.ru>
 <20261216132857.10189-3-s.mavlenkov@mail.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:44:57 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/display: CH7511 OUI byte-order mismatch and missing
  00:00:00 variant
- [Medium] drm/i915/display: stale desc.ident leaks CH7511 quirk across
  DP hotplug
- [Low] drm/i915/display: CH7511 sink quirk duplicates shared
  drm_dp_helper table
- [Low] drm/i915/display: commit message DP-to-HDMI contradicts
  DP-to-LVDS comments
--

commit f15332a544d8d06dda3a22db0ffc0d02fbbff3e7
Author: bitey <s.mavlenkov@mail.ru>

drm/i915/display: Add quirk for unreliable link status on CH7511

This commit adds QUIRK_DP_LINK_STATUS_UNRELIABLE for Chrontel CH7511
sinks and skips the DPCD link status check in
intel_dp_needs_link_retrain() when the quirk is active.

> Tested on Ivy Bridge (HD Graphics 2500, device 0152) with a CH7511
> DP-to-HDMI adapter on v7.3, v7.4-rc2 and v7.4-rc7.

[Severity: Low]
Is the tested CH7511 hardware a DP-to-HDMI adapter or a DP-to-LVDS
bridge?  Both newly added comments in intel_dp_link_training.c and
intel_quirks.c describe it as a DP-to-LVDS bridge, contradicting the
commit message.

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

[Severity: Medium]
Can stale intel_dp->desc.ident leave QUIRK_DP_LINK_STATUS_UNRELIABLE set
after unplugging a CH7511 adapter and plugging in a different DP monitor?

On disconnect, intel_dp_detect() does not clear intel_dp->desc or
intel_dp->quirks.mask.  On reconnect, intel_dp_get_dpcd() does not zero
intel_dp->desc and ignores a negative return from drm_dp_read_desc(),
which returns early on AUX failure without clearing desc->ident:

drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_get_dpcd() {
	...
		drm_dp_read_desc(&intel_dp->aux, &intel_dp->desc,
				 drm_dp_is_branch(intel_dp->dpcd));

		intel_init_dpcd_quirks(intel_dp, &intel_dp->desc.ident);
	...
}

If drm_dp_read_desc() fails for the newly attached monitor,
intel_init_dpcd_quirks() matches the stale CH7511 descriptor and keeps
QUIRK_DP_LINK_STATUS_UNRELIABLE set, disabling link status checks and
automatic retraining for an unrelated display.  Clearing intel_dp->desc
and intel_dp->quirks.mask on disconnect, and zeroing intel_dp->desc before
drm_dp_read_desc() (or on error), would prevent leaking the quirk across
hotplug.

> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/dr=
m/i915/display/intel_quirks.c
> index e619b4a1d4079..ee03aa6d4bdfa 100644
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

[Severity: Medium]
Does SINK_OUI(0x2b, 0x02, 0xf0) reverse the OUI bytes relative to the
commit message's F0:02:2B, and does it miss CH7511 units that report an
all-zero OUI?

drm_dp_read_ident() reads DPCD bytes directly into ident->oui without
byte-swapping, and intel_init_dpcd_quirks() compares sink_oui with an
exact 3-byte memcmp().  If the tested CH7511 firmware stores its OUI
little-endian on the wire, that contradicts the commit message and needs
a comment; otherwise standard MSB-first F0:02:2B units fail to match and
remain stuck in the retrain loop.

Separately, dpcd_quirk_list[] in drivers/gpu/drm/display/drm_dp_helper.c
already matches CH7511 bridges reporting OUI(0x00, 0x00, 0x00) with
DEVICE_ID('C', 'H', '7', '5', '1', '1'), which this exact-OUI entry also
misses.

> +		.hook =3D quirk_dp_link_status_unreliable,
> +	},
>  };

[Severity: Low]
Should this host-independent sink quirk live in the shared
dpcd_quirk_list[] in drivers/gpu/drm/display/drm_dp_helper.c (using
enum drm_dp_quirk and drm_dp_has_quirk()) instead of intel_dpcd_quirks[]?

Every other entry in intel_dpcd_quirks[] matches a specific host PCI
subsystem ID for an internal panel, whereas this entry uses wildcards for
all host PCI fields.  Core DRM already hosts a CH7511 entry in
dpcd_quirk_list[], distinguishes sink from branch descriptors via
is_branch, and logs the quirk mask in drm_dp_dump_desc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216132857.1018=
9-1-s.mavlenkov@mail.ru?part=3D2
