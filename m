Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7F8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JG56dobt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CD5C10E67A;
	Tue, 15 Dec 2026 04:41:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4B6710E448;
 Tue, 15 Dec 2026 04:41:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80E1D411B0;
 Tue, 15 Dec 2026 04:41:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E50F1F00936;
 Tue, 15 Dec 2026 04:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797309696;
 bh=3r0rs/qSZdz5Fwh6iuhOPbecCwmvIqDsJNQwcoXTGBw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JG56dobtLmzlC9jvs/EqeLrHGcUkFm3pnvYaIcV3m6Duk2FbhnteTjvxDbfofh0NK
 SCeXVhS2KoMGGJwI7I6mL2jFa7ZtzaNO+PWMKnDAyr5h7NXtRkcd3bVgkudoNB/Bd5
 GveqSgFMSiNz/wJ6zqqDYYi0J1hMScuh3AJzHYwew5F3K8XDP85983TxeqFbG+H35p
 aj2LY6TfIzs2NTvoRlU/bL6VuLFHWCTB8Cy9ufXJ74xW1qBj0h+/n4kxpXwteHbcK6
 dhLP5dmEB44mtFTsGB/yU/cLONk0DG+FkN66paShNbjbQJ3SHpTIzCTNMbTHIpl5+P
 elrQpjq9nnTag==
Message-ID: <sashiko-outbox-269991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/i915/hdmi: Write the fastset infoframes under
 vblank evasion
To: "Alexandre Bury" <alexandre.bury@gmail.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215012727.785000-2-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-2-alexandre.bury@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 04:41:35 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/hdmi: vblank evasion ends before HDMI DIP transmit
  window
- [Low] drm/i915/hdmi: missing Fixes trailer for commit 82ab75c4520c
--

commit fc0f6d7d9e93b26db443c6c56471127aeb255005
Author: Alexandre Bury <alexandre.bury@gmail.com>

> drm/i915/hdmi: Write the fastset infoframes under vblank evasion
>
> On a fastset, intel_hdmi_fastset_infoframes() rewrites the HDR (DRM)
> infoframe from the encoder's update_pipe() hook, which runs before the
> vblank evasion critical section. Many DIPs aren't double buffered, so
> the new infoframe can be sent a frame before the rest of the commit
> latches: the vblank evasion that follows may wait past a vblank, and
> anything that waits in update_pipe(), such as an HDCP enable, can delay
> the rest by more.
>
> Call it from commit_pipe_pre_planes() instead, next to
> intel_pipe_fastset(), so that the infoframes are written in the same
> critical section as the pipe registers of the fastset, with no vblank
> in between. The HDR infoframe is now rewritten
> after the HDCP update rather than before it, with interrupts off.
> Fastsets are always MMIO commits, and the rewrite is about 15 MMIO
> accesses that don't wait. The DP infoframes and SDPs are still written
> from update_pipe().
>
> This prepares for letting a fastset change other HDMI infoframes.
>
> Link: https://lore.kernel.org/intel-gfx/awBw3DlWwFrl16Vw@intel.com/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Alexandre Bury <alexandre.bury@gmail.com>

[Severity: Low]
This fixes a fastset synchronization bug where the HDMI HDR infoframe could
be transmitted a frame ahead of the rest of the commit.  Should this includ=
e:

  Fixes: 82ab75c4520c ("drm/i915/display: Allow fastset for change in HDR i=
nfoframe")

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 19caae633d29f..008c593aaf873 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -6914,8 +6914,10 @@ static void commit_pipe_pre_planes(struct intel_at=
omic_state *state,
>  		if (DISPLAY_VER(display) >=3D 9 || display->platform.broadwell)
>  			bdw_set_pipe_misc(NULL, new_crtc_state);
> =20
> -		if (intel_crtc_needs_fastset(new_crtc_state))
> +		if (intel_crtc_needs_fastset(new_crtc_state)) {
>  			intel_pipe_fastset(old_crtc_state, new_crtc_state);
> +			intel_hdmi_fastset_infoframes(state, crtc);
> +		}
>  	}

[Severity: Medium]
Does vblank evasion actually keep non-double-buffered HDMI DIP writes
synchronized with the double-buffered pipe registers?

intel_vblank_evade_init() sets evade->max =3D evade->vblank_start - 1, so
evasion ends once scanline reaches vblank_start.  On HDMI, vsync_start
comes after the vertical front porch, and DIPs transmit 1 to 2 lines after
vsync (as noted in intel_vrr_use_optimized_guardband()).

When a fastset wakes up from evasion at vblank_start, double-buffered pipe
and plane registers have already missed the latch point for frame N+1 and
wait for frame N+2, while non-double-buffered DIPs written here still go
out at vsync_start + 1..2 for frame N+1, a frame ahead of the commit.

Commits arriving during vsync_start + 1..2 are also unevaded, allowing
hsw_fastset_infoframes() to clear VIDEO_DIP_ENABLE_DRM_GLK and rewrite the
DIP data registers during transmission, risking a dropped or torn infoframe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012727.7850=
00-1-alexandre.bury@gmail.com?part=3D1
