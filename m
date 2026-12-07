Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22705606A32F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=J42AXLVT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8353410EAF7;
	Mon,  7 Dec 2026 01:36:03 +0000 (UTC)
Received: from mail-m16023653158.xmail.ntesmail.com
 (mail-m16023653158.xmail.ntesmail.com [160.236.53.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4952110EAF7
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:35:57 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 6fe9e9932;
 Mon, 7 Dec 2026 09:35:53 +0800 (GMT+08:00)
Message-ID: <0b0469e5-e47c-4ac5-aa89-4e1fb7639f87@rock-chips.com>
Date: Mon, 7 Dec 2026 09:35:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] drm/rockchip: vop: Use the RK3126 LVDS output bits
 for LVDS
To: matemolnar88@gmail.com
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Albert Esteve <aesteve@redhat.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-3-09543f8e1e9f@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-rk3128-lvds-v1-3-09543f8e1e9f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24e24a16803a7kunm060c6ceb41e6db
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSUtCVkoeS04eS0JLHkhJH1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=J42AXLVTqAREG5f18P+RpjneBVUlsW+oDE8ZX+jGJs7WnG4YspJoDjQe+rNEK45n2UetpuyFUaghiFubNa/IUjy26BcOQUfva57udQXAkEBy8zcdkY8M/NGBBe7VFv7+WXMKdcGhjtKTbesqeeSvZLwKdoiitykZUoSXRqv58mA=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=0XNmbbLFuVCEdyaDXAwK98ij6Y8Rje4xXWS/fWs9nuY=;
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

Hi,

On 12/6/2026 11:08 AM, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> On RK3126/RK3128 the VOP has a separate output enable and dclk polarity
> bit for LVDS in AXI_BUS_CTRL (bits 26 and 27), next to the RGB ones
> (bits 24 and 25). The driver currently drives an LVDS connector through
> the RGB bits, so the LVDS dclk is never inverted.
> 
> The panel then latches data on the wrong clock edge. On a Denver
> TAQ-10162 tablet this shows up as stray dark pixels wherever a channel
> crosses 0x7f/0x80, which looks like banding or a 16-bit picture. Setting
> the LVDS bits, as the vendor U-Boot does (AXI_BUS_CTRL = 0x0c000000),
> gives a clean image.
> 
> Describe the two bits for RK3126 and use them for LVDS outputs when the
> VOP has them. Other VOPs keep using the RGB bits.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop.c | 6 ++++++
>  drivers/gpu/drm/rockchip/rockchip_drm_vop.h | 2 ++
>  drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 2 ++
>  3 files changed, 10 insertions(+)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> index 69e72727d..95dd7eb13 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> @@ -1407,6 +1407,12 @@ static void vop_crtc_atomic_enable(struct drm_crtc *crtc,
>  
>  	switch (s->output_type) {
>  	case DRM_MODE_CONNECTOR_LVDS:
> +		/* RK3126/RK3128 have separate LVDS output enable and dclk polarity bits */

Drop this comment.

> +		if (VOP_HAS_REG(vop, output, lvds_en)) {

The VOP_HAS_REG check is not necessary.

> +			VOP_REG_SET(vop, output, lvds_dclk_pol, 1);
> +			VOP_REG_SET(vop, output, lvds_en, 1);
> +			break;
> +		}
>  		VOP_REG_SET(vop, output, rgb_dclk_pol, 1);
>  		VOP_REG_SET(vop, output, rgb_pin_pol, pin_pol);
>  		VOP_REG_SET(vop, output, rgb_en, 1);
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
> index f04c9731a..4c9172e73 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
> @@ -106,6 +106,8 @@ struct vop_output {
>  	struct vop_reg mipi_en;
>  	struct vop_reg mipi_dual_channel_en;
>  	struct vop_reg rgb_en;
> +	struct vop_reg lvds_en;
> +	struct vop_reg lvds_dclk_pol;
>  };
>  
>  struct vop_common {
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> index 72301e0a3..07f46ecec 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> @@ -233,6 +233,8 @@ static const struct vop_output rk3126_output = {
>  	.hdmi_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 23),
>  	.rgb_en = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 24),
>  	.rgb_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 25),
> +	.lvds_en = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 26),
> +	.lvds_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 27),
>  	.mipi_en = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 28),
>  	.mipi_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 29),
>  };
> 

-- 
Best, 
Chaoyi

