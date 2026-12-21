Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A0D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=kWfNwLn6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5891110E280;
	Mon, 21 Dec 2026 11:11:16 +0000 (UTC)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com
 [209.85.218.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC0EC10E280
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:11:09 +0000 (UTC)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c598d65ffddso335433766b.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851468; cv=none;
 d=google.com; s=arc-20260327;
 b=W5Ihg6jAJ8sY3MgjDn5y4G470w/kVglLuK5/Hg4dEFrqmDFIyPRNjsW2h9jGNb2p78
 GIPX1BEIniN4FEFI6s6nQSeTNWElTn+YVq+ggsWljiq3GoOLVOXDUeoK2f3WYGtNU/O2
 w8660fcXTlhNCfw5ghCCOyxcN04W4Rad4khNpDDFvrCr7KdfRG0WSrBJ4UtpPbTdRAzX
 DPVPniyQ/a4NUgY669DqB6rzB2sQoHzD/psH6gqZ3lkTUxjqKzMaGOBQf55J2pyAn0wh
 R2RN1IDzsZeOnCXmLS7CT9WkDs35HGG5sCY9z8XrqwckbpxfE6VqMkzZBkcD+NA8A2Ad
 C7Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
 fh=wTogE7gE1XriUMWhTx5H5+PD9Plm9k7uWqjPz4S7DO4=;
 b=PJ4tuT2tSqvsNi0clyXMaOOSJLYlh2lR5v01X4lrNYVfVViIvwHrZDRaQuyyRaMOa5
 K98/8lmDi1PH4pRMTM8XhqWkYr8vc5NlaCs4v7etmiKtQ+ncUcnk/H5dHjzkff4yTe7b
 NaWbv5kh1BfFRT8y2ltE8n01Hsf2p7eCio+WY4bFxooyjf234GElyOeAHbXS//wsHg/y
 0Y9eNTkMFfXsmCLEMDj3q04MJgrl4FFFeHXb0HAr8TnKtkdTNHhgRB0JkNjn4wHhMebs
 IzDfpIwIoRz2DL+680HCF6pYmS/K115TH1y6cLkM83jD5oG3OO8XHEPr6CTU5pVQUvpF
 hMig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797851468; x=1798456268; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
 b=kWfNwLn6DrCQTe18ZGRgpXwM+SkfvD29x7/VKvJyg7T+IiNSYQNPFzw+vyw83LdAJ/
 PlAOrNYaEbANVjwqG6byte+D+4dSTeJxVbFBTS1WKYT7Vm6d6762o1qgGquuDfiQiYMk
 iUC/lmfdj0i008hxVdFxb7txza6I2QGVA25dkuvg5IMIPICpnUKVMxyIYdH2HAQuohbk
 zRLHqW+alVZhq9TLtNPV/hAIm4umZo9orSWzhk13uuUmHS4ILb9Ref03BekdFvb2b3Sz
 pd3vMBVrjPxFagteeD5PNArSg2fz8vBuaEOxaFPzYFV6n0XSvJiZM6QhUFXchAnJoT6e
 CGMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797851468; x=1798456268;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
 b=GESG6OnHo55QiZ4IVz7ZqTV2wUX7FveQuUNnys9H4EbXnf08WSJxcLiAqdhYBKsmQt
 Cr7NXy3A8a0XZClr4E4Japyz1jaX/GvXyStGFSh3yL85s+GSe4Yh1Z0ApgA2gMlVAcPU
 cEeRBzriC+4mAtS9TfHS6eKo+rjsAYTqUBdhoEmdP2LVxHH8QDPGw0Amh/0k2wTCUyO3
 GfJJyUBq5nyfohUG2PsD1uxw3risucgBUXZ4lgHO4Sb002MmVrmOuxK5YjhT1Y4LeMzk
 iOn556PGUn1TLQClb1ylI3TIdtPZyTszuXa90VXeI7xCf7QPkUOcoT5whF9eFwIbCTXb
 oNVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFCF+jAoQIZ+RJu+hxMz9dxv/BtPRoE7gKzDvktnLvnx2eI6yJ/9A/sVKCifWmuNJd45RYZOdLYhKc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCIqeYMtJH82NlXPAmX7ztIf9DJ9UkdjoKZMPcjP7Zx7M101av
 g4On5kpogh2e18ZoZABbuiUq9N1g1vR1wjfjpWJgvNTos7TZMekxJ+C4tNjVo4S1F+zc3CY582Z
 8JpeADQujYSOzVBMSUdrC/0YeCowr44J2LvXCrV7ovQ==
X-Gm-Gg: AZFdTZfPC6LB7wz0gSmEBJqmk3E5uQurgLTwo3JASbG+osHG6QRuQjAU98VGr3199GK
 kxESx1Q1JMg5H0Vp8Tr82XPBi/gVqpC65qz22Orm4OMkwGGc6ZW+5rHxHqk35JufHQYFlwZO+0I
 WEk8CsBk/FCgUmkvU5DaO+dJuT4GtVcGvPQFMll7HNNUeJpVYaiztYjQN3iLMhZWTzctIlpxAdh
 jkOTCgdrZJQETDoG/+y+1Wk5E0BXeJVDxW/n+GhuLqhNCZDN+743Kwdr6BCdW1Zt/0DS5C3riD1
 xQmu4foC+PMGD5CWeMg28UH4HxNgkfhG8ZDL67/Blep2Bd1p6LGAnpMT/h9MNXHkyPCIFKI8lzu
 4pqdPdv8aWUA267enQnUwdlBQjzy+WV47aTY8Sd0x87X9Te/bPmDlZlOKPepNj5KPvzZycwSTBF
 sgFRlwK6QjK/6p
X-Received: by 2002:a17:907:2d23:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c599c684babmr378661266b.11.1797851468133; Mon, 21 Dec 2026
 03:11:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
 <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
 <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
In-Reply-To: <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 15:10:59 +0400
X-Gm-Features: Aa3M54rVfkq2oASlsvVRIL7f7EMjE2kfxU0zVrZTcQ6xO0sEc3AR1A8SA11Z7CY
Message-ID: <CAKTNdwHCM+xQ885XHnayRF1hm=J79migUtbrAb_PEVNFuKncDA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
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

On Sun, Dec 20, 2026 at 11:41=E2=80=AFAM Chaoyi Chen <chaoyi.chen@rock-chip=
s.com> wrote:
>
> Hi Alexy,
>
> On 12/20/2026 12:27 PM, Alexey Charkov wrote:
> > Hi Chaoyi,
> >
> > On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com=
> wrote:
> >>
> >> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>
> >> Add a get_dclk_rate() operation so each VOP2 variant can calculate
> >> its dclk rate separately from setup_intf_mux().
> >>
> >> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >> ---
> >>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
> >>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 +++++++++++++++++++=
+++++----
> >>  2 files changed, 41 insertions(+), 5 deletions(-)
> >>
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gp=
u/drm/rockchip/rockchip_drm_vop2.h
> >> index 1c2d7d97a6c2..a2909896ab28 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> >> @@ -270,6 +270,8 @@ struct vop2_video_port {
> >>   * implement the proper behaviour of different variants.
> >>   */
> >>  struct vop2_ops {
> >> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int=
 ep_id,
> >> +                                      struct drm_crtc_state *crtc_sta=
te);
> >>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, in=
t ep_id, u32 polflags);
> >>         void (*setup_bg_dly)(struct vop2_video_port *vp);
> >>         void (*setup_overlay)(struct vop2_video_port *vp);
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gp=
u/drm/rockchip/rockchip_vop2_reg.c
> >> index c44648e1bc0d..d17bfa54b516 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> >> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned=
 long child_clk, unsigned long max
> >>   * DSI: mipi_pixclk <=3D dclk_out <=3D dclk_core
> >>   */
> >>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, =
int id,
> >> +                                        struct drm_crtc_state *crtc_s=
tate,
> >>                                          int *dclk_core_div, int *dclk=
_out_div,
> >>                                          int *if_pixclk_div, int *if_d=
clk_div)
> >>  {
> >>         struct vop2 *vop2 =3D vp->vop2;
> >> -       struct drm_crtc *crtc =3D &vp->crtc;
> >> -       struct drm_display_mode *adjusted_mode =3D &crtc->state->adjus=
ted_mode;
> >> -       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc->state);
> >> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjust=
ed_mode;
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >>         int output_mode =3D vcstate->output_mode;
> >>         unsigned long v_pixclk =3D adjusted_mode->crtc_clock * 1000LL;=
 /* video timing pixclk */
