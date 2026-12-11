Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C15D606A335
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfBxuwEB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E65B810E97E;
	Fri, 11 Dec 2026 18:03:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 348C910E97E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:02:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5EA2560601
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:02:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EAA1F01562;
 Fri, 11 Dec 2026 18:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797012178;
 bh=eId1OK5ZfCBo3IkHVwi0mh+V+pzE0Y9dEk4MFPzAlMA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kfBxuwEBM7WiK2VkPBGZ802KfOgLXEXke+S2XQs4jVoY0+qkUSlR1kq6f3Wc+kcaV
 7kg5fZAt8wBDiE4T6vmTX0q1ZyTUOU14Qxc+twPufieHRKfVupKlBAeG3c5JwMIVxE
 IsxiilFdMW7tL2W8/bS6XQwvBGnfbz/oczYKwYq30nYzgbNqN85k7S4/vJF2OckK6o
 ji37C53kOxxtxtqQxJmj2LoX4Y8Vt98in43KoMjpLFq5K76RqEMo77PpXMdyrMB1qg
 nejOlcNhY+X9ki6/mTM12RfwixW+epld8DVj9aeMuVa5HnISriiokJ8RWeKcipQ3am
 zZ+EsCkGt1H1A==
Message-ID: <sashiko-outbox-264206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/30] drm/atomic-state-helper: Provide comparison
 macros
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-11-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-11-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:02:57 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm: STATE_CHECK_DISPLAY_MODE checks unrecoverable
  picture_aspect_ratio
- [Low] drm: missing header includes in
  drm_atomic_state_readout_helper.h
--

commit 583ac2810fcee47481d78ae1016fcdbdbf668019
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic-state-helper: Provide comparison macros

This commit adds drm_atomic_helper_print_state_mismatch() and a set of
STATE_CHECK_* macros to compare DRM atomic state fields during hardware
state readout.

> diff --git a/include/drm/drm_atomic_state_readout_helper.h b/include/drm/=
drm_atomic_state_readout_helper.h
> index cf5b6cb904cb8..03693bdb322db 100644
> --- a/include/drm/drm_atomic_state_readout_helper.h
> +++ b/include/drm/drm_atomic_state_readout_helper.h
> @@ -3,12 +3,14 @@
>  #ifndef DRM_ATOMIC_SRO_HELPER_H_
>  #define DRM_ATOMIC_SRO_HELPER_H_
> =20
> +#include <linux/string_choices.h>
>  #include <linux/types.h>

[Severity: Low]
Should this header also include linux/build_bug.h, linux/stringify.h,
linux/string.h, linux/hdmi.h, drm/drm_modes.h, drm/drm_fourcc.h, and
drm/drm_property.h for the symbols used in the STATE_CHECK_* macros?

Right now any translation unit that includes this header and expands one
of those macros without pulling those headers in transitively will fail
to build.

[ ... ]

> +#define STATE_CHECK_DISPLAY_MODE(r, p, n, sa, sb, f)			\
> +	do {								\
> +		static_assert(__same_type(sa->f, sb->f),		\
> +			      __stringify(f) " field types don't match"); \
> +		static_assert(__same_type(sa->f, struct drm_display_mode), \
> +			      __stringify(f) " is not a drm_display_mode structure"); \
> +		if (!drm_mode_equal(&sa->f, &sb->f)) {			\
> +			drm_atomic_helper_print_state_mismatch(p,	\
> +							       n,	\
> +							       __stringify(f), \
> +							       "expected " DRM_MODE_FMT ", got " DRM_MODE_FMT, \
> +							       DRM_MODE_ARG(&sa->f), \
> +							       DRM_MODE_ARG(&sb->f)); \
> +			r =3D false;					\
> +		}							\
> +	} while (0)

[Severity: Medium]
As reported by Tomi Valkeinen on v10 [1], does calling drm_mode_equal()
here cause false-positive mismatches on mode->picture_aspect_ratio?

drm_mode_equal() checks DRM_MODE_MATCH_ASPECT_RATIO and
DRM_MODE_MATCH_3D_FLAGS, but readout cannot recover picture_aspect_ratio.

Non-HDMI outputs have no AVI infoframes, and on HDMI
drm_hdmi_avi_infoframe_from_display_mode() maps HDMI_PICTURE_ASPECT_NONE
to the VIC default, making the mapping non-invertible.

Committing a standard CEA mode with an explicit picture_aspect_ratio
therefore fails state comparison, and since DRM_MODE_FMT omits
picture_aspect_ratio, the log prints two identical-looking modes.  Using
drm_mode_match() without those two flags would avoid this.

[1] https://lore.kernel.org/r/144b784f-2487-465f-8399-69a7393f55da@ideasonb=
oard.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D11
