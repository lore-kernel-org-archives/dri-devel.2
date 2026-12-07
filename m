Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A91F606A337
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 02:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UIfrMZJB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9540810E4BB;
	Mon,  7 Dec 2026 02:12:18 +0000 (UTC)
Received: from mail-m1035.netease.com (mail-m1035.netease.com [154.81.10.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98A8310E4BB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 02:12:11 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 6feb7f837;
 Mon, 7 Dec 2026 10:12:08 +0800 (GMT+08:00)
Message-ID: <a37e8663-da4f-46f3-83d7-7845bb13a9ec@rock-chips.com>
Date: Mon, 7 Dec 2026 10:12:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
To: thesnowfield@sakurapi.org
Cc: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Damon Ding <damon.ding@rock-chips.com>,
 Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa24e45d1af03a7kunma7f0b4e9428a97
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBkdVh1OSkweSh5PTB1OT1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=UIfrMZJBsWMBJKDccZ8sWHKFaCZXY+VtCtnM1CfSLHpgTJ9m4aZ5zsQBfiqLEQbUHZMjRZJP4Y3r8ar0fanm1c2bN23P1Qbsx1OP0xQUggyrguRNHN0fdISYXd5RVyQCPcCAyK+axTVObEgqK37ipRbgHQUVrZtF3RYywXcjpSU=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=6kN/a1fUzx5ickFNbffRuNQ/SehkU+ZzTjJPEl+2LJc=;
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

On 12/6/2026 7:17 PM, Chiyuki Akatsuki via B4 Relay wrote:
> From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
> 
> Add VOP support for the Rockchip RK3308 SoC:
> - Internal RGB LCDC output interface.
> - WIN0 (primary, with scaling) and WIN1 (cursor) planes.
> - Max output resolution of 1280x800.

Why? I think the maximum resolution should be 1920x1080.

> 
> Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
> ---
>  drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> index 72301e0a3..ebafdae4d 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> @@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop = {
>  	.max_output = { 1280, 1280 },
>  };
>  
> +static const struct vop_output rk3308_output = {
> +	.rgb_en = VOP_REG(PX30_DSP_CTRL0, 0x1, 0),
> +	.rgb_dclk_pol = VOP_REG(PX30_DSP_CTRL0, 0x1, 1),
> +	.rgb_pin_pol = VOP_REG(PX30_DSP_CTRL0, 0x7, 2),
> +};
> +
> +static const struct vop_common rk3308_common = {
> +	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
> +	.cfg_done = VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1, 0),
> +	.dsp_blank = VOP_REG(PX30_DSP_CTRL2, 0x1, 14),
> +	.dither_down_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 8),
> +	.dither_down_sel = VOP_REG(PX30_DSP_CTRL2, 0x1, 7),
> +	.dither_down_mode = VOP_REG(PX30_DSP_CTRL2, 0x1, 6),
> +	.dither_up = VOP_REG(PX30_DSP_CTRL2, 0x1, 2),
> +	.dsp_lut_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 5),
> +	.gate_en = VOP_REG(PX30_SYS_CTRL2, 0x1, 0),
> +	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
> +};
> +
> +static const struct vop_win_data rk3308_vop_win_data[] = {
> +	{ .base = 0x00, .phy = &px30_win0_data,
> +	  .type = DRM_PLANE_TYPE_PRIMARY },
> +	{ .base = 0x00, .phy = &px30_win1_data,
> +	  .type = DRM_PLANE_TYPE_CURSOR },
> +};
> +
> +static const struct vop_data rk3308_vop = {
> +	.version = VOP_VERSION(2, 7),
> +	.feature = VOP_FEATURE_INTERNAL_RGB,
> +	.intr = &px30_intr,
> +	.common = &rk3308_common,
> +	.modeset = &px30_modeset,
> +	.output = &rk3308_output,
> +	.win = rk3308_vop_win_data,
> +	.win_size = ARRAY_SIZE(rk3308_vop_win_data),
> +	.max_output = { 1280, 800 },
> +};
> +
>  static const struct vop_common rv1126_common = {
>  	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
>  	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
> @@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_match[] = {
>  	  .data = &rk3188_vop },
>  	{ .compatible = "rockchip,rk3288-vop",
>  	  .data = &rk3288_vop },
> +	{ .compatible = "rockchip,rk3308-vop",
> +	  .data = &rk3308_vop },
>  	{ .compatible = "rockchip,rk3368-vop",
>  	  .data = &rk3368_vop },
>  	{ .compatible = "rockchip,rk3366-vop",
> 

-- 
Best, 
Chaoyi

