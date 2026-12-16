Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01933606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CFru4WEx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F9A01125FA;
	Wed, 16 Dec 2026 09:18:38 +0000 (UTC)
Received: from mail-m16023653154.xmail.ntesmail.com
 (mail-m16023653154.xmail.ntesmail.com [160.236.53.154])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2C0F1125F1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:18:31 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 71244feef;
 Wed, 16 Dec 2026 17:18:28 +0800 (GMT+08:00)
Message-ID: <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
Date: Wed, 16 Dec 2026 17:18:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: Alexey Charkov <alchark@flipper.net>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
 <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
 <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27e255ee403a7kunmc220c0c5930046
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT04YVklLQ0JNS0sfShhPTVYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=CFru4WExhDitRmnQLhR0PKhVD4GjfCb8DW2T5E4KADnfzbdNXsdcSsARD/KQ7zw5Dpqe4FCxjs4BWGnyqPPFCrJNFc5AWGmsKY1KIRSOlqQPOtHA9HquTK5pLJjarT72Z8coQ/g+l+hUJXnJFDScwHKD9qXZbVUzlPdXFlAh8mY=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=mo8+rNQrvQo/l2qujX97Iv5OIjkp7Cso6EFbsg5jLII=;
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

On 12/16/2026 4:55 PM, Chaoyi Chen wrote:
> On 12/16/2026 4:41 PM, Alexey Charkov wrote:
>> On Wed, Dec 16, 2026 at 12:32 PM Chaoyi Chen <chaoyi.chen@rock-chips.com> wrote:
>>>
>>> Hi Alexey,
>>>
>>> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
>>>> Hi Chaoyi,
>>>>
>>>> On Tue, Dec 15, 2026 at 3:44 PM Chaoyi Chen <kernel@airkyi.com> wrote:
>>>>>
>>>>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>>>
>>>>> HDMI and DP generally require an accurate pixel clock, otherwise it
>>>>> may cause display glitches.
>>>>>
>>>>> Let's check it in vop2_crtc_atomic_check().
>>>>>
>>>>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>>> ---
>>>>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++++++++
>>>>>  1 file changed, 29 insertions(+)
>>>>>
>>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>> index 76d151b8bc52..16c0e4ae24d1 100644
>>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
>>>>>         return 0;
>>>>>  }
>>>>>
>>>>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
>>>>> +                                       struct drm_crtc *crtc,
>>>>> +                                       struct drm_atomic_commit *state,
>>>>> +                                       struct drm_crtc_state *crtc_state)
>>>>> +{
>>>>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>>>>> +       unsigned long request_rate, round_rate;
>>>>> +
>>>>> +       if (crtc_state->active &&
>>>>> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
>>>>> +           (vcstate->output_type == DRM_MODE_CONNECTOR_HDMIA ||
>>>>> +            vcstate->output_type == DRM_MODE_CONNECTOR_DisplayPort)) {
>>>>> +               request_rate = crtc_state->mode.clock;
>>>>> +               round_rate = clk_round_rate(vp->dclk, request_rate * 1000) / 1000;
>>>>> +               if (round_rate != request_rate) {
>>>>
>>>> This looks overly strict. I'm pretty sure the VESA spec allows for a
>>>> ~0.5% tolerance around the requested rate, so this check will fail on
>>>> perfectly workable pixel clocks for weird display modes (i.e. not 594,
>>>> not 1188 but some obscure non-round rate - I've run into a lot of
>>>> those when sampling a dozen of different monitors my colleagues had
>>>> access to).
>>>>
>>>> Should the check be on a range around the requested rate instead? In
>>>> my testing, up to ~0.2% deviation worked fine, but not necessarily
>>>> 0.5%. This is important because we only use a table lookup for PLL
>>>> rates in Linux, lacking the automatic parameter calculation that the
>>>> vendor kernel and U-Boot use. We cannot realistically anticipate the
>>>> parameters for every single obscure dclk rate that every display
>>>> vendor decided to include in their EDID.
>>>>
>>>
>>> Yes, the current implementation is still quite rough. The main reason
>>> I did this is that the HDMI PLL can basically generate any frequencies
>>> we want . I will relax the requirements in the next version.
>>
>> HDMI yes, but DP less so, as it relies on a system PLL for its dclk
>> sourcing. Furthermore, our current defaults leave the dclk parents at
>> a shared system PLL rather than a dedicated fractional PLL, which
>> further complicates things for DP. In my local Flipper tree I'm
>> reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
>> for some months in our testing, so I'll probably send patches for that
>> after the merge window (though I can't vouch for other SoCs).
>>
> 
> What patch are you referring to? Do you mean adding some special
> frequency points to the PLL table?
> 
>> For HDMI I would expect that this check always passes anyway - doesn't it?
>>
> 
> Basically yes. More generally, it depends on whether the parent clock can be
> assigned to the HDMI PLL.
> 

And no.. If pixel clock > 600MHz，the HDMI PLL will be used by FRL,
so in that case we have to use the CRU like VPLL.

-- 
Best, 
Chaoyi

