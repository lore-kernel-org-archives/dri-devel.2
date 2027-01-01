Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BA3606A686
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=KE33CZqa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5736310E94B;
	Fri,  1 Jan 2027 01:44:57 +0000 (UTC)
Received: from mail-m16023653133.xmail.ntesmail.com
 (mail-m16023653133.xmail.ntesmail.com [160.236.53.133])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADACC10E94B
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 01:44:50 +0000 (UTC)
Received: from [172.16.12.74] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 72ea74a3d;
 Fri, 1 Jan 2027 09:44:46 +0800 (GMT+08:00)
Message-ID: <0eeb0cb6-4117-4cbd-9ba3-aa3faf7ec709@rock-chips.com>
Date: Fri, 1 Jan 2027 09:44:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v13 00/23] Synopsys DisplayPort Controller improvements
 for Rockchip platforms
To: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Alexey Charkov <alchark@flipper.net>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 kernel@collabora.com, linux-arm-kernel@lists.infradead.org,
 Sashiko <sashiko-bot@kernel.org>, Igor Paunovic <royalnet026@gmail.com>,
 Ricardo Pardini <ricardo@pardini.net>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Yury Smirnov <yurymonzon@gmail.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
Content-Language: en-US
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2ceebbea403a8kunm3129277116bcdb
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTBpDVh1MSh9OS0JJSUlJH1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=KE33CZqa7HFAnfYiEa1/6ZRzq3Ab/4/m8PxvmtbuVtznDcM+jW1+1cy+Xyja8qqdRFFSrMht7dMZTffglBr7zWx2SaR++VSMuKPpe6f7pmyaMOM+ocA7P6Xdp6v2aOUWV4R1vkOlb97KW8n/lhnKk7UCc/g/HB2WyzHN43HDRpo=;
 c=relaxed/relaxed; s=default; d=rock-chips.com; v=1; 
 bh=kZ+Nq7ElgOKlrnbZ1we9QDcgY8Op1KVVDSnjL4a87b0=;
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 12/13/2026 2:25 AM, Sebastian Reichel wrote:
> This patch series updates the Synopsys Designware DisplayPort bridge
> together with the only existing user: The Rockchip RK3576/RK3588:
> 
>   1. Follow-up bridges (PHY, USB-C connector)
>      This is needed to get USB-C DP AltMode working; I've followed
>      the Qualcomm driver as reference
> 
>   2. Runtime PM
>      The initial driver has been upstreamed without RPM; add it to
>      avoid wasting power when nothing is plugged
> 
>   3. Audio
>      The initial driver has been upstreamed without audio support;
>      this adds all missing bits for audio with single stream transport
> 
> There is a soft-dependency on these two USBDP series, which are needed
> to get sensible USB-C DP AltMode on RK3588/RK3576:
> 
>   * https://lore.kernel.org/linux-phy/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/
>     (queued to usb-testing, expected to land in v7.5)
>   * https://lore.kernel.org/linux-phy/20261114-b4-rockchip-usbdp-cleanup-part3-v17-0-1af5f566408e@collabora.com/
> 
> For testing with pre-attached cable this patch is also relevant:
> 
>   * https://lore.kernel.org/all/20260821-drm-connector-oob-hotplug-cache-v1-1-e92e146fdc7b@collabora.com/
> 
> Boards using the DP controller for native DP connectors (or HDMI
> bridges), currently directly link to the connector/hdmi bridge. These
> are not affected by the USBDP changes and should keep working in any
> case. The difference is, that with this series the DRM side is aware of
> the link. I don't have any of those boards, so this code path is
> untested. This becomes relevant for boards having on-board DP2HDMI
> chips and exposing an HDMI connector as the port will be properly
> named "card<number>-HDMI-A-<number>" when properly described.
> 
> I added a dedicated bridge callback for out-of-band hotplug events,
> which is separate from the hotplug_notify. I have a feeling, that
> there might be a better solution, but haven't found it. Please comment.
> 
> Heiko and Igor also reported some problems with VOP ACLK on 4K output.
> I think fixing that independent and out of scope; the series is already
> quite big.
> 
> 

I tested this series on my RK3576 IOTEST board using its full-size DP
connector. 1080p display output, HPD and basic SPDIF audio playback
work.

This board intentionally modifies the DP lane mux and polarity to test
both features, so the additional patch [0] is required. Relevant DTS
configuration:

&spdif_tx3 {
     status = "okay";
};

dp_sound: dp-sound {
     compatible = "simple-audio-card";
     simple-audio-card,name = "RK3576 DP";
     #address-cells = <1>;
     #size-cells = <0>;

     simple-audio-card,dai-link@0 {
         reg = <0>;
         mclk-fs = <512>;

         cpu {
             sound-dai = <&spdif_tx3>;
         };

         codec {
             sound-dai = <&dp 1>;
         };
     };
};

&dp {
     #sound-dai-cells = <1>;
     pinctrl-0 = <&dpm0_pins>;
     pinctrl-names = "default";
     status = "okay";
};

&usbdp_phy {
     rockchip,dp-lane-mux = <1 0>;
     rockchip,dp-lane-polarity-inverse;
     status = "okay";
};

I did not test the USB-C DP AltMode path, so please feel free to add my
Tested-by tag to the patches not related to USB-C:

Tested-by: Damon Ding <damon.ding@rock-chips.com>

Best regards,
Damon

[0] 
https://lore.kernel.org/all/20261230090012.347079-1-damon.ding@rock-chips.com/
