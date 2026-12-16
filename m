Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA64D606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=wVD1zCB+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F33C1126C7;
	Wed, 16 Dec 2026 10:11:07 +0000 (UTC)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67DCD1126C7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:11:00 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so139567866b.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:11:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415858; cv=none;
 d=google.com; s=arc-20260327;
 b=kEXpbhtQObv2J0273ds3qi4nNSfcbcjkUp7tBco2AMhty9KS1WAgvb6mjfot06oqPk
 ceb4OvbYzXRSTe6H+OM3ViLmV09H+sA5/rsjlooWYWLRDhFDTHuExxMJamm3nT5z3Q3c
 smPdPWz/xMOGORPRZD+0elwBFVHekws0GKcknAQ08G0yI+ylPLaStB2EB88V6XlG4Ugp
 TMmyiHlKD4lf3uBNxOv09JC0pRk5lsVmz8gMoIV9W30Ni7gBpPxmIGNLjyKpiWacRqBi
 RS3Fpwl3JCrEUH+2grSiufbXsc6AAoCRGAiFkflEX44kv2yJzs8ncfuauw+k9/arKUB8
 VIiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
 fh=slRMR6vZxBgWI6PsgImBHIjUn79aZtvD0aozMy+iW1Q=;
 b=XR1rqZwjFojeW2eQp4uBAtDJReFE5RK1DyVEYjbfEVET0GuTPUkwd820xp0ZPlzoUz
 NZIuPUZaAdfeRe/BKE+jfXY8mNff0mxyaXoTyaVnzGbfTbMKB1wyeFXKcVQ1/7R+UlRC
 M34K/M28cgbldc6bqDY0NzUYI072vSsjw4HceCuPc7NV8AJG5UMmeU9lCX/AyyoXTZ/2
 vSYaOTxhzogSz/C5WtMYZVm5BBc9lTEfWbKQqbKGWcu0lvc7BG0rfcSHRZnPNdyfIrEa
 YFMdhYJ4QCo7hSNNDDWyt7jhc+SSAPe7wMyAPOsrgVrJNSg07PNGpVwf49dW+E+PfUbw
 FkCQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797415858; x=1798020658; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
 b=wVD1zCB+paDN1uybX35Nb9RqwgdeNyAM42w+TxeKW9/myP0OQvMMkrettxE/XfvqwS
 kh/AtCuP9KDJSjw87iJR8bNP+zVPak7x+5zpeuEJbD6+/v9FoD4vDhLuAFh6gQKR2S8q
 /lIEA21brxQzMZtK/NPLru6NWI7R4rq0TXpwqHqCBbWh73itelgb9oFzQHN08eg1CvTc
 jIPtDKxlQxvMML9geVtLo2pCV4PKI5d1sMOQHLRyxzSSiHpBKmQdhAZbnd+ScuM0gTl4
 71GIygq5rlQdCGlpK1bpf+F/Z2NcD9a9DSMs5G+OlmU8VHdlAlXORieW1ZVeiLVR5fg4
 57uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415858; x=1798020658;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
 b=fqDfuMSgtGZBzGsQokW/fALchqGO4rEZ1sci6A1sb3W3HHZEaEJf5+cULAp8VjS4zH
 +wuef0FqdtfFDMqk0M+YSoIEfs4LqNgtUea09OxSeUeqSoK+hCqJImxVXbnaZ9ghNrcH
 j67nHna4pKGreRb3xXjIHC6G8qDe/GdCDle9h12VIFLUwW9wN58qqkfEX+VX7ze6yd4a
 A0pmnrq2QpSVJZ1xbTHWS16EEdwd0/OGzON3SbfPLqTAnkHFPjNWhWlebrZLF4gtuL1U
 05F5Qu+zSsfotAl0K9nXIVHb9FsDTDN+7S0g4n+UC3rPc/ZXbrx+fYbehXPcuAV0aTrm
 wA/g==
X-Forwarded-Encrypted: i=1;
 AL+hErGei6kSqkp1LjQKx9RvoG1kztG7O51l3G1juoM5HLELUbIbUkLLTvt6pn2Cfy8DbQ6jRRuqS6OocLI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFGWWURxY7O7L26pNpKIn3ICH+WWpGcO0kKVOEwFr0ALQDXkaBb
 DR5P4oQkn6t53nR+ar9z8gjyECY8HZJt7sWtSqlo9GUVtZw0+GE/kmVOK5jQ1OiCx7I3V6L0MTF
 yu9Efc2MvXV+946NfNy7D2dIDtAQ+ZYPiDTMLXlfoHg==
X-Gm-Gg: AZFdTZd5EIOSu1Ue0PT6KgaC2v2P+0Dd7AfyBvRhe5L43GHddO3xV7Zo9c7cuEa7XAs
 0L1ke28QseA41OqHrSEtWKe130gVOoutXqqx/kl14hrqCqeXo1B9gZSuB1T3Pd6xEUbRbxjLgtt
 4YpB4E/Pl6Un71qvrzAw91b3jtNHHYQr6km7MYe7RPELugx9751CF4ljF4kULgqzfuByXYQwYDj
 FWnXzjdyeya5jyMjr7QUmXGwewHeNQz6g0tiBjF99cSMH8PF/NGR7aUdt8dtCM3oX1LPDT762ZU
 R2VHT+woB0ymZ19wtaOPgFLzSQz2Iew5VFypUvRNK6Ro7ztoGsNpd/hXmyLiBl75TY1QywrNkuW
 spx6tCfZNfVr7vi8V3l8D3X/hq5iYslHdmVFiskLuJHDezhf12pJdv3ZBXVQO9tPlOubQY9eqFM
 DDKBBDECMkuxX0hQ==
