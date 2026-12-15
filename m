Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE10606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1r2vsrY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D89510E25A;
	Tue, 15 Dec 2026 05:09:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DC7C10E25A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:09:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B415742447;
 Tue, 15 Dec 2026 05:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB271F01564;
 Tue, 15 Dec 2026 05:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797311344;
 bh=qP8zZThCV3jSD57XUJC5K2V0Xun/zXNGuncyQHl8Af8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=o1r2vsrYczsXO9PCnp2D0NR3Zf9ZKYw9mN89RGWY/SsU7q7f263H+caaY4jzSiwxd
 rU6mcHg4jQlqynoPuwETrMubck+HYJ1ZO5EcPDuTTd+skfbYBK/WIcRyFCqheffzKx
 ctaOP1LTiQw5bwtYzXNLQAIGLRn6GzptCJOtH8Im/s4ulj0Y4S5jQqQ1dJ3GI8MtGs
 W1xVzyTsW35rDc0K3Zfx50BKH77h5Q1nVwfsw7M3JVvL5OVl0N0iYs//2vm1INfvzP
 V2HA1Cts48UbQjlqNdOcUpKmD9TEyC7PvLVNRTV8Fg81dt5bW4n1ED5UjTfhKCjR2l
 i+hl6bDk36/og==
Date: Tue, 15 Dec 2026 06:09:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Rob Herring <robh@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 David Airlie <airlied@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, Philipp Zabel <p.zabel@pengutronix.de>, 
 Manivannan Sadhasivam <mani@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Andrew Davis <afd@ti.com>, Tero Kristo <kristo@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, linux-phy@lists.infradead.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, thomas.petazzoni@bootlin.com, 
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 =?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Vinod Koul <vkoul@kernel.org>, Jonas Karlman <jonas@kwiboo.se>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Robert Foss <rfoss@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, 
 linux-kernel@vger.kernel.org, Milind Parab <mparab@cadence.com>,
 Nishanth Menon <nm@ti.com>, 
 stable@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes
 optional again
Message-ID: <20261215-glorious-slick-marten-facefc@quoll>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 15:57:12 +0100, Benjamin Robin wrote:
> The driver originally defaulted to four lanes when a PHY child node did
> not specify cdns,num-lanes. A later change, as specified by the "Fixes"
> tag, made the property mandatory, causing probe to fail for device trees
> lacking this property.
> 
> Initialize the lane count to four before reading cdns,num-lanes, so that
> nodes without the property work again. Explicit lane counts continue to
> be used and checked against the total lane limit.
> 
> Fixes: d09945eacad0 ("phy: cadence-torrent: Check total lane count for all subnodes is within limit")
> Cc: stable@vger.kernel.org
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  drivers/phy/cadence/phy-cadence-torrent.c | 10 +++-------
>  1 file changed, 3 insertions(+), 7 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




