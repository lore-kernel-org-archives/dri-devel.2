Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB29E606A336
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 07:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=T7tICZhs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E95210E139;
	Sun, 20 Dec 2026 07:58:21 +0000 (UTC)
Received: from mail-m60129.netease.com (mail-m60129.netease.com
 [210.79.60.129])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 898C110E139
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 07:58:14 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 718f9a55a;
 Sun, 20 Dec 2026 15:58:11 +0800 (GMT+08:00)
Message-ID: <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
Date: Sun, 20 Dec 2026 15:58:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
 <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa292754e1b03a7kunm4c35cdd82f0576
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBlNVkpKQ00aSxkdGhlLT1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=T7tICZhsEd6fFZJ5iI4XPlvbBaW9T5oLawgC41SrQkXnw+DBt4MX7XdNFYsWQZH0y+P4hJH0iI7lgpqH5kizERZg+PEQjAR919Bw079+23FcXouk3BkSYnV5eiZoEjfAUkkCXy11N9hfe0YaKIEMTnP9QkVwC9MnEwXbUueARxs=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=+Umkt+daQDdy97sLHDu+pquXuRSQqG+0Fs4BcEG/3ro=;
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 12/20/2026 12:44 PM, Alexey Charkov wrote:
> Hi Chaoyi,
> 
> On Sat, Dec 19, 2026 at 11:34 AM Chaoyi Chen <kernel@airkyi.com> wrote:
>>
>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>
>> HDMI and DP generally require an accurate pixel clock, otherwise it
>> may cause display glitches.
>>
>> Let's check it in vop2_crtc_atomic_check().
>>
>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>> ---
>> Changes in v2:
>> - Relax the frequency tolerance to 0.5%(Alexey).
>> - Try to get real frequency of dclk(sashiko).
>> - Use drm_dbg() instead of drm_warn()(sashiko).
>> ---
>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 ++++++++++++++++++++++++++++
>>  1 file changed, 59 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> index c7e68981707d..75389b190af5 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> @@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
>>         return 0;
>>  }
>>
>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
>> +                                      struct drm_crtc *crtc,
>> +                                      struct drm_atomic_commit *state,
>> +                                      struct drm_crtc_state *crtc_state)
>> +{
>> +       struct vop2 *vop2 = vp->vop2;
>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>> +       struct drm_encoder *encoder;
>> +       long request_rate = 0, round_rate;
>> +
>> +       if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc_state))
>> +               return 0;
>> +
>> +       if (vcstate->output_type != DRM_MODE_CONNECTOR_HDMIA &&
>> +           vcstate->output_type != DRM_MODE_CONNECTOR_DisplayPort)
>> +               return 0;
> 
> Does the same logic apply to eDP, too, especially given that it can
> drive a regular DP connector via an onboard adapter, as I believe some
> Cherry carrier board does?
>

Yes, that could be the case. @Damon may know more details.

>> +       /*
>> +        * When the HDMI PLL is available, we assumed that any frequencies can be obtained.
>> +        * Otherwise, use the system CRU and check if the frequency is available.
>> +        */
>> +       if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {
> 
> Can we also check the link type, so that the logic doesn't break once
> FRL is introduced, which uses the PHY PLL for the link clock instead
> of the pixel clock?
> 

I've considered this problem. Maybe we could add some logic in
vop2_hdmi_phy_get_parent(). But this may involve some details,
so I think it would be better to revisit this when we add FRL support.

>> +               struct clk *pll_hdmiphy;
>> +
>> +               pll_hdmiphy = vop2_hdmi_phy_get_parent(vop2, crtc, state, crtc_state);
>> +               if (pll_hdmiphy)
>> +                       return 0;
>> +       }
>> +
>> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
>> +               struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
>> +
>> +               request_rate = vop2->ops->get_dclk_rate(vp, rkencoder->crtc_endpoint_id,
>> +                                                       crtc_state);
>> +       }
>> +
>> +       if (crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_DBLCLK)
>> +               request_rate *= 2;
>> +
>> +       if (!request_rate)
>> +               return -EINVAL;
>> +
>> +       round_rate = clk_round_rate(vp->dclk, request_rate);
>> +       if (round_rate < 0)
>> +               return -EINVAL;
>> +       if (abs(round_rate - request_rate) > request_rate / 200) {
> 
> Can this truncating division misfire for any non-round rates? It's
> perhaps unlikely, but swapping the expression around to make the 200 a
> multiplier instead of a divisor might be good regardless, given that
> this only runs on AArch64 and thus won't overflow the long type.
> 

It makes sense. Multiplier is also faster than divisor.

-- 
Best, 
Chaoyi
