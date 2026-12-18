Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BF5606A683
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cF4o5/aS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E2AC10E330;
	Fri, 18 Dec 2026 09:13:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92D5F10E330
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:13:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 17132613F1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:13:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2DCE1F000D9;
 Fri, 18 Dec 2026 09:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585226;
 bh=Q26V98Ja3k9jjJYLoz0KfkpF2OitozO7ogMUb/AqZms=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cF4o5/aSFlSUH3+rN6vaYjgDdt30N0yNQ6FQzcNqPMOkbn7NwPJwvYN03KIk7F94o
 GRr8Y5eugK0bz2vOhrQ7Lh3dElTzEgmtrGjrWemKZDDPYnbyWIBbZaxZaNvml2l6qJ
 rbwNIxENudy9kIn/7gwi0p/NRPOHWCYdZ8sDPzuui7vR2alltlxJnltboX3JTq1FYM
 +Nl8zFQ52QNeiFVJjJ4TOmj7KokhC1gMi2KegOJqw2foLawYITtdpmr+4kXn5cLidi
 L6xiQyrBxg0bkFaxu+ojnQE2sBz43aDC8BAaSHDWQKY1ZYJabHfGEc4pF8uKunkejI
 K6SbcEQ2GnCCw==
Message-ID: <sashiko-outbox-277120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/29] drm/atomic-state-helper: Provide comparison
 macros
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-11-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-11-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:13:46 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm: unprefixed STATE_CHECK_* macros pollute public header
  namespace
- [Low] drm: unparenthesized args and multiple evaluation in
  STATE_CHECK_* macros
- [Low] drm: duplicated boilerplate across seven scalar STATE_CHECK_*
  macros
--

commit 80040e9d4d3a04a505f074be0a945cbaca8bf0bb
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic-state-helper: Provide comparison macros

This commit adds drm_atomic_helper_print_state_mismatch() and a set of
STATE_CHECK_* comparison macros to simplify atomic_sro_compare_state
implementations.

> diff --git a/include/drm/drm_atomic_state_readout_helper.h b/include/drm/=
drm_atomic_state_readout_helper.h
> index 0a5d3083342c6..7eac80b8ff0b1 100644
> --- a/include/drm/drm_atomic_state_readout_helper.h
> +++ b/include/drm/drm_atomic_state_readout_helper.h

[ ... ]

> @@ -41,4 +51,245 @@ int drm_atomic_helper_sro_check_state(struct drm_atom=
ic_sro_state *state);
>  int drm_atomic_helper_sro_readout_state(struct drm_device *dev);
>  void drm_atomic_helper_sro_install_state(struct drm_atomic_sro_state *st=
ate);
> =20
> +void __printf(4, 5)
> +drm_atomic_helper_print_state_mismatch(struct drm_printer *p,
> +				       const char *name,
> +				       const char *field,
> +				       const char *format, ...);
> +
> +#define STATE_CHECK_BOOL(r, p, n, sa, sb, f)				\

[Severity: Low]
Should these 14 STATE_CHECK_* macros carry a DRM_ prefix?  Because
include/drm/drm_atomic_state_readout_helper.h is a public header, generic
unprefixed names stay active across every translation unit that includes it
and risk preprocessor collisions with drivers or other headers.

Prefixing them (for example DRM_STATE_CHECK_* or DRM_SRO_STATE_CHECK_*)
would avoid collisions and match other public macros in include/drm/.

> +	do {								\
> +		static_assert(__same_type(sa->f, sb->f),		\
> +			      __stringify(f) " field types don't match"); \
> +		static_assert(__same_type(sa->f, bool),			\
> +			      __stringify(f) " is not a bool");		\
> +		if (sa->f !=3D sb->f) {					\
> +			drm_atomic_helper_print_state_mismatch(p,	\
> +							       n,	\
> +							       __stringify(f), \
> +							       "expected %s, got %s", \
> +							       str_yes_no(sa->f), \
> +							       str_yes_no(sb->f)); \
> +			r =3D false;					\
> +		}							\
> +	} while (0)

[ ... ]

> +		if (!drm_mode_match(&sa->f, &sb->f,			\
> +				    DRM_MODE_MATCH_TIMINGS |		\
> +				    DRM_MODE_MATCH_CLOCK |		\
> +				    DRM_MODE_MATCH_FLAGS)) {		\
> +			drm_atomic_helper_print_state_mismatch(p,	\
> +							       n,	\
> +							       __stringify(f), \
> +							       "expected " DRM_MODE_FMT ", got " DRM_MODE_FMT, \
> +							       DRM_MODE_ARG(&sa->f), \
> +							       DRM_MODE_ARG(&sb->f)); \

[Severity: Low]
Can the unparenthesized sa, sb, and r arguments in all 14 STATE_CHECK_*
macros misparse caller expressions or evaluate sa and sb multiple times?

Because -> binds tighter than casts or unary &, passing (struct foo *)a
parses as (struct foo *)(a->f), and passing &a->sub to &sa->f in
STATE_CHECK_DISPLAY_MODE expands to &&a->sub->f.

Every macro also evaluates sa and sb repeatedly, up to 14 times in
STATE_CHECK_DISPLAY_MODE via DRM_MODE_ARG().  Capturing (sa) and (sb) once
in typed locals inside the do { ... } while (0) block and parenthesizing
(r) =3D false would avoid both problems.

[ ... ]

> +#define STATE_CHECK_S32(r, p, n, sa, sb, f)				\
> +	do {								\
> +		static_assert(__same_type(sa->f, sb->f),		\
> +			      __stringify(f) " field types don't match"); \
> +		static_assert(__same_type(sa->f, (s32)0),		\
> +			      __stringify(f) " is not an s32");		\
> +		if (sa->f !=3D sb->f) {					\
> +			drm_atomic_helper_print_state_mismatch(p,	\
> +							       n,	\
> +							       __stringify(f), \
> +							       "expected %d, got %d", \
> +							       sa->f, sb->f); \
> +			r =3D false;					\
> +		}							\
> +	} while (0)

[ ... ]

> +#define STATE_CHECK_U64(r, p, n, sa, sb, f)				\
> +	do {								\
> +		static_assert(__same_type(sa->f, sb->f),		\
> +			      __stringify(f) " field types don't match"); \
> +		static_assert(__same_type(sa->f, (u64)0),		\
> +			      __stringify(f) " is not a u64");		\
> +		if (sa->f !=3D sb->f) {					\
> +			drm_atomic_helper_print_state_mismatch(p,	\
> +							       n,	\
> +							       __stringify(f), \
> +							       "expected %llu, got %llu", \
> +							       sa->f, sb->f); \
> +			r =3D false;					\
> +		}							\
> +	} while (0)

[Severity: Low]
Could the seven scalar macros (STATE_CHECK_S32, STATE_CHECK_S32_X,
STATE_CHECK_U8, STATE_CHECK_U16, STATE_CHECK_U32, STATE_CHECK_U32_X, and
STATE_CHECK_U64) share a single internal helper macro?

They repeat the same comparison and mismatch-reporting block, differing only
in the integer type, type description string, and format specifier.
Factoring them through one helper parameterized by those three would drop
the duplicated boilerplate and keep future updates in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D11
