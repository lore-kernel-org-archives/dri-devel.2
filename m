Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47202606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EGuIhTU9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3A3610E169;
	Sun, 20 Dec 2026 12:22:20 +0000 (UTC)
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 439E410E169
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 12:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de; 
 s=gloria202408;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
 bh=M48zzLKSFHcdJZ2qqtqKymEUxgTWeqBmadMBC2bjOz0=; b=EGuIhTU9Ju82BIQjIca8Fe0ZmE
 wd/zS67u0wZFkq5yc0vrnD0bkXPT7sMk9WEDi1EkHoJQk2HZxt4B4nH3rRaYyMgU6KOPB2IwnqpLb
 j3I3OJhkeoHsC3jYnTztXEaNa4fYjhS9rt5NyWPleUZjXXvSs0Sv8mlQabjijBm6pYapgZ0K3KSJm
 VJbkJYohwGvixwjRpLA87rp+qHapvIK3FtrK4xAtKJOip9rzbNaSq1jMr6+pKehGGFyKUmP3gylNc
 QHDiMX01TFRkhQ+gFFuAbWFbS30otlXVdO7Dmd1PXzmZTI2oZNCQ6JI4eyO4yrPmKsI9Ne+rZMvd8
 1c8Sy0cg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
Date: Sun, 20 Dec 2026 13:21:53 +0100
Message-ID: <WY2Ag41-T0yqBpDmyUmJhw@sntech.de>
In-Reply-To: <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
 <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Sonntag, 20. Dezember 2026, 08:58:08 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Chaoyi Chen:
> Hi Alexey,
>=20
> On 12/20/2026 12:44 PM, Alexey Charkov wrote:
> > Hi Chaoyi,
> >=20
> > On Sat, Dec 19, 2026 at 11:34=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com=
> wrote:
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
> >> Changes in v2:
> >> - Relax the frequency tolerance to 0.5%(Alexey).
> >> - Try to get real frequency of dclk(sashiko).
> >> - Use drm_dbg() instead of drm_warn()(sashiko).
> >> ---
> >>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 +++++++++++++++++++=
+++++++++
> >>  1 file changed, 59 insertions(+)
> >>
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gp=
u/drm/rockchip/rockchip_drm_vop2.c
> >> index c7e68981707d..75389b190af5 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> @@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct =
vop2_video_port *vp,
> >>         return 0;
> >>  }
> >>
> >> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> >> +                                      struct drm_crtc *crtc,
> >> +                                      struct drm_atomic_commit *state,
> >> +                                      struct drm_crtc_state *crtc_sta=
te)
> >> +{
> >> +       struct vop2 *vop2 =3D vp->vop2;
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >> +       struct drm_encoder *encoder;
> >> +       long request_rate =3D 0, round_rate;
> >> +
> >> +       if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc=
_state))
> >> +               return 0;
> >> +
> >> +       if (vcstate->output_type !=3D DRM_MODE_CONNECTOR_HDMIA &&
> >> +           vcstate->output_type !=3D DRM_MODE_CONNECTOR_DisplayPort)
> >> +               return 0;
> >=20
> > Does the same logic apply to eDP, too, especially given that it can
> > drive a regular DP connector via an onboard adapter, as I believe some
> > Cherry carrier board does?
> >
>=20
> Yes, that could be the case. @Damon may know more details.

yep, eDP can drive a _real_ DP display [0] just fine (I even get nice 4K).
And with Damon's running hotplug series, this works really nice plugging
in different monitors.

See rk3588-tiger-displayport-carrier.dts [1] .


Heiko


[0] HDMI to DP adapters use the DP+ mode, where the DP controller sort of
embeddeds hdmi signals where a simple passive adapter can just adjust the
voltages. So the eDP just cannot do this DP+ .
[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree=
/arch/arm64/boot/dts/rockchip/rk3588-tiger-displayport-carrier.dts


