Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DB5606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyQsTNuA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D811890EA;
	Wed, 23 Dec 2026 18:53:43 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D07C890EA
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:53:37 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so1217662b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:53:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052017; cv=none;
 d=google.com; s=arc-20260327;
 b=C0gBJJy7lWHTVGyj1BGbc0vZMhMC0t7aV7GIxh96NtnsiTElwN7LjXVZNAJNYusMVk
 jkMl75NZIB/QLEz7VWwZRhBR/eIVqO88YnuVIdFWQjdLfk5goDP92IJQ9Jez+YA4d9O4
 Uxjsuj2xSLDgEFOORNFpgrJG5a4rKIa9NZROUqd4OcSK33R2I75zHxuRES2GPWKWAjgR
 vPHeHoZDCRtpwsRJbn5lulUnQlINsZvEt5e6vx/K+NUhxFXh+hEtCnKdaxrxvaTvHi8H
 WMMQ5EP57STMnSITibLox//dVSGL7LQhxPc2WzT3XATf+GXBunhsE3Mo0XE1ZNfhdDVN
 KqWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
 fh=V1k0ENsE5DM+/lphaegI4ICrvA04PVr/QUtPLyBfCns=;
 b=Ek/5FXMOc2uBDNVS01koVgldtE7X8Jq4dDRqFl6X7TC77OZCrPfiTzZv+2Xyj0qMaY
 oVWFb7s3Zy/udwukzIdfiBD9bH2GZcSI6XnrHcQrAqB9yCc0eZUZRpC+DttU6Yxdmq1Z
 3HDm0v3x+KKMVKj/mEf87mc0z9S0PgqiCMQQRuv0ffstdHIjP/zEataj0Sxdv1nU5m7D
 Efx/YP0skOVZKQ8GiPwhPGe7TEkNiokt1wqARWzLWuCn/cfXjkD4FWTkxhcqCtyimaol
 MwOQ5zKNn3LnMG215P+Y9CJW7Y0Mt4bXXFuRoPZa3qHBQk+EDrVWCPsQWC6rcaMKYClP
 gjbw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798052017; x=1798656817; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
 b=jyQsTNuA8pBz9qzSxWlSy1VT9683xCFwCkE6ZzWf8redflmY8N8fwacCDf1JOoXeK2
 UDIr7T2ftstNFFHOAYtW4IOkxn1PU1wLLiyTM0hgjZp+vazGy410sMshLfwYUmXbpbqq
 25M88Zmev8Wf8xdKxBX0PvIozG+mB/76A6KAmIjj6IR/1+B3MOlCKJ01ufCFrSrixt3k
 aG9T3uHIeBROE5du1Yoc16IpGOLB4yVb24gjSmFQwI25WGqKwwEdWW7Z2UsyQeLTvZdi
 /V5TBXGHOCpgaISSy6QESsQRoWl1sm3anaLbAJhdOfJyIDBrdLjhqVsHHtTCfthOEdBO
 /s5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798052017; x=1798656817;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
 b=TAUneSVUxoETMqBJg2kiftHDx5DAK4aigY8ANKpBGesv4HCBfJ40UtSCHWuYd86kRF
 6Gv1rRZ7GmdeFbaZJ+bNJE3ighiaWLpjDKk0zVsYBzzJfXRYzW//CHtSq1yYcjo4fuW/
 4UzSCuO6/zKH/D3yx7TbIJdgJa4yEfcNM+bvVrEfWe2zbhD1tPw3SDGxER3PDutVxjVm
 YHagVteDjoGILyzt8bfUrvyDdYj6t75QOh/FpKo+6RiXBWO04ytmgTZRP7VhTzX5zS2D
 qKKZDXSVTfUb8Nitsfuu1S8hCs6rsILNjknkwPMgLkbwY+bmFrCrUTu5cpjRF673iSBe
 GCyw==
