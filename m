Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2256E606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=tKmFT6xB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DA1B10E10C;
	Wed, 16 Dec 2026 08:42:08 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C162410E10C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:42:01 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c5578d07096so311745066b.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:42:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797410520; cv=none;
 d=google.com; s=arc-20260327;
 b=qSThWtNMqPl4O4UjwsRIEFAzCNLWjyyUEYmNbKeFQhInTNn5aIE/L3x+ipKq2SN28d
 /L+00CjiukohW+dXSgqcymgCZYd1zPV4xnl0AVh/r4Lw88odb65X9mpVccReT6ddVQR+
 SA4yYPa50s+6UKoF8jU9xExiIHNl6AIlleQlqsVTWi2WAf6oLEn8VlpqrzDgwn/RDXCq
 IHJv5VSUKa8Bzny+vOUsU1o3gQgunuSxjEdIZFrYFoJk6RMaudGQOkYIsygw9CFuP81d
 pT9VfHgILp2IK8gKrjzb/PQOqkzBiwE4bQ9pCtI0GSn/L0V+UvqvSJ7pNtz9mDhLhTAA
 YFZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
 fh=K9eySvnamfEeNCjfjeA5SvF4ka64Z4fdMVXKdLJR6ME=;
 b=c/3ooMm/sOkWoKO4fbmLex+id2ry5mH6ZxdMSs2T9ucrX9fRDEpSLnmZ9059KhwwHE
 QmwzdHx9kEw7uAKHBMPaVIIan25/HLH116Hxz8iTtXIucP2GTGMyKm70ywifMA+Cx5yE
 FgAVFBUClG8GdLqNs0yufk//TUWmsxaqCxJqVXvi5I5GQkpGTatWYDZ6/4WrHmeum2DY
 RFmEjLj4K18tfTHKN3UN+s/M1Y2V3/zzInZO3ryJrL4992c4d7An4KMsZg4GIjKysAJI
 l/luQk68R0uFgWE828lBHjC6srTTvCQ8ltwCxa/aGCmXsPY1EWTilVmaihLAMRk8wMG+
 3+yw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797410520; x=1798015320; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
 b=tKmFT6xBJW7HS3v+ZbDgrTAm4kvzQqZbYQFuyGOO5iz3szIltVTsCx9dd7eHeGifyc
 P0Nufhfn/4ik2JztX0Hqe221pXMTy9xoUDRdyh5AhmtCbLU2XviYrtOaOdgifkcn7QO1
 zjrJHewDF68DZSq7HNO1JsRMOw5tKT8fwvIehXIbq57V+yAfByZjLD9PX25Tv+4EniTJ
 Ze3LkwjpK/Mxr8614R2pwXWlUOR3AHwoJtneGfdRDR7uoPEazV4k9QoVv17J+qL5Srjg
 UrqgQl7Y4h5zswgX1iZIpPJi2yUxehg7ams69jAK/BaVZwuWcnFZhjNooNSLCMxc+Zg4
 vY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410520; x=1798015320;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
 b=oUCr2fx0NJkBNb2kVptMRtsMt2uFg4YHNu/yO1uzhyFU7g+sEODxRydTuGOxS194V0
 pTS3G26ti4TNlA/5JRViOr2KT5ltGJVQs3o2Odn4f/P5DeRXq+jjBL0xJ5PtelZpfHQ8
 ydkdxYgfZ4s5oMWlaDXWnrC6hKNvGxLYV+a2Ey0r8RmgL5ONJl6W4BHL1ts9UpPp8xFQ
 zS3MFwgWpSLgfl5T+0RGty9XtLeohlKjJMNDY1vp8N4+kp3ltL9FefuCAdigPboCLcCN
 MXhX7xZ9A1SufF61Nbofcj5ABhQjvVo+CNtIRZfL3RI7dF9Z69ciy/MANRBmFfr8eVPT
 gC5g==
X-Forwarded-Encrypted: i=1;
 AL+hErHAyKygR/uU8nEGoKUxkkj13HCoqhsk+n9BwaVyaMP8zhY3BHKl+B0lAUakV68bQj3+Vc6eLO15bTE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCilCtChSgLfs9BUaejiFsBk4E8bF5+5WbqyCK0Yr+TMNVkpk4
 rnyNjTNDtzXOzoOPLJ5c9Let3JATgcWewq0atqnHu8y0SOPToavVgIunPFFIXqjDFxzfWzO9TOe
 w/2auUFcCNwNmJRIIbYTCivwakKYkHzGLdXJ3cDsqlg==
