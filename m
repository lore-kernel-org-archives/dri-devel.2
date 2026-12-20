Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D691606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 07:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Wa4rnLzO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B70610E0A3;
	Sun, 20 Dec 2026 07:43:57 +0000 (UTC)
Received: from mail-m16023653116.xmail.ntesmail.com
 (mail-m16023653116.xmail.ntesmail.com [160.236.53.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A13C10E0A3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 07:43:51 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 718f7c18c;
 Sun, 20 Dec 2026 15:43:48 +0800 (GMT+08:00)
Message-ID: <cf9c5892-f123-4a40-8331-a1686a7fdb40@rock-chips.com>
Date: Sun, 20 Dec 2026 15:43:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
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
 <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
 <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29268236503a7kunm4d4e969a2edbca
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGk9CVh8fHhoaS0gaQ0sYT1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=Wa4rnLzOwVKRgJSaaBE8+WeifD00SPo3JBYhWo6GIgpLhaoM/aAy84wuKoP0M8D+aSkR9UZCNgz8Km5AspWxvk/Sh5W7JZk1VZIQWehvAHnKa2y6ePDY6+htVY2ON+VQOMRzPauI7JNx2xMP7YhgAtEp5+hYZhBX4GgN1gWSJTw=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=x34Vap0JdfUQLdbXcfgRjdIhEho3/xPinKd9gtMS59s=;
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

On 12/20/2026 12:30 PM, Alexey Charkov wrote:
> Hi Chaoyi,
> 
> On Sat, Dec 19, 2026 at 11:33 AM Chaoyi Chen <kernel@airkyi.com> wrote:
>>
>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>
>> Move the HDMI PHY PLL parent selection out of vop2_crtc_atomic_enable()
>> into a helper for reuse.
>>
>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>> ---
>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 44 ++++++++++++++++++----------
>>  1 file changed, 28 insertions(+), 16 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> index 76d151b8bc52..c7e68981707d 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> @@ -1816,6 +1816,33 @@ static bool vop2_hdmi_phy_pll_usable(struct drm_atomic_commit *state,
>>         return rate && rate <= HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
>>  }
>>
>> +static inline struct clk *vop2_hdmi_phy_get_parent(struct vop2 *vop2,
>> +                                                  struct drm_crtc *crtc,
>> +                                                  struct drm_atomic_commit *state,
>> +                                                  struct drm_crtc_state *crtc_state)
>> +{
>> +       struct clk *pll_hdmiphy = NULL;
>> +       struct drm_encoder *encoder;
>> +
>> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
>> +               struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
>> +
>> +               if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI0)
>> +                       pll_hdmiphy = vop2->pll_hdmiphy0;
>> +               else if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI1)
>> +                       pll_hdmiphy = vop2->pll_hdmiphy1;
>> +               else
>> +                       continue;
> 
> I'm wondering if this clock source is also applicable to eDP?
> 

The current code only works for HDMI, but I think it can be generalized to 
any display interface.

-- 
Best, 
Chaoyi