X-Forwarded-Encrypted: i=1;
 AL+hErGWPfhMQ4HHcNLeX2Fq4xn5Vl6t/kbGdTvnNcPhreMp2bgk30n9KR78yn3Qs0RIYTP7+8gzd5n/5Lo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH2v+pvgGXMcx2IMXwOzi8UiVvwco1rvHWYi0D6BOwacA5TYUpi
 yZwmohHyYIgQlTWhWnywwzawNskXnXDKVzsmhwWWoQEeJ6d1ObBuQzR2YFMmS/VqzYnjJKf0adE
 WjmdpgrI4O6eFZCsNPOsE3tEpWfA1vKo=
X-Gm-Gg: AZFdTZcYvXBU0AjFTl8CnsciyCUCldKYO2w/cr0jdPdh+nVy/UkMhOz0WBCm1SBekAX
 rMIpGGyxnwhmi4UO5zW8RXDpVg3B4k7iYGv/8MOeMOtrRKZO9RPKvyx7lafgzkbFSWbGvVWGWAW
 uggrlBB3S+RVUmokXUA0xE9LjWR8Ii7LLrm1xC0zM8b7bwWDW06lpuWdBWsZ0ZNeYc7XIrAt33o
 ptzVueGUx+vhENOgKVFHaHdGCnGCIKQlg2Wgolbnanezc6uheb2bGaaBMIFzL+KXJtbv3z4iLsp
 ybpjAe3guBG6/T8YV2caK/iU5vM6wKcnGw+71W6xDXhmtUWkGYxSJ5ojnAcSA4PcNdQX+O/6/Ty
 3MwD6TlSeX710XzJSvujx9DXoRamaqxmcoG/Lv9M9TvxBUdmqAPBwhrD3W5qw7JHoUhx7Wcl5Yg
 6nqpSHP7wF0cnx/0kyxwauBIEsKTxHN+mWoBM8Sr8IuWwsXMPeMwA82uv5/+5IZlrUmJI9GFzvD
 WBVU1/BDzrDvOnvmegaLB8YMnYPMnjfAVIwZQ==
X-Received: by 2002:a05:6a00:288c:b0:8f2:50bc:d284 with SMTP id
 d2e1a72fcca58-8f274dadf44mr5540357b3a.52.1798052016580; Wed, 23 Dec 2026
 10:53:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com>
 <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
In-Reply-To: <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:24 +0100
X-Gm-Features: Aa3M54qT83zu-G6IY9fKqgQoLIfVQu5J2Sy4ZWQExTn0mU55dQ2jjB7Zrv2wQHs
Message-ID: <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the
 bus format to the bridge input
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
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

Hi Nicolas,

On Wed, 23 Dec 2026 at 18:07, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Propagate the output format to the input, so the negotiated format is
> > available no matter what follows the bridge.
>
> Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?

This is error I got without drm_atomic_helper_bridge_propagate_bus_fmt:

[drm:drm_atomic_helper_check_modeset] [CRTC:83:video_port0] needs all
connectors, enable: y, active: y
[drm:drm_atomic_add_affected_connectors] Adding all current connectors
for [CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_affected_planes] Adding all current planes for
[CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_encoder_bridges] Adding all bridges for
[encoder:84:TMDS-84] to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
0000000065d096b1 state 00000000558f815d to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
00000000903ba0d9 state 00000000e0a09c87 to 00000000bb6b4cd1
[drm:drm_atomic_bridge_chain_check] Found bridge chain ending with bus
format 0x1018
[drm:drm_atomic_helper_check_modeset] [ENCODER:84:TMDS-84] check failed
[drm:drm_atomic_check_only] atomic driver check for 00000000bb6b4cd1 failed: -22
[drm:drm_atomic_commit_default_clear] Clearing atomic state 00000000bb6b4cd1
[drm:__drm_atomic_commit_free] Freeing atomic state 00000000bb6b4cd1

Note that the HDMI failure on the H96 has been resolved by fiddling the pinctrl
settings. See [1].

So if you think these patches for dw-hdmi-qp is useless, please don't spend any
time on. I know the drm maintainers are swamped with patches already.

[1] https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > There is no functional
> > change when dw-hdmi-qp is the last bridge, as the glue already uses the
> > output format in that case.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index 9842209288369..eed249aca1e23 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> > +     .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >       .atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> >       .atomic_create_state = drm_atomic_helper_bridge_create_state,
> >
> >
>
>
>
>