X-Gm-Gg: AZFdTZcc9/J+aD11OLQSCeqKDeIzY1WMOqHJ+r/JB8NfFvQABYeBKcIURJFVVsSTuf/
 nhuOcfRggapPW8SvMM5snhwCRKCs4KADXAMbXlsP5EnFUSvtSxEGYfvcL16wTYdkU7ies9kskbH
 GMk348KTuCzuMD8SlTjB/ZFhvDadtoQedqqPPuy70aWlfleT91zyCP8ltANXLwkY0w1axbR400K
 B1M2VVkVl3Js5vFMZt9czm/9w05Y3UcIuvbjsWLAy5AqrAsKmeeT3s9XVEngD8u1H3rGRVfSmRx
 Y//GX0TwqwnFopYu/xOHntxkThd3ekZhYW59w51Q8FSJPfprKIqlcajQpcIcQINmCxstUwBvJ6v
 SQM+aS2c2rucmKN+KnxKox6kZof5VlzGYtClSCaTxuL0FcMFpcaRIhkgEUJ2tfH0xnbZmwTnOVi
 tdW0HsMFXaBwweAA==
X-Received: by 2002:a17:907:3f96:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c5675416419mr111372066b.21.1797410519913; Wed, 16 Dec 2026
 00:41:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
In-Reply-To: <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:41:49 +0400
X-Gm-Features: Aa3M54qKrqUBqQUXD5wwANSRPvnSuyLbcrfc8zQQkhQb74pWHf9qSgk4ftOXxKk
Message-ID: <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:32=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chip=
s.com> wrote:
>
> Hi Alexey,
>
> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
> > Hi Chaoyi,
> >
> > On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.com>=
 wrote:
> >>
> >> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>
> >> HDMI and DP generally require an accurate pixel clock, otherwise it
> >> may cause display glitches.
> >>
> >> Let's check it in vop2_crtc_atomic_check().
> >>
> >> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >> ---
> >>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 +++++++++++++++++++=
+++++++++
> >>  1 file changed, 29 insertions(+)
> >>
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gp=
u/drm/rockchip/rockchip_drm_vop2.c
> >> index 76d151b8bc52..16c0e4ae24d1 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct =
vop2_video_port *vp,
> >>         return 0;
> >>  }
> >>
> >> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> >> +                                       struct drm_crtc *crtc,
> >> +                                       struct drm_atomic_commit *stat=
e,
> >> +                                       struct drm_crtc_state *crtc_st=
ate)
> >> +{
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >> +       unsigned long request_rate, round_rate;
> >> +
> >> +       if (crtc_state->active &&
> >> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> >> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> >> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_DisplayPor=
t)) {
> >> +               request_rate =3D crtc_state->mode.clock;
> >> +               round_rate =3D clk_round_rate(vp->dclk, request_rate *=
 1000) / 1000;
> >> +               if (round_rate !=3D request_rate) {
> >
> > This looks overly strict. I'm pretty sure the VESA spec allows for a
> > ~0.5% tolerance around the requested rate, so this check will fail on
> > perfectly workable pixel clocks for weird display modes (i.e. not 594,
> > not 1188 but some obscure non-round rate - I've run into a lot of
> > those when sampling a dozen of different monitors my colleagues had
> > access to).
> >
> > Should the check be on a range around the requested rate instead? In
> > my testing, up to ~0.2% deviation worked fine, but not necessarily
> > 0.5%. This is important because we only use a table lookup for PLL
> > rates in Linux, lacking the automatic parameter calculation that the
> > vendor kernel and U-Boot use. We cannot realistically anticipate the
> > parameters for every single obscure dclk rate that every display
> > vendor decided to include in their EDID.
> >
>
> Yes, the current implementation is still quite rough. The main reason
> I did this is that the HDMI PLL can basically generate any frequencies
> we want . I will relax the requirements in the next version.

HDMI yes, but DP less so, as it relies on a system PLL for its dclk
sourcing. Furthermore, our current defaults leave the dclk parents at
a shared system PLL rather than a dedicated fractional PLL, which
further complicates things for DP. In my local Flipper tree I'm
reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
for some months in our testing, so I'll probably send patches for that
after the merge window (though I can't vouch for other SoCs).

For HDMI I would expect that this check always passes anyway - doesn't it?

Best regards,
Alexey
