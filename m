Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28816606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 05:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGPJxIVq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58BB410E58F;
	Mon, 14 Dec 2026 05:35:17 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE74010E58F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:35:10 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1b5d5f0ba39so2470357c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226510; cv=none;
 d=google.com; s=arc-20260327;
 b=ksXU+bcrqCcBw72vTrb7j3HDzQznblhe3sGjhjOKKIcjlQKOHvrcQRcf6I7Byd3mSi
 D4yt56Es8MQKkb5cjGDgp0xepyOw4N5zbo2U+gJx8+KCtAnjSnxDY3O7J4F4sQBxXrt9
 IQN3p06TAZK8l+2VPOdQWRy235eYHvXocmnnLHEBYpMpC6wXmeC60KkmxAZyeX8n5VPN
 CUgehoC3g8Kd9PVJaTXJfxWyl/v27kuAP7QGFD3IrCwOGpG2Kd6HTkWOVntBiy4SxJrD
 5oBWX2s/FljQ5wI4hskanm8bvmrLOZPn4ZYA8tkKzJuNuAi8+qtXHBM5rOFSs37zY+t/
 oqEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3UlF2ovwQhYMabDOpGm/vITlvfd5uhR4olGQwSdq+4Y=;
 fh=sMEaqmMTMQAZ9zkhHaT1bY7qqgUQF8dDbuRQpf5covk=;
 b=Boj+urLyHkw2zcyF2DYhvNR1OKJ4mbKZji6mAyo/kZ/uaJo9Rix/zTLdz0JGaSxLlg
 Iir0E8yfNVXn4zRa9Jzo9H5lOa6Z3dYBRmuZJhA5A1Cqa9EmXr0SqyPmRx4b/BrcdlZ6
 7oBZik9LIMDtv97x2Fd7TZcDnD5GYnSI9qwn8kC6TvdZO8uHQoY+IbCYt1+ae68bNsFO
 7M4gzALFJmgfk+rbi3HeWQ6C3aSKXumFsfVOOR3ZagJpbIbn0JkRUHExc8Ba9SP3dSWN
 uVkMsHGci22CyYQmNFiFfyguosvTzXw59jdetrukMTyGjkjr09pKEUe4PSnyLYF1a6rc
 ceVg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797226510; x=1797831310; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3UlF2ovwQhYMabDOpGm/vITlvfd5uhR4olGQwSdq+4Y=;
 b=KGPJxIVqGMvrKyQIK/XYP+tuCRnkh+vVw036PAd2akASmA25IY23rNTtQ5kZWiPZD+
 HAsrRUtoLcl0v4SMPJZIUKzmKGIEcgApVsP2Bd/0sNVMFWbnp0nA2zIvFevdPnH01oDY
 5cEFsyoccMM1KSBuhLdNJN5KgZtBk494JQQVahpKLYv0M0HlOAmoy6vMdK0DMmmj2R5T
 0bimwcyDo35dpAT0P/krUKFSPfas6NCo77hTI/Erp8i/fBeUFMEsCOpzqNN7OKU6AGu1
 kfHAkbNe3eCnbkyCCLLlcxNjrC99tzQKoQ4p5yawACUl18zcjPgmEmkEFbcB1bA+SsVO
 IIwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797226510; x=1797831310;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3UlF2ovwQhYMabDOpGm/vITlvfd5uhR4olGQwSdq+4Y=;
 b=SLvrsRzg0oEsdFIuUJ7EzisXsJIuCfPOzOBercJ6+vhXP7RPB0yzAroirNbOtimWxh
 SIIuosJKXWeq/4tJnUshq7FJoGxVlJmZKAtescisol5AuWtU7ZCVlzSjP07rCHxeRoeJ
 WtXEJ3dIhNZxql9diKr+0PVGEpcRL5/OGjFE//+/SfAQvLlsCPh/ODwp+KaaOto8FD1Q
 TdfCSOGH6TVX1ItG1duCEAkRo8k4I4Aha9wdpPBNg2vX0rMtIYwZMtee4nrZ6zj6c/eh
 BhaqgYAi8qbmIR+zuGqj1rTWHGt0BAR1pSm8CxC+6M2vKx6GQbTCAFeIYOIyHhTL+5Qk
 sBPg==
X-Forwarded-Encrypted: i=1;
 AL+hErE0Ik5lMEZrvEsNSA2f2D51HmE2m7vOTyDmCb9gx/tAHYzy1uYhUen7ERwOEFB762h1iACaZrKLPcg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z94BaddGPe6IfmSeSYW2b//1IVEKGmcdteuQ1sfBOW+U7CxFyNL
 hIuhcCgMclCYgBB6vMDPcxGqcCXa/YXI0Cjtw73pQLYyvP4ZaiurAbki7dcTPGHbQaq3ODCH0oU
 IB2eGA2a/ZK0O0q2likmkkoe4qUdimVk=
