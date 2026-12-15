Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12576606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAvXgvLM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 691FF10E267;
	Tue, 15 Dec 2026 05:09:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E68A10E267
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:09:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B78B84531B;
 Tue, 15 Dec 2026 05:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804601F01565;
 Tue, 15 Dec 2026 05:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797311344;
 bh=irzm0bAfEyg/Tys/RCU5DmtpQzTB2u3UtjJbPRUfeGQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=NAvXgvLMxudwL8NMsrjtLBgepb/pVSgCr0rwvoREi++83RCmDAJpHAwKstUA0L/I2
 sDr3q+hNE7DGXwCk2PlkofsP1OGUj0Zdms05Ow7IMQLxP2btkIh/+RL5iJW65gygeo
 PviGY1hxwIbCGuW1Pme/opBAsKFYzhDRogcW51zwo32C1o8V+QmcnlMHrdOKBjmixT
 FRxSkgJLQ/Dk2SHPV/sakD4o2EfE2R+jwV/cdLp3H/G1iG2mhH6xcmsq27wrC4XXtF
 VqmdFrDTZ6oHsqTpHkAZx4w1huieVLPxxsXdEUh7uG7EDzbTW7DakTCmn7DnSUkj8g
 OXz07ANim6Qvg==
Date: Tue, 15 Dec 2026 06:09:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, Conor Dooley <conor+dt@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Swapnil Jakhade <sjakhade@cadence.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Manivannan Sadhasivam <mani@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Vinod Koul <vkoul@kernel.org>, Andrew Davis <afd@ti.com>,
 linux-phy@lists.infradead.org, 
 Rob Herring <robh@kernel.org>, David Airlie <airlied@gmail.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, Nishanth Menon <nm@ti.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, devicetree@vger.kernel.org, 
 Thomas Zimmermann <tzimmermann@suse.de>, Maxime Ripard <mripard@kernel.org>,
 stable@vger.kernel.org, 
 Vignesh Raghavendra <vigneshr@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Tero Kristo <kristo@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, dri-devel@lists.freedesktop.org,
 Milind Parab <mparab@cadence.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 =?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Jonas Karlman <jonas@kwiboo.se>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 linux-arm-kernel@lists.infradead.org, thomas.petazzoni@bootlin.com
Subject: Re: [PATCH v3 03/21] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
Message-ID: <20261215-memorable-splendid-chihuahua-add5bd@quoll>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-3-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-3-2ccdd4be45dd@bootlin.com>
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


On Thu, 10 Dec 2026 15:57:11 +0100, Benjamin Robin wrote:
> The binding originally allowed cdns,num-lanes to be omitted and specified
> a default of four lanes. A later change, as specified by the "Fixes" tag,
> made the property required (while leaving the default in place) causing
> probe to fail for device trees lacking this property.
> 
> Remove cdns,num-lanes from the required properties to restore the
> previous binding for PHY child nodes that omit it. The default remains
> four lanes; a corresponding driver change restores that behavior.
> 
> Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent PHY bindings for generic use")
> Cc: stable@vger.kernel.org
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
>  1 file changed, 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




