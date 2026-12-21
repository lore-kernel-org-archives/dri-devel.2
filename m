Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C4E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FPuO3T8N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7341110EDF2;
	Mon, 21 Dec 2026 09:00:35 +0000 (UTC)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8213D10EE03
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:00:29 +0000 (UTC)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-ce3ecf37de5so3102744a12.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797843629; x=1798448429; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cuG+ruF9WvdzNkX7Yd2+qP4w23TF3Ox5/RJBO4pC7/4=;
 b=FPuO3T8NOc6536snfemJKXPyhQV4o3ggGrPRjEefDY+ZseK5L1oIMboYuBeRV2OheU
 tpYrhhhXLv7KONJwJbaSNincv09dbebXsuHSkK7SIbpwycyHPKGpbbv7rlh4SR7BaR73
 Y/L+IKtCWZzPVvrISpDt7PcUusJh+sgPejOk0C3jibuOBJPl7O07Mlyt1yel8RQq5xak
 ouLn0KTB9J5IcuNjKJC5RjigFKV+n6Y4EWudzo6LBziRHmQZTVV1eCmszf9f6ypLxG1k
 l1JHGil3ks2jcKRYa8CJW47XfKuIL/stMIUmfVygPhQdvCDIzzMy+JEuO0lxJHxdnlL1
 edeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797843629; x=1798448429;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cuG+ruF9WvdzNkX7Yd2+qP4w23TF3Ox5/RJBO4pC7/4=;
 b=coxRYU1rGwBvnG7NdLouy9c/WL13qJrUK4mcdTbWgZFgdyklmmjl41rNd2pklxf6Uo
 klDJG7xuo1WozFWhODWPHHWPumWAeKKfI/mHC84A/oW/TQmK6UzwjyhkTuzDVcPp6Ysh
 fT1queqiPRrTdc6rxGVaexEnWEu5ZZ++uYt4GTG6hmR2hb16TFHbrSjGQToVTwxv1XFh
 gno0eAf1bMsN6ysgUuCz13OdEPEYUPHvVEE/qiYIklwOb4GPFrt9Oxs7S6booId193uZ
 olqYmG/uuvSbBONRgC4rHP8ikfaRY42jgjYvojItrwMO3a5l/G6LUJsFAdNJc36Cr7Fo
 elIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhdewymNprwpuwrJ4PICaNuIgY43Dx8w2BH4Tj+muqEtjs4t24BWjeN/mV9/KCmKEhyt0vjE24gH0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEMZAKtZjTKMlXKRX+QcnBv46JCWKIkpPHYB/CjW0/jreHZaDK3
 nvCnKaeujONXeje0CQ0SMhuuI9Xq3F/lLg4h8rTvzbw1PQUI/t01RbBqAEoQIBrvTLY=
X-Gm-Gg: AZFdTZe7GRuoN7Ue9A3YWXiUW7jy4mOHEWpa1Lu60li4V/mTF9NFX3CQV3fzrdMJotF
 b1mJzzlcnC+BSKvCE8Kh2pJK3gvDOvYC/op6G+2Vyp52mIPtD2RCBTFeBeiX8rY+p9+gXA5hFmu
 S49Iu12cZSBFhigWmI6J08DH8NSe2YnTiHieGeV0Mfg1HjR6GrA7GJZ48CsClxjIPhecq90dbf8
 dKwvd+NpbLD2VHTl91eC+/nad3AIQbo7Yr0BW7wWRYZgTUsOuuUVd5z/FWJoBZV7Wu06qfAAgYs
 LMWT+AqPCWv2VCfKPOqHxSQ4fTtik11PSApMk8V/g4P1iyr+XDimnhPSD6b3MhLiZ0tXA9rUvmP
 KfjmKlxF2lePHjuvmB+Zh7TXZJ2nbAE4UwpM5nYn9fYJJTOGOfJ0vYvaSZQigyevkqnhllN0Tlg
 Q+LkSOP6gthzlrSzn/4UgGSBVXmv0u1JRnbWCb8yff6xAu3QotIzDjkKDh1ZWNv1zQRO8NbftFz
 I73olffftlsTNOe3h9Uk7YyauvAGjzQspa2qln7t+NsNZS6p0FnONJs5V97bVOcaYmUUfElh2Wb
 plaWgs6dP6QEtuKRasPmaInCwW+21rLXc45TIq5biV1jo8GUQxwkgWFKmbV9ZA3jiBLowwVnYXV
 yisa+lHmb