X-Received: by 2002:a17:906:b356:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c566e6080a0mr148309266b.44.1797415857973; Wed, 16 Dec 2026
 02:10:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
 <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
 <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
 <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
In-Reply-To: <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 14:10:50 +0400
X-Gm-Features: Aa3M54qclheJgG9-Dt0P2ba8sukzopI1T1zaAk5cg5dlAI551v4EgmkAZ-PWf0M
Message-ID: <CAKTNdwGOCTWej3BOZ_Qgi+L3xWwdfRaY5QmxcfZm2NX0nN0tAA@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 1:18=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips=
.com> wrote:
>
> On 12/16/2026 4:55 PM, Chaoyi Chen wrote:
> > On 12/16/2026 4:41 PM, Alexey Charkov wrote:
> >> On Wed, Dec 16, 2026 at 12:32=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock=
-chips.com> wrote:
> >>>
> >>> Hi Alexey,
> >>>
> >>> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
> >>>> Hi Chaoyi,
> >>>>
> >>>> On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.c=
om> wrote:
> >>>>>
> >>>>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>>>>
> >>>>> HDMI and DP generally require an accurate pixel clock, otherwise it
> >>>>> may cause display glitches.
> >>>>>
> >>>>> Let's check it in vop2_crtc_atomic_check().
> >>>>>
> >>>>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>>>> ---
> >>>>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++=
++++++++++++
> >>>>>  1 file changed, 29 insertions(+)
> >>>>>
> >>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers=
/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> index 76d151b8bc52..16c0e4ae24d1 100644
> >>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(stru=
ct vop2_video_port *vp,
> >>>>>         return 0;
> >>>>>  }
> >>>>>
> >>>>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> >>>>> +                                       struct drm_crtc *crtc,
> >>>>> +                                       struct drm_atomic_commit *s=
tate,
> >>>>> +                                       struct drm_crtc_state *crtc=
_state)
> >>>>> +{
> >>>>> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_st=
ate(crtc_state);
> >>>>> +       unsigned long request_rate, round_rate;
> >>>>> +
> >>>>> +       if (crtc_state->active &&
> >>>>> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> >>>>> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA |=
|
> >>>>> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_Display=
Port)) {
> >>>>> +               request_rate =3D crtc_state->mode.clock;
> >>>>> +               round_rate =3D clk_round_rate(vp->dclk, request_rat=
e * 1000) / 1000;
> >>>>> +               if (round_rate !=3D request_rate) {
> >>>>
> >>>> This looks overly strict. I'm pretty sure the VESA spec allows for a
> >>>> ~0.5% tolerance around the requested rate, so this check will fail o=
n
> >>>> perfectly workable pixel clocks for weird display modes (i.e. not 59=
4,
> >>>> not 1188 but some obscure non-round rate - I've run into a lot of
> >>>> those when sampling a dozen of different monitors my colleagues had
> >>>> access to).
> >>>>
> >>>> Should the check be on a range around the requested rate instead? In
> >>>> my testing, up to ~0.2% deviation worked fine, but not necessarily
> >>>> 0.5%. This is important because we only use a table lookup for PLL
> >>>> rates in Linux, lacking the automatic parameter calculation that the
> >>>> vendor kernel and U-Boot use. We cannot realistically anticipate the
> >>>> parameters for every single obscure dclk rate that every display
> >>>> vendor decided to include in their EDID.
> >>>>
> >>>
> >>> Yes, the current implementation is still quite rough. The main reason
> >>> I did this is that the HDMI PLL can basically generate any frequencie=
s
> >>> we want . I will relax the requirements in the next version.
> >>
> >> HDMI yes, but DP less so, as it relies on a system PLL for its dclk
> >> sourcing. Furthermore, our current defaults leave the dclk parents at
> >> a shared system PLL rather than a dedicated fractional PLL, which
> >> further complicates things for DP. In my local Flipper tree I'm
> >> reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
> >> for some months in our testing, so I'll probably send patches for that
> >> after the merge window (though I can't vouch for other SoCs).
> >>
> >
> > What patch are you referring to? Do you mean adding some special
> > frequency points to the PLL table?

Reparenting dclk onto VPLL, allowing dclk to set parent rate, and
adding extra PLL table entries for the display modes I ran into which
were not handled by the existing table.

> >> For HDMI I would expect that this check always passes anyway - doesn't=
 it?
> >>
> >
> > Basically yes. More generally, it depends on whether the parent clock c=
an be
> > assigned to the HDMI PLL.
> >
>
> And no.. If pixel clock > 600MHz=EF=BC=8Cthe HDMI PLL will be used by FRL=
,
> so in that case we have to use the CRU like VPLL.

Right, I almost forgot. Although in my experience FRL has been very
forgiving of display clocks: for a while my monitor was running at
"160Hz" over HDMI from RK3576, while in fact the pixel clock provided
only 129Hz. Same monitor over DP refused to display anything back
then.

Best regards,
Alexey
