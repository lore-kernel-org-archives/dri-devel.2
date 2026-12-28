Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC50606A336
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 01:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=NEhkik8u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5041510EC69;
	Mon, 28 Dec 2026 01:19:40 +0000 (UTC)
Received: from mail-m128252.netease.com (mail-m128252.netease.com
 [103.209.128.252])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D94C110EC69
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 01:19:33 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7263de813;
 Mon, 28 Dec 2026 09:19:29 +0800 (GMT+08:00)
Message-ID: <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
Date: Mon, 28 Dec 2026 09:19:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: brad@danga.com
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Shawn Lin <shawn.lin@rock-chips.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2ba3b2a9903a7kunm3f46647fbeebdf
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTx5DVkNDQxkYHh1JS00fQlYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=NEhkik8uvBC5vWVJrfjyiMiBg/GdyLYeX0aHWu7+2GDamT+aRAwRcDf49rRrfAxcpqX3LR5iDiE1GWrg0sGuIxi+GpfgSp33a+jeeYVj+FJnuDW74K0MDtzgyiOP9tOwI19tTgyz5H95t3T9olujbMHFdwX4j+5xsC77AIsp46M=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=wXw1+Job1lU7cm/ksNIPlK1tVsHoQkpNaRU8wmbziEc=;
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

Hi Brad,

On 12/28/2026 12:14 AM, Brad Fitzpatrick via B4 Relay wrote:
> From: Brad Fitzpatrick <brad@danga.com>
> 
> The reg of an endpoint under a VOP2 video port is the output interface
> id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> parses it to decide which interface mux to program, and id 0 is not a
> valid interface.
> 
> The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> reg = <0> instead of the interface id. It passes dtbs_check, but at
> runtime the interface mux is never programmed and the real cause hides
> behind "Invalid interface id 0 on vp0" followed by port mux done
> timeouts and flip_done warnings that look like a VOP2 timing bug.
> 
> I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> a vop2.
> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---
>  .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> index 93da1fb9adc47..4805b4a49e7f7 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> @@ -112,6 +112,24 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
>  
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              Connection to one of the VOP2 output interfaces. The reg
> +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> +              defines from dt-bindings/soc/rockchip,vop2.h, and not an

> +              endpoint index: the rockchip DRM code parses it to decide
> +              which interface mux to program. Interface id 0 is not
> +              valid, and a missing reg parses as 0, so both leave the
> +              interface never enabled behind a misleading port mux
> +              timeout.

Please drop these comment.

You don't need to explain what happens if an incorrect value is entered.

> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg
> +
>      required:
>        - port@0
>  
> 

-- 
Best, 
Chaoyi