X-Received: by 2002:a17:90b:57e7:b0:3b9:b95a:8d09 with SMTP id
 98e67ed59e1d1-3b9b95a8dfbmr5570015a91.16.1797843624236; 
 Mon, 21 Dec 2026 01:00:24 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c27e43c6sm9107107a91.12.2026.12.21.01.00.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:00:23 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v9 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 17:00:06 +0800
Message-Id: <20261221090006.2562227-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281194@kernel.org>
References: <2f7aea45e22177abe6cbc809f4f5df6265c442d2.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281194@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the review. Replies below; the code changes are in v10.

On Mon, Dec 21, 2026 at 08:18:12AM +0000, sashiko-bot@kernel.org wrote:
> [Medium] drm/i915/panel: no fallback if VRR anchor fails atomic check
>
> Can an anchor that passes connector->base.helper_private->mode_valid() still
> fail later in intel_dp_compute_config() or intel_atomic_check(), breaking a
> valid lower-refresh-rate modeset?
>
> intel_dp_mode_valid_format() is a stateless pre-filter: for eDP with DSC it
> sets dsc without checking compressed link bandwidth against max_rate, and it
> cannot check atomic constraints such as max_requested_bpc, HDR min_bpp,
> global CDCLK, or DBuf/memory bandwidth.

A real fallback would mean re-running the mode selection and the whole
atomic check again from intel_panel_compute_config_vrr(), which the
single pass intel_atomic_check() does not support, so I don't think this
is fixable within the atomic check framework.

The mitigations are the pre-filters: the anchor candidates are the
panel's own EDID fixed modes, and (new in v10, see below) every candidate
is now validated against both the connector mode_valid() and the device
wide intel_mode_valid(). The remaining stateful constraints (CDCLK, dbuf,
DSC compressed bandwidth) reject a timing that the panel itself advertises
as a native mode; userspace requesting that same high refresh rate native
mode would hit the exact same failure. So the worst case is a -EINVAL on
a modeset that was already at the edge of what the link can do, versus
the guaranteed flicker on every 60 <-> 120 switch that the wrong clock
family gives. I think that trade-off is acceptable, and it is what the
commit message documents.

> [Medium] drm/i915/panel: VRR anchor allows joiner modes that disable
>   VRR/LRR
>
> Can panel_anchor_fixed_mode() pick a high-refresh fixed mode that requires
> pipe joining, breaking VRR/LRR or failing a single-pipe modeset?

The quirk panels here are eDP, where the pipe joiner is only enabled with
panel.vbt.edp.pipe_joiner_enable, and the fixed modes involved are
2560x1440/2880x1600 class timings that comfortably fit a single pipe; I
have not seen a joiner candidate on any of the tested panels.

panel_anchor_fixed_mode() runs from the panel code, which has no
visibility into CRTC/pipe availability or the joiner candidate list; that
state belongs to the DP/CRTC side of the atomic check. Given that a
joiner-only candidate would be caught by the same failure mode discussed
above, and that the panels this quirk targets do not produce one, I would
rather not add a heuristic filter for it here.

