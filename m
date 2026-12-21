Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1418606A684
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fDtAfuEL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B7CF10E060;
	Mon, 21 Dec 2026 06:36:46 +0000 (UTC)
Received: from mail-m1602365329.xmail.ntesmail.com
 (mail-m1602365329.xmail.ntesmail.com [160.236.53.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59D1010E060
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:36:39 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 71a58db6c;
 Mon, 21 Dec 2026 14:36:35 +0800 (GMT+08:00)
Message-ID: <76fdce25-391c-4ea0-9de3-39a1198bcdc3@rock-chips.com>
Date: Mon, 21 Dec 2026 14:36:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
 <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
 <WY2Ag41-T0yqBpDmyUmJhw@sntech.de>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <WY2Ag41-T0yqBpDmyUmJhw@sntech.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29750f51c03a7kunme812bd243fe838
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTEtMVh9KTR4eQkpLSRkeH1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=fDtAfuELOJW4QKZl1nRjO7rli2ICfHZiHb+lHhzn6+RIXGmp32Ls0TI4xLlASbQqaSqq2cDGTsuRvQ5OlXdhJD+b0kyqvSGHwYTBUaYeveOd8PK+8dRm8YeqnAzCHo+Nuq3oFiXrKsxZHLuKIb7LCqjyrpHEo901mepT3g0YIBY=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=GTo/7Liaca2dPmPb/oCQQETRKrP7322CVODpi3aRsHQ=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/2026 8:21 PM, Heiko Stübner wrote:
> Am Sonntag, 20. Dezember 2026, 08:58:08 Mitteleuropäische Normalzeit schrieb Chaoyi Chen:
>> Hi Alexey,
>>
>> On 12/20/2026 12:44 PM, Alexey Charkov wrote:
>>> Hi Chaoyi,
>>>
>>> On Sat, Dec 19, 2026 at 11:34 AM Chaoyi Chen <kernel@airkyi.com> wrote:
>>>>
>>>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>>
>>>> HDMI and DP generally require an accurate pixel clock, otherwise it
>>>> may cause display glitches.
>>>>
>>>> Let's check it in vop2_crtc_atomic_check().
>>>>
>>>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>> ---
>>>> Changes in v2:
>>>> - Relax the frequency tolerance to 0.5%(Alexey).
>>>> - Try to get real frequency of dclk(sashiko).
>>>> - Use drm_dbg() instead of drm_warn()(sashiko).
>>>> ---
>>>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 ++++++++++++++++++++++++++++
>>>>  1 file changed, 59 insertions(+)
>>>>
>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>> index c7e68981707d..75389b190af5 100644
>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>> @@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
>>>>         return 0;
>>>>  }
>>>>
>>>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
>>>> +                                      struct drm_crtc *crtc,
>>>> +                                      struct drm_atomic_commit *state,
>>>> +                                      struct drm_crtc_state *crtc_state)
>>>> +{
>>>> +       struct vop2 *vop2 = vp->vop2;
>>>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>>>> +       struct drm_encoder *encoder;
>>>> +       long request_rate = 0, round_rate;
>>>> +
>>>> +       if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc_state))
>>>> +               return 0;
>>>> +
>>>> +       if (vcstate->output_type != DRM_MODE_CONNECTOR_HDMIA &&
>>>> +           vcstate->output_type != DRM_MODE_CONNECTOR_DisplayPort)
>>>> +               return 0;
>>>
>>> Does the same logic apply to eDP, too, especially given that it can
>>> drive a regular DP connector via an onboard adapter, as I believe some
>>> Cherry carrier board does?
>>>
>>
>> Yes, that could be the case. @Damon may know more details.
> 
> yep, eDP can drive a _real_ DP display [0] just fine (I even get nice 4K).
> And with Damon's running hotplug series, this works really nice plugging
> in different monitors.
> 
> See rk3588-tiger-displayport-carrier.dts [1] .
> 

Thanks for sharing this information. I just asked Damon, and he told me
that even if the eDP clock has a relatively large deviation, the only 
consequence may be a frame rate mismatch. 

Therefore, I prefer to leave this as is.

> 
> Heiko
> 
> 
> [0] HDMI to DP adapters use the DP+ mode, where the DP controller sort of
> embeddeds hdmi signals where a simple passive adapter can just adjust the
> voltages. So the eDP just cannot do this DP+ .
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/arm64/boot/dts/rockchip/rk3588-tiger-displayport-carrier.dts

-- 
Best, 
Chaoyi
