Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1091606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kVtJAm+6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C1BC10E2EC;
	Wed,  2 Dec 2026 03:33:23 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FB4910E2EC
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 03:33:17 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6baa6f27904so13837785a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796182395; x=1796787195;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
 b=kVtJAm+6qyb3JXJFXQhlM/zxCJMy6IqHL5zPvJcxIAnFeFvHX83d5bc27o2UTMrXu1
 ulVpDNaGuUSKnPOXIQoTaLk8Cutk6mJle/GfNNd6PWM5gQyC2sl2vMeOSlJvTHQO2kXB
 B67s9/crTLJK52ZzikqQUxWvjWfIBDX8h33mw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796182395; x=1796787195;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
 b=VU77TzlMKpSHMv+eX1N7ueWPaxXJszZld3NcP4nk3I1Hi3ib4invmip72TPd1ozIQ/
 HSxFQYC/iFgBHn7i+VDpHseT3H9wMhCP3gcY40C255T9B30YahX+R0FFzhxS1R9iasjJ
 T//Gn2faGs03/qh7piU/Rn0gBGanhmqYslkig3WduKyuelAPQjDhS3q1nL1bSw2rJ2k3
 zdL3Q2OFLX4o7OMecEtYFBdDZ4ssKZ0zSEbIadoy93j9F5zywpWQxcxsKT1ZQnu9d7Ej
 Vn9lZIQy97E9lqIo5WMhbEsx3Z5NOqI116ds2CFP1iHzErFF27uNtzcgPh+2aB7x+XSU
 y/LQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEOH0LllUSjroyqhqwi3kVctopmcdAAXk0TRav1C/FxcSIJwgmvnrshPvNevliwxtKKFMeRr09uXwM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9bDcJoiHinP9Olg+awLCnQewIurf5Yu8mi6D+zWwRknWX+W+Hu
 wsfb0rCWQJlDxMHhfB99f3g+CBZrqE5uIIqfm54cSJqKn1TbA/D26bstHRs0IN0M7Dew15NLEag
 HcV9d5zT7
X-Gm-Gg: AZFdTZdZB/nkJ4gc8mqF3G+2YJefhiheet+2hO7laV/sGRB8vQWHzvOqSSdjTNsBfSC
 Fk9D8GnFYIvp1E0TPiIFbK9vLeBkPZIeyQi/f8NsATdUHsF2ywD5oEWwaHMgFdUlN43naSJQrvc
 KjwvbQJioWVLLmCrFNLVFjA02GRctDjpVK36YvB6v5M1Ck9BTabsgCsl9cMqfDAfTEE8jyr71s0
 FjNVAr2ad9Czwx15u+PlJc0TthVegs0Is4jUgEO9b8q/r00f5PQ61AAZ8dPLovBgGgxIyAVDsbm
 YMMMRFNq+VmxNjs0TOuWoem/hV0dOS7ehc7u2kaDDLSBZi5wUB5Zi/p+0+dcllK4nNcSbc4kYLo
 qlNKfEdhoivATRCuNhfmt36rf10hj7XWr5TsuUFrvFujQbXwmQBWHBT9lsC3dEyoGOlvrJpWGAS
 H4ndD6ylxYUS+miI7Hj49VRise3S5t7Uqpvdl3Xry69GqHvBQg7ZMqQ5FtW6eh7GSF7VVwecGlL
 62R6ZDfS7f3CHrcb2eLcFE3iAIhghjics1v8dB5Znz35kKCs+1KXA0sGQVNk8JeJ4c4a9yQuL3C
 sMgrA7IuPFZdRJP3kYH3/WmNqX9Nb1iQpZo3q4VONmU7hKaX4HQ5vJspyY/EoAFsbhj5
X-Received: by 2002:a05:6402:2484:b0:6b7:221c:beb with SMTP id
 4fb4d7f45d1cf-6ba37ac6648mr29542842a12.0.1796182395327; 
 Tue, 01 Dec 2026 19:33:15 -0800 (PST)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com.
 [209.85.221.52]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c51fd431524sm321150366b.32.2026.12.01.19.33.13
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 19:33:14 -0800 (PST)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so7255599f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGzIleoXTPf24pVAutb5HeuLIxHf1PbxQommf6cFg7tNp89R5Zwdqbg03U9/tVZPMl+kOzHmEJp174=@lists.freedesktop.org
X-Received: by 2002:a05:6000:258a:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4aba53215femr77461037f8f.0.1796182392117; Tue, 01 Dec 2026
 19:33:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-visionox-rm69299-enable-v2-0-d4aca6d50b05@ixit.cz>
 <20261126-visionox-rm69299-enable-v2-1-d4aca6d50b05@ixit.cz>