X-Gm-Gg: AZFdTZfzTE8UGoNeOXHcWxTUxg6xxcIov9cjXZyMcfCgCx7eycV0GMrUrvBEhLSvfbH
 9yQ6Evk9Z8TKR8lUqCEBKwPS+tgItIALNmtz/p2iOcsdm3AWS2nfOjCmLMrTQeyral7fiRucCGY
 JXoXYEeog3gJM9zm6jQ3hxEuOopmUvW80y+oCkidiWn4qeCKZyIIjwbIcKbDvYED9TMVcAT+kuS
 rdSWQ26XeqNXv3gfnZ5fqskpIFf2ZHTO8X0Q2s/MLpx9iJJjnU9J+PoFT0EV/2Y1JVLCnDgv6mJ
 5ZZSzSRASMxDOWSGdB/qEHi1cuyg/Phi9yk3AUNml6yyFsvzaJkhg4jQgoM8HnS1ex9OLY3u1fS
 3bOFit5FB7CBexGZkEn8eYBJhhL44R80FXfq4m/EJWiRnV9ANDlhKicyoV8jMa8HD714e+CSSHb
 WtcSGdA8anEbkrQf1QuVRorTRqg+P9tKg+yoGvJZwFylfyPONwJitb
X-Received: by 2002:a05:701b:4586:10b0:1b6:137f:e2d3 with SMTP id
 a92af1059eb24-1b6252f7d13mr3769007c88.41.1797226509774; Sun, 13 Dec 2026
 21:35:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
In-Reply-To: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
From: Mario Kleiner <mario.kleiner.de@gmail.com>
Date: Mon, 14 Dec 2026 06:34:33 +0100
X-Gm-Features: Aa3M54psXe76F0fh-PUyoLuc9N-iLsvbi__yxjZik1I642F40YgVrvSTIh8hMMY
Message-ID: <CAEsyxyitA5QCMzY1PYF5AzYrdBWPzDQsk=3a8v42e+fGDyy6mQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/amd/display: stop advertising 64 bpp formats on
 DCE 11.0
To: hornejd@etsu.edu
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hmm. It looks like a weird way for 64 bpp to fail, as if the color
crossbar is somehow misprogrammed? But looking at the code I can't see
anything obviously wrong or different with the hw programming in
general or wrt. color crossbar, compared to older or more recent
working DCE gens, and the current code worked perfectly fine when
testing on DCE 8.3 and DCE 11.2 (Polaris 11), so maybe this is really
just some odd hardware bug specific to DCE 11.0? In the commit logs we
can see that DCE 11.0 had other specific problems wrt. high color
depth modes which needed workarounds, so maybe disabling 64 bpp for
DCE 11.0 only as in this series is the only thing to be done?

Anyhow, series is Acked-by: Mario Kleiner <mario.kleiner.de@gmail.com>


On Sat, Dec 12, 2026 at 5:31=E2=80=AFPM Joshua Horne via B4 Relay
<devnull+hornejd.etsu.edu@kernel.org> wrote:
>
> On Carrizo (DCE 11.0), the 16 bpc unorm formats and fp16 are accepted by
> KMS on the primary planes but scanned out with wrong colors, or as a
> black screen for XRGB16161616F and ARGB16161616F. Userspace that picks
> one of them gets a wrong picture. Changing the plane registers from
> debugfs gave no correct output (details in patch 1), so this series
> stops advertising the 64 bpp formats on DCE 11.0. The 8 and 10 bpc
> formats are unchanged.
>
> Patch 1 turns fp16 off in the DCE 11.0 plane cap. Patch 2 skips the
> 16 bpc unorm formats in amdgpu_dm_plane_get_plane_formats() when the
> DCE version is 11.0, since dc_plane_cap has no field for them. The two
> patches do not depend on each other. If a plane cap field for the
> 16 bpc unorm formats is preferred, I can redo patch 2 that way; it
> would have to be set in every DCE and DCN resource file.
>
> Tested on an A10-8700P (ASUS X555DA) with an eDP panel, on v7.4-rc3 with
> the series applied: the primary planes list no 64 bpp format, AddFB2
> refuses them, XRGB8888 output gives the same CRTC CRCs as before, and
> the amdgpu_dm_plane KUnit tests and the plane init tests in amdgpu_dm
> pass. The run had KASAN, lockdep and kmemleak enabled and showed no
> reports from the code the series changes. All eight 64 bpp formats were
> tested for colors before the series. Only display pipe 0 was driven; the
> other pipes and Stoney are untested.
>
> I used an AI coding assistant (Claude Code) for this series. It wrote
> the code, the commit messages and a draft of this letter, and wrote
> and ran the test scripts on my hardware. I reviewed the series and the
> test results, and I am responsible for it.
>
> ---
> Joshua Horne (2):
>       drm/amd/display: stop advertising fp16 on DCE 11.0
>       drm/amd/display: do not advertise 16 bpc unorm formats on DCE 11.0
>
>  .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c    | 12 ++++++++---
>  .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.h    |  3 ++-
>  .../display/amdgpu_dm/tests/amdgpu_dm_plane_test.c | 24 +++++++++++++++-=
------
>  .../display/dc/resource/dce110/dce110_resource.c   |  2 +-
>  4 files changed, 29 insertions(+), 12 deletions(-)
> ---
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> change-id: 20261206-dce11-64bpp-99a07d43dc87
>
>
