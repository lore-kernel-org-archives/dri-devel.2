Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2256606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:34 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B484510FC1E;
	Tue,  8 Dec 2026 15:44:13 +0000 (UTC)
X-Greylist: delayed 1107 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 12:48:59 UTC
Received: from sender6-of-o51.zoho.com (sender6-of-o51.zoho.com
 [165.173.180.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCBF210F33B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:48:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796646829; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=O8242DLIpNdjm7PnzTgK1Z1ut7irveEvN9whY+Q+r9d/8vvgvX5YrqYU92PFetThqFNgTMFOmICLCLQMRWmDulz17TCEJlAJPWcYyf6HXufaGJLX5ZB8Me9qd0m9Tp7kHCl3FVdFpsJCrKaAoRzF/qjVHh5FPVyxYi+9+5qRRRc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796646829;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=uboRmUpXtTUq8z1UzVIFn6/aWYRQIQeNtMOwwKCovU4=; 
 b=HW1o4s1VI5SHogl2z8TmugySk26AVhEZPGvgFrlYkx19MW/y+QG1JMT78q9Y4S/zs0HzlbkOrEMHtZmgHTo+EbdDBisqB2qFGhBtQuLl/zeOu5zPmcEe3QN0AmNsU4gj6WHNdsIdw6fyBH0l1pYmUFprX2h6u72IVnU9gwnszsY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 spf=pass  smtp.mailfrom=thesnowfield@sakurapi.org;
 dmarc=pass header.from=<thesnowfield@sakurapi.org>
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1796646827576133.77591268560423;
 Mon, 7 Dec 2026 04:33:47 -0800 (PST)
Date: Mon, 07 Dec 2026 20:33:47 +0800
From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
To: "Chaoyi Chen" <chaoyi.chen@rock-chips.com>
Cc: "Sandy Huang" <hjc@rock-chips.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Andy Yan" <andyshrk@163.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Damon Ding" <damon.ding@rock-chips.com>,
 "Yuanpai Zhang" <ssp97@sakurapi.org>,
 "dri-devel" <dri-devel@lists.freedesktop.org>,
 "devicetree" <devicetree@vger.kernel.org>,
 "linux-rockchip" <linux-rockchip@lists.infradead.org>,
 "linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>,
 "linux-kernel" <linux-kernel@vger.kernel.org>
Message-ID: <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org>
In-Reply-To: <a37e8663-da4f-46f3-83d7-7845bb13a9ec@rock-chips.com>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
 <a37e8663-da4f-46f3-83d7-7845bb13a9ec@rock-chips.com>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

Thanks for the review.

1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revision 1.1, Aug. 2018),
although other sections of the datasheet/TRM mention 1080p.

Since there seems to be an inconsistency in the documentation,
could you confirm whether the RK3308 VOP hardware actually supports up to 1920x1080?

If 1920x1080 is the actual the limit, I will update to 1920x1080 in v2.

Best regards,
Chiyuki


From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
To: <thesnowfield@sakurapi.org>
Cc: "Sandy Huang"<hjc@rock-chips.com>, "Heiko Stuebner"<heiko@sntech.de>, "Andy Yan"<andyshrk@163.com>, "Rob Herring"<robh@kernel.org>, "Krzysztof Kozlowski"<krzk+dt@kernel.org>, "Conor Dooley"<conor+dt@kernel.org>, "Damon Ding"<damon.ding@rock-chips.com>, "Yuanpai Zhang"<ssp97@sakurapi.org>, <dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>, <linux-rockchip@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Date: Mon, 07 Dec 2026 10:12:05 +0800
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308

 > Hi, 
 >  
 > On 12/6/2026 7:17 PM, Chiyuki Akatsuki via B4 Relay wrote: 
 > > From: Chiyuki Akatsuki <thesnowfield@sakurapi.org> 
 > > 
 > > Add VOP support for the Rockchip RK3308 SoC: 
 > > - Internal RGB LCDC output interface. 
 > > - WIN0 (primary, with scaling) and WIN1 (cursor) planes. 
 > > - Max output resolution of 1280x800. 
 >  
 > Why? I think the maximum resolution should be 1920x1080. 
 >  
 > > 
 > > Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org> 
 > > Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org> 
 > > Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org> 
 > > --- 
 > >  drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++ 
 > >  1 file changed, 40 insertions(+) 
 > > 
 > > diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c 
 > > index 72301e0a3..ebafdae4d 100644 
 > > --- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c 
 > > +++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c 
 > > @@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop = { 
 > >      .max_output = { 1280, 1280 }, 
 > >  }; 
 > > 
 > > +static const struct vop_output rk3308_output = { 
 > > +    .rgb_en = VOP_REG(PX30_DSP_CTRL0, 0x1, 0), 
 > > +    .rgb_dclk_pol = VOP_REG(PX30_DSP_CTRL0, 0x1, 1), 
 > > +    .rgb_pin_pol = VOP_REG(PX30_DSP_CTRL0, 0x7, 2), 
 > > +}; 
 > > + 
 > > +static const struct vop_common rk3308_common = { 
 > > +    .standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1), 
 > > +    .cfg_done = VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1, 0), 
 > > +    .dsp_blank = VOP_REG(PX30_DSP_CTRL2, 0x1, 14), 
 > > +    .dither_down_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 8), 
 > > +    .dither_down_sel = VOP_REG(PX30_DSP_CTRL2, 0x1, 7), 
 > > +    .dither_down_mode = VOP_REG(PX30_DSP_CTRL2, 0x1, 6), 
 > > +    .dither_up = VOP_REG(PX30_DSP_CTRL2, 0x1, 2), 
 > > +    .dsp_lut_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 5), 
 > > +    .gate_en = VOP_REG(PX30_SYS_CTRL2, 0x1, 0), 
 > > +    .out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16), 
 > > +}; 
 > > + 
 > > +static const struct vop_win_data rk3308_vop_win_data[] = { 
 > > +    { .base = 0x00, .phy = &px30_win0_data, 
 > > +      .type = DRM_PLANE_TYPE_PRIMARY }, 
 > > +    { .base = 0x00, .phy = &px30_win1_data, 
 > > +      .type = DRM_PLANE_TYPE_CURSOR }, 
 > > +}; 
 > > + 
 > > +static const struct vop_data rk3308_vop = { 
 > > +    .version = VOP_VERSION(2, 7), 
 > > +    .feature = VOP_FEATURE_INTERNAL_RGB, 
 > > +    .intr = &px30_intr, 
 > > +    .common = &rk3308_common, 
 > > +    .modeset = &px30_modeset, 
 > > +    .output = &rk3308_output, 
 > > +    .win = rk3308_vop_win_data, 
 > > +    .win_size = ARRAY_SIZE(rk3308_vop_win_data), 
 > > +    .max_output = { 1280, 800 }, 
 > > +}; 
 > > + 
 > >  static const struct vop_common rv1126_common = { 
 > >      .standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1), 
 > >      .out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16), 
 > > @@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_match[] = { 
 > >        .data = &rk3188_vop }, 
 > >      { .compatible = "rockchip,rk3288-vop", 
 > >        .data = &rk3288_vop }, 
 > > +    { .compatible = "rockchip,rk3308-vop", 
 > > +      .data = &rk3308_vop }, 
 > >      { .compatible = "rockchip,rk3368-vop", 
 > >        .data = &rk3368_vop }, 
 > >      { .compatible = "rockchip,rk3366-vop", 
 > > 
 >  
 > -- 
 > Best, 
 > Chaoyi 
 >  
 > 