> >>         unsigned long dclk_core_rate =3D v_pixclk >> 2;
> >> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct =
vop2_video_port *vp, int id, u32
> >>         unsigned long clock;
> >>         u32 die, dip, div, vp_clk_div, val;
> >>
> >> -       clock =3D rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_ou=
t_div,
> >> -                                   &if_pixclk_div, &if_dclk_div);
> >> +       clock =3D rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_co=
re_div,
> >> +                                   &dclk_out_div, &if_pixclk_div, &if=
_dclk_div);
> >>         if (!clock)
> >>                 return 0;
> >>
> >> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vo=
p2_video_port *vp)
> >>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
> >>  }
> >>
> >> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp,=
 int ep_id,
> >> +                                         struct drm_crtc_state *crtc_=
state)
> >> +{
> >> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
> >> +}
> >> +
> >> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp,=
 int ep_id,
> >> +                                         struct drm_crtc_state *crtc_=
state)
> >> +{
> >> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjust=
ed_mode;
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >> +       int dclk_div;
> >> +
> >> +       if (vcstate->output_mode =3D=3D ROCKCHIP_OUT_MODE_YUV420 ||
> >> +           adjusted_mode->crtc_clock > 600000)
> >> +               dclk_div =3D 2;
> >> +       else
> >> +               dclk_div =3D 1;
> >
> > This looks like a behavior change on RK3576 - should it be a separate
> > patch, so that this one can stay as a pure refactor?
> >
>
> Oh really? I just copy these code from rk3576_set_intf_mux(), could you
> please point out where the difference is?

Sorry, my bad, it's purely additive, so no behavior difference in the
existing function. It might be worth reusing the new helper in
rk3576_set_intf_mux though, to ensure that the two identical checks
don't drift apart.

Best regards,
Alexey
