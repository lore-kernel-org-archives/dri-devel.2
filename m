Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA367606A682
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnQxd7PG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1258D10E1BF;
	Wed, 30 Dec 2026 08:33:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2202910E1BF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 08:33:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4AE8C618BC;
 Wed, 30 Dec 2026 08:33:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E7F1F000D9;
 Wed, 30 Dec 2026 08:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798619630;
 bh=kJw3u1wXu+Akiee4AhvdcJkvyVeymG2HiS+wgrOXc5k=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=MnQxd7PGXqdHr9decYAaG+ybAJbAKfHax6VogU1X/+lL7lsBINDfcWszC6xY9Cr1m
 rA08DMRi2sbSNBpkq0dKwEPoJNGu2UQ6apUtt1Z8Zqp71R4rhSSaYxjW1CpuDRMMgO
 5TmnFqirdWQL/30MGe6O9UEo7PGY7b9xSBMBZarYgTiC1DbIgKZ/4s8l5xnG43+Bxy
 gF+MoEe04lwpoZ2PdilkmYV6KamOnk/1GbTm5aUFNO3blRsjm6hkdHFOTRfQc/7nhs
 /wAktzq7hp/swX6xr7JYI5nms4ESX2wCAuhBcmX3h57D8e+wiUeShxubyofCXUCast
 ErMf/TRWRnNew==
Date: Wed, 30 Dec 2026 09:33:46 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Brad Fitzpatrick <brad@danga.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
Message-ID: <20261230-new-sympathetic-frog-b5ddc3@quoll>
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
 <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 05:46:47PM +0000, Brad Fitzpatrick wrote:
> The reg of an endpoint under a VOP2 video port is the output interface
> id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> parses it to decide which interface mux to program, and id 0 is not a
> valid interface.
> 
> The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> reg = <0> instead of the interface id. It had passed dtbs_check, but at
> runtime the interface mux was never programmed and instead I was left
> debugging a mysterious port mux done timeouts and flip_done warnings
> that look like a VOP2 timing bug.
> 
> I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> a vop2.

This does not belong to commit msg. It's obvious that you need to test
the binding, no need to write it.

> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---
>  .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> index 93da1fb9adc47..21a2b1248232a 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> @@ -112,6 +112,19 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
>  
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              Connection to one of the VOP2 output interfaces. The reg
> +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> +              defines from dt-bindings/soc/rockchip,vop2.h.

Unfortunately this feels wrong. The endpoing address rather defines
hardware port on this device side, not the remote.

Best regards,
Krzysztof

