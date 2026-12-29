Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2080D606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EUJqchuJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DD2810E180;
	Tue, 29 Dec 2026 09:28:32 +0000 (UTC)
Received: from mail-m81222.netease.com (mail-m81222.netease.com [47.88.81.222])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE1B410E180
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:28:25 +0000 (UTC)
Received: from [172.16.12.74] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 729957db5;
 Tue, 29 Dec 2026 17:28:21 +0800 (GMT+08:00)
Message-ID: <fc34b142-7e6d-4f7e-ba43-90f444d8aadf@rock-chips.com>
Date: Tue, 29 Dec 2026 17:28:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add
 supplies
To: Alexey Charkov <alchark@flipper.net>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 dri-devel@lists.freedesktop.org
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2c12116f403a8kunm5fd76fef67c2fc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaH0MfVk1JQ09LS01DSk0YHVYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=EUJqchuJ+RDIl6f8E8Qr2NXcUvRok30Q8xGroyUupXKJEbyiBh1Algcec2w1lrwYDNvKcvx5w+HfgfNRnm+z6jZa0tvqX55zaSarcEsyTLk8s3TNvXdHo+ludZTvIXye1fgclYPWGTuwuQNjpWvcJwukgkCNrKOst3Zp2abBAos=;
 c=relaxed/relaxed; s=default; d=rock-chips.com; v=1; 
 bh=1HOhSkplNd8GUmiSVbU73Uw2Op4jg+J/VuBMZXjSQr4=;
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 12/24/2026 9:06 PM, Alexey Charkov wrote:
> The HDMI/eDP TX PHY on RK3588 and RK3576 has two supply domains: a 0.75V
> one feeding its digital and analog parts, and a 1.8V one feeding its
> common and I/O parts. Boards typically power them from switchable PMIC
> regulators, so they can be controlled at runtime.
> 
> Describe both supplies.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>   .../devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml  | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> index 7a307f45cdec..70233e923d1d 100644
> --- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> @@ -46,6 +46,17 @@ properties:
>       minItems: 4
>       maxItems: 7
>   
> +  avdd-0v75-supply:
> +    description:
> +      Supply for the 0.75V digital and analog power pins of the PHY, i.e.
> +      VDD_0V75 and AVDD_0V75 on RK3588, AVDDD0V75 and AVDDC0V75 on RK3576.
> +
> +  vddio-1v8-supply:
> +    description:
> +      Supply for the 1.8V common and I/O power pins of the PHY, i.e.
> +      VDD_CMN_1V8 and VDD_IO_1V8 on RK3588, AVDDCMN1V8 and AVDDIO1V8 on
> +      RK3576.
> +

Could we use avdd-1v8-supply instead? Also please drop the pin name
examples after i.e., as they may vary across schematic implementations.

>     rockchip,grf:
>       $ref: /schemas/types.yaml#/definitions/phandle
>       description: Some PHY related data is accessed through GRF regs.
> @@ -115,6 +126,8 @@ examples:
>                    <&cru SRST_HDPTX0_LANE>, <&cru SRST_HDPTX0_ROPLL>,
>                    <&cru SRST_HDPTX0_LCPLL>;
>           reset-names = "phy", "apb", "init", "cmn", "lane", "ropll", "lcpll";
> +        avdd-0v75-supply = <&avdd_0v75_s0>;
> +        vddio-1v8-supply = <&avcc_1v8_s0>;
>           rockchip,grf = <&hdptxphy_grf>;
>         };
>       };
> 

Best regards,
Damon

