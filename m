Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C91606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GozGIaVN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C78F510E1D9;
	Wed, 23 Dec 2026 09:13:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 280D410E1D9
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 09:13:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 01A246117F;
 Wed, 23 Dec 2026 09:13:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943451F000D9;
 Wed, 23 Dec 2026 09:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798017188;
 bh=lRQ0LOxO64fzMGMl5jzwvqgQkD6TRPMs9gPx4XwRJEY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GozGIaVNuE2vTi7gSN/0zRgnjGseI846bJB3sygTR8QHvEsvBHGu0FhBULxx+xAsI
 oNmZISfdj1AnRA1BFfJ9LudzH6F6XQ80yZ8h2tCJ/AkcFbxnbPdO0vJqs08nlf9dB/
 JOijwU2o5cFZ9CYSc3syn2She41YR4pUuFHfZiLkqeDt5wmJ1Htf4pwUR1U44pE/b2
 Q3R+ZEYxb+ZOqjBeofwf9N3KqbX5r1ZLV/TM7KrGYUrjE1J01MjGRE4zNzN0QGNW04
 blCvUEgf6DBY0oCI9BI16wt/ArJAXyXYzwEObbnaLeSQhZR56AERu4EhMw4IGkJBZb
 JqnJGDZd8HHDA==
Message-ID: <sashiko-outbox-285854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/ast: Add 1920x1080 mode with negative vsync
To: oushixiong1025@163.com
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223090135.552482-1-oushixiong1025@163.com>
References: <20261223090135.552482-1-oushixiong1025@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:13:08 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/ast: SyncNP res_1920x1080 entry mismatches CVT-RB timings
  and VBIOS table
- [Low] drm/ast: commit message misstates res_1600x900 and res_1440x900
  polarities
- [Low] drm/ast: missing Fixes trailer for sync-polarity regression in
  255b3ff65d8f
--

commit efb5028e9eb42603939d95679e5feb96feea8fde
Author: Shixiong Ou <oushixiong@kylinos.cn>

> drm/ast: Add 1920x1080 mode with negative vsync
>
> ast_vbios_find_mode() skips a mode if its sync polarities differ from
> the ones in the mode table. res_1920x1080 only has SyncPP, so a display
> that describes 1920x1080 as +hsync -vsync, as the Lenovo TE23-10 on an
> AST2500 does, never gets FullHD offered.
>
> Add the SyncNP entry, like the tables for 1600x900 and 1440x900 already
> carry both polarities.

[Severity: Low]
Is this comparison with res_1600x900 and res_1440x900 accurate?  Neither
table carries SyncPP; both hold distinct CVT-RB (SyncNP) and standard
CVT (SyncPN) entries with different timings, clocks, and
refresh_rate_index values rather than duplicated timings.

>
> Signed-off-by: Shixiong Ou <oushixiong@kylinos.cn>

[Severity: Low]
This fixes a regression from 255b3ff65d8f ("drm/ast: Always validate H/V
sync flags"), which removed the fallback pass when sync flags did not
match.  Should this include:

  Fixes: 255b3ff65d8f ("drm/ast: Always validate H/V sync flags")

> diff --git a/drivers/gpu/drm/ast/ast_vbios.c b/drivers/gpu/drm/ast/ast_vb=
ios.c
> index 0953e6dd39761..c704864f8b40d 100644
> --- a/drivers/gpu/drm/ast/ast_vbios.c
> +++ b/drivers/gpu/drm/ast/ast_vbios.c
> @@ -107,6 +107,9 @@ static const struct ast_vbios_enhtable res_1920x1080[=
] =3D {
>  	{ 2200, 1920, 88, 44, 1125, 1080, 4, 5, VCLK148_5,	/* 60 Hz */
>  	  (SyncPP | Charx8Dot | LineCompareOff | WideScreenMode | NewModeInfo |
>  	  AST2500PreCatchCRT), 60, 1, 0x38 },
> +	{ 2200, 1920, 88, 44, 1125, 1080, 4, 5, VCLK148_5,	/* 60 Hz */
> +	  (SyncNP | Charx8Dot | LineCompareOff | WideScreenMode | NewModeInfo |
> +	  AST2500PreCatchCRT), 60, 1, 0x38 },
>  	AST_VBIOS_INVALID_MODE,					/* end */
>  };

[Severity: Medium]
Can this SyncNP entry drive mismatched timings on CVT Reduced Blanking
displays?

SyncNP (+hsync -vsync) is standard VESA CVT-RB polarity (2080x1111 at
138.5 MHz for 1920x1080@60Hz), but this entry pairs it with full-blanking
2200x1125 timings at VCLK148_5.  Because ast_vbios_find_mode() matches
only resolution, refresh rate, and sync polarity, a CVT-RB mode matches.

ast_crtc_helper_atomic_check() then overwrites adjusted_mode->crtc_*
totals with 2200x1125 without updating adjusted_mode->clock, driving a
hybrid 2200x1125 @ 148.5 MHz signal with negative vsync while
ast_set_vbios_mode_reg() writes 138 MHz into VGACR93.

Both entries also reuse refresh_rate_index 1 and mode_id 0x38, so
ast_astdp_encoder_helper_atomic_mode_set() selects the single
ASTDP_1920x1080_60 profile on AST2600 DisplayPort despite negative vsync.

If sync polarity does not distinguish real VBIOS table entries, falling
back in ast_vbios_find_mode() would avoid synthetic duplicate rows and
also cover other polarities such as SyncPN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223090135.5524=
82-1-oushixiong1025@163.com?part=3D1
