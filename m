Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0368606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eMKrkFhj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0929410E31C;
	Mon, 14 Dec 2026 04:31:55 +0000 (UTC)
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com
 [209.85.167.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3EB510E31C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:31:48 +0000 (UTC)
Received: by mail-oi1-f169.google.com with SMTP id
 5614622812f47-57728d859e9so1843889b6e.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 20:31:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222708; cv=none;
 d=google.com; s=arc-20260327;
 b=pEeiNWrwsVi7ytVNLQ6DQ6G/0hfwj3bAMxyVmgvkEpiSiTg1spKNmjeIJS1d6rLuT3
 5xxNqFNZL/nDY5D4eScn2DJHn3rWllcX5xQoH/djEPYFeQ+RQzBXicoe+u2SV8yxQJML
 zN7/PrsVTKanyeBHJQf55Qiq1xtzK9+/zhpwsAdiJHEtbZqNldsGun5mbsphULYo4cJh
 WHen22vulgF2W3l3+tD3o03qthq824cj0GZ3YEYmY+ySerD0FRJdiKx1xdGDwxtvVxLr
 2wzGrdDxWD9TvtEBa83S1hAKm6vSu1dbEV1jygOE5rmw3vlYQp+BaKl74Hgc/uw7QqdC
 /zsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dbeJzkuRfol1ryepVOKINXxNNHAdXFIAfzz2ygwIpiM=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=Xzm4zPXoxdDGb+nQBueFwVdOHY0RPxqKzKU+sUuqjQi8kQ1y8e2XSq9YqOjeqPqBk0
 +eyT8ECrvIyhl5Vao10H94ki6fUUfUaaiIQIDwakSRBnAzpB1e9wT+LyY6uXd/zF3TFz
 EwOlTTI0lezL0dXdGcI9KlLqtG+lyJyQaDkoWAHbaWiH387Ul8dDQVu0N38VMwv7iTPW
 qFK1HPOKK21WfXhA/Nk67qYCyF0PzyhGLsfYjINBpsDd42LyLT5Kvhd2Kl4gdvZtmn4E
 EfleQUhktGnPSxfgBn5jzkEGAdxBCvKEqFK308nxjec1rA8dtkSdj7HoMHyKKuhQ2Vpb
 ++jQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797222708; x=1797827508;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dbeJzkuRfol1ryepVOKINXxNNHAdXFIAfzz2ygwIpiM=;
 b=eMKrkFhj+BMaTynLhVqa7Ptw63Pb/XJBiHOEoawuHVSIc6X9reuPqNp+/Qh34CBBSC
 a28NORKkV7G/epAX1vEnnIy2eSOmPj8lhVzHAkrmN2F5VPXcW12lt7C1v09yEuys9gPQ
 14evE5iOW4dri/WsznzzO5+iNV0/lpGyV90dw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797222708; x=1797827508;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dbeJzkuRfol1ryepVOKINXxNNHAdXFIAfzz2ygwIpiM=;
 b=eIUAxMREGDN1neMw15FqS+ATYHL59iVK02fUoUj7HPYqfu6Zejdf7FUXCYRMhX2csE
 kHezQd6s4fTTmOQm4Q1EFdO/kGMAgILpiQ7e1BzoipLAGG6gKhFFkalcx8lRsjNVaMA4
 xLoBSNPx2Pi1Y0REV2okRWCC2eRwosnn0gfFrZQTPaX0GOqyRGW6hSWTflcQgybmSQS0
 NTXoy49n15G2KHVCjPY1kY9dwEwbRMT12dzsMIDXhYMYlZNKOyVB6gwxwwsAdcHGVyBN
 GKx6Tgg6+rK7DGy+C02XMsfg/+AakOV70dkvPhzyA43BqqY6voscCkFMg8b9DlGETmdg
 MPdA==
X-Gm-Message-State: APuU4Z/+I8LXKFhVUqJqQubYDtk7deE0RBsYp2p/85zGDxEAopJjPdLD
 KVkknaFKx7aDcdOK8fOcUa1lYoCgfpK3D9Yeq3i3yACMUZ2XjiaTPzg1/AzgBo0zuEEUbmGqHdW
 B6rPuanYWl8q6/Do7wXKpHRtZ4RLwFVKGylmIf12vKFf/ir2WxLDtZesy
X-Gm-Gg: AZFdTZeiYV1+eg9ZLLjnMy4XA6Y7YmkYLaho59V6s0zV4VBKJcb5sMq+7nO/8oNbea2
 2JreGQq9KfMIaMa+vNFIKbKJTeEgep1+69ddOstr12CSem6a2NV12eqfr7GiuXvGf2Opr3l70+f
 62xmQkaOK9HkC9tVfDlXKvUBeMuVUgdKG5g/RPRyL+3lGyGbA7TCrnj68ZJnY0H+zcZvxN0GgS9
 DcN0ZgUfLC3v8kmTS2koOQNVTiMpAoTE1uoidoo999zCKTbCRWrmoxBFrWLlWDnZSlD8sZgiZsn
 FQytxaIwL7CW4t48y8mk4MVCZAkEGzaJDfAAsDZWA1i9ncp/zMfwR1x5yjEpLKCWHtjvs0zV7Mb
 VApmUpNGhd4gG2YSZpBGKGkjBoRk/qaGUXUJdXH+fYYKW0sdmJ14EoIYv1xOlK6/mtgpzgIgT8N
 uF7O2f+6SS4Qom
X-Received: by 2002:a05:6808:2516:b0:4bb:ac05:9ebf with SMTP id
 5614622812f47-58014a3a1f2mr1143099b6e.14.1797222707756; Sun, 13 Dec 2026
 20:31:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209092741.3169037-1-wenst@chromium.org>
 <sashiko-outbox-258431@kernel.org>
In-Reply-To: <sashiko-outbox-258431@kernel.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 14 Dec 2026 12:31:35 +0800
X-Gm-Features: Aa3M54qlc5TNA8u2RKTwaztlhLrWPQikmyPmB3BPt_g1Z0ad1daZuk7w16nZ2G8
Message-ID: <CAGXv+5Evm=1k4R8ezXO7Dk8P3TnSpa40wABOWt8axJz3++ABew@mail.gmail.com>
Subject: Re: [PATCH] drm/exynos: Switch to drm_gem_fb_create()
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/exynos: unbounded chroma pitch widens interlaced VP DMA
>   OOB read
> --
>
> commit a2b770c3dbf4e8c71c6d3eea8205122cf0db4415
> Author: Chen-Yu Tsai <wenst@chromium.org>
>
> drm/exynos: Switch to drm_gem_fb_create()
>
> This patch switches exynos_drm_mode_config_funcs.fb_create to
> drm_gem_fb_create() and drops the driver's custom framebuffer creation
> helpers and IS_NONCONTIG_BUFFER().
>
> > diff --git a/drivers/gpu/drm/exynos/exynos_drm_fb.c b/drivers/gpu/drm/e=
xynos/exynos_drm_fb.c
> > index 4cff2b2b630f7..e73bf05e68a21 100644
> > --- a/drivers/gpu/drm/exynos/exynos_drm_fb.c
> > +++ b/drivers/gpu/drm/exynos/exynos_drm_fb.c
>
> [ ... ]
>
> > @@ -158,7 +33,7 @@ static struct drm_mode_config_helper_funcs exynos_dr=
m_mode_config_helpers =3D {
> >  };
> >
> >  static const struct drm_mode_config_funcs exynos_drm_mode_config_funcs=
 =3D {
> > -     .fb_create =3D exynos_user_fb_create,
> > +     .fb_create =3D drm_gem_fb_create,
> >       .atomic_check =3D drm_atomic_helper_check,
> >       .atomic_commit =3D drm_atomic_helper_commit,
> >  };
>
> [Severity: Medium]
> Can switching to drm_gem_fb_create() leave fb->pitches[1] unbounded for a
> 2-line NV12/NV21 framebuffer and widen the interlaced VP DMA read out of
> bounds?
>
> exynos_user_fb_create() checked height * mode_cmd->pitches[i] +
> mode_cmd->offsets[i] against exynos_gem[i]->base.size, which bounded
> pitches[1] even when the chroma plane height is 1.
> drm_gem_fb_init_with_funcs() instead computes:
>
> drivers/gpu/drm/drm_gem_framebuffer_helper.c:drm_gem_fb_init_with_funcs()=
 {
>     ...
>                 min_size =3D (height - 1) * mode_cmd->pitches[i]
>                          + drm_format_info_min_pitch(info, i, width)
>                          + mode_cmd->offsets[i];
>     ...
> }
>
> For a linear NV12/NV21 framebuffer with fb->height =3D=3D 2, plane 1 has =
height
> 1, so mode_cmd->pitches[1] drops out of the GEM size check and is only
> capped at UINT_MAX - offsets[1] by framebuffer_check().
>
> In interlaced mode on Exynos4 Mixer, vp_video_buffer() adds fb->pitches[1=
]
> directly to chroma_addr[0] and writes the result to VP_BOT_C_PTR:
>
> drivers/gpu/drm/exynos/exynos_mixer.c:vp_video_buffer() {
>     ...
>                 } else {
>                         luma_addr[1] =3D luma_addr[0] + fb->pitches[0];
>                         chroma_addr[1] =3D chroma_addr[0] + fb->pitches[1=
];
>                 }
>     ...
> }
>
> Although vp_video_buffer() already reads past a 2-line chroma buffer in
> interlaced mode, dropping the pitch bound lets a DRM master or lease hold=
er
> point VP_BOT_C_PTR at an arbitrary 32-bit offset past the GEM object,
> causing out-of-bounds DMA reads or SysMMU page faults.
>
> Checking the interlaced bottom-field bounds during plane atomic check wou=
ld
> prevent this.

Yes. I will send a separate patch adding plane atomic check to cover this.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209092741.31=
69037-1-wenst@chromium.org?part=3D1