> [Medium] drm/i915: panel_anchor_fixed_mode() bypasses
>   intel_mode_valid() checks
>
> connector->panel.fixed_modes holds raw EDID modes before DRM probing runs
> dev->mode_config.funcs->mode_valid, and intel_dp_mode_valid() only calls
> intel_cpu_transcoder_mode_valid() for minimum blanking. An anchor candidate
> can therefore skip transcoder upper bounds (htotal_max, vtotal_max), the
> 64 us WM_LINETIME check, vscan > 1, and unsupported flags.
>
> In addition, panel_vrr_stretch_ok() returns true early when
> drm_mode_vrefresh(fixed_mode) == vrefresh, leaving an unstretched anchor
> with vtotal > VRR_STRETCH_VTOTAL_MAX unchecked.

Fixed in v10:

- panel_anchor_fixed_mode() now also runs
  dev->mode_config.funcs->mode_valid() (i.e. intel_mode_valid()) on every
  candidate in addition to the connector mode_valid(), so the transcoder
  htotal/vtotal upper bounds, the WM_LINETIME check, vscan and the flag
  checks are all covered.
- panel_vrr_stretch_ok() no longer returns early when the requested
  vrefresh equals the fixed mode's own refresh rate, so an unstretched
  anchor is also bounded by VRR_STRETCH_VTOTAL_MAX.

> [Low] drm/i915/panel: panel_vrr_stretch_ok() applied to non-quirked
>   panels
>
> The commit message states that panels without the quirk keep the closest
> fixed mode selection and are otherwise unaffected, and describes the vtotal
> limit only as a fallback guard on the anchor path. However, this check in
> intel_panel_fixed_mode_vrr() and the 64-bit vtotal calculation in
> intel_panel_compute_config_vrr() apply unconditionally to all VRR panels.

Fixed the commit message in v10: it now documents that the vblank stretch
bounds check in intel_panel_fixed_mode_vrr() applies to all VRR panels,
with or without the quirk, instead of claiming panels without the quirk
are unaffected.

> [Medium] drm/i915: VRR anchor check breaks post-fastboot fastsets and
>   resume
>
> After the first non-internal commit preserves the BIOS-booted clock family
> (e.g. 60Hz), intel_atomic_check() clears new_crtc_state->inherited. Any
> later allow_modeset commit that stays at 60Hz while toggling a
> fastset-capable property (such as VRR_ENABLED, scaling_filter, or
> broadcast_rgb) sets mode_changed = true and now anchors to the higher clock
> family, turning a fastset into an unexpected full modeset.

That commit has allow_modeset set and mode_changed == true, so it is a
full modeset already; anchoring it to the highest clock family is exactly
the intended policy: every full modeset lands the pipe on the anchor
family so that all the seamless switches after it stay within the modes
that family can reach. A genuine fastset (mode_changed == false) never
reaches intel_panel_compute_config_vrr()'s anchor path, so nothing turns
a fastset into a modeset here.

> Conversely, during __intel_display_driver_resume(), if firmware re-enables
> eDP before intel_modeset_setup_hw_state() runs, readout marks the active
> pipe with both hw.enable and inherited set, so resume skips anchoring and
> leaves the pipe on the firmware clock family.

That is the deliberate, documented trade-off: on a pipe the firmware left
enabled we keep the firmware clock family, because forcing an anchor
there would require a full modeset during resume, and the commits made
during resume must not take the panel down. If the firmware family is the
low refresh rate one, the first user initiated allow_modeset commit will
anchor, and the seamless switches after that stay on the high family.

> [Low] drm/i915/panel: VRR anchoring policy overloaded onto DRM EDID
>   quirk
>
> Should i915 VRR clock-family anchoring policy be gated on the DRM core
> DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE quirk?

As discussed in the review of patch 1: the quirk table is the opt-in list
of the panels that were actually tested, and the EDID fixup and the i915
anchor are two halves of one policy keyed on the same panel property (the
EDID preferred timing not being the highest refresh rate one). A
compliant MRR+VRR panel whose EDID already prefers the highest refresh
rate mode does not need the EDID fixup, and it can be added to the quirk
table if it is ever reported to hit the clock family issue. Keeping the
anchor gated on the quirk avoids changing the behaviour for the whole
VRR panel population without per-panel testing.

Jianeng Ceng