In-Reply-To: <20261126-visionox-rm69299-enable-v2-1-d4aca6d50b05@ixit.cz>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:33:00 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UPCEp5ZredhChXckoCbopbpLFgD3kRAvfm1RdOzWqp-A@mail.gmail.com>
X-Gm-Features: Aa3M54rY8MjsYVc1pfMApwfBa3dTL1XmdAJO64geOmF_RGJsGU68F3WZ0tRhzDs
Message-ID: <CAD=FV=UPCEp5ZredhChXckoCbopbpLFgD3kRAvfm1RdOzWqp-A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/panel: visionox-rm69299: Move off/sleep DSI
 commands to disable()
To: david@ixit.cz
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Nov 26, 2026 at 11:57=E2=80=AFAM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:
>
> From: Guido G=C3=BCnther <agx@sigxcpu.org>
>
> With prepare_prev_first set, DRM calls visionox_rm69299_unprepare()
> after the display controller timing engine has been stopped and before
> the DSI host bridge post_disable() resets the video engine. Sending the
> display-off and enter-sleep DCS commands from unprepare() therefore
> causes DSI timeouts on every screen blank/unblank on the SHIFT6mq:
>
> dmesg:
>   msm_dsi ae94000.dsi: [drm:dsi_cmds2buf_tx] *ERROR* wait for video done =
timed out
>   dsi_cmds2buf_tx: cmd dma tx failed, type=3D0x5, data0=3D0x28, len=3D4, =
ret=3D-110
>   panel-visionox-rm69299 ae94000.dsi.0: sending DCS SET_DISPLAY_OFF faile=
d: -110
>
> Move the display-off and enter-sleep DCS commands into a new disable()
> callback so they execute while the DSI link is still active, while
> keeping the power-on and initialization commands in prepare() where the
> link is in LP11 before video starts.
>
> Fixes: 4a92ef0c57df ("drm/panel: visionox-rm69299: Make use of prepare_pr=
ev_first")
> Signed-off-by: Guido G=C3=BCnther <agx@sigxcpu.org>
> [David: keep power-on and init commands in prepare() per v1 review]
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/gpu/drm/panel/panel-visionox-rm69299.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/panel/panel-visionox-rm69299.c b/drivers/gpu=
/drm/panel/panel-visionox-rm69299.c
> index 4309e04c35c4b..bca1004656e45 100644
> --- a/drivers/gpu/drm/panel/panel-visionox-rm69299.c
> +++ b/drivers/gpu/drm/panel/panel-visionox-rm69299.c
> @@ -184,30 +184,37 @@ static int visionox_rm69299_power_on(struct visiono=
x_rm69299 *ctx)
>  static int visionox_rm69299_power_off(struct visionox_rm69299 *ctx)
>  {
>         gpiod_set_value(ctx->reset_gpio, 0);
>
>         return regulator_bulk_disable(ARRAY_SIZE(visionox_rm69299_supplie=
s),
>                                       ctx->supplies);
>  }
>
> -static int visionox_rm69299_unprepare(struct drm_panel *panel)
> +static int visionox_rm69299_disable(struct drm_panel *panel)
>  {
>         struct visionox_rm69299 *ctx =3D panel_to_ctx(panel);
>         struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
>
>         ctx->dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
>
>         mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
>
>         /* 120ms delay required here as per DCS spec */
>         mipi_dsi_msleep(&dsi_ctx, 120);
>
>         mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
>
> +       return dsi_ctx.accum_err;

The above should be `return 0;`. The old code didn't consider it a
fatal error if mipi_dsi_dcs_set_display_off_multi() and
mipi_dsi_dcs_enter_sleep_mode_multi() failed. You shouldn't either.
The best you can do is continue on and try to power off.
