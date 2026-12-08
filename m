Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A30606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nivSjdSj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BA0310E4D6;
	Tue,  8 Dec 2026 18:55:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3714B10E4D6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:55:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 12176600BD;
 Tue,  8 Dec 2026 18:55:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7860F1F00936;
 Tue,  8 Dec 2026 18:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796756102;
 bh=dFkq4oly4K2WaaE2Xz9abuUSmoVS5zulv/K5MGC2azc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=nivSjdSj8T+s0W0qUqZ2P83ECZzK+z7dyuTYjvFsf7BwRDofPXvTNfT0zn6XGXdZd
 YZ9yTEW2jEx0zFbLYiejWYYSFp/MTtuwDjdX8oypZvJUaFI115oMNik39/GpK6+ox+
 t1zeWK7mvDqpCk86tUUB+I4Zu5/vuKjFsrPbJFu0AIASJ0HA5CcjI6oiMpYYLkySkx
 d0I362cgZXTQnPV4K+Rp+qYi4CV5zmCodsn36MUiRQKwKGgfdE6LnvAtTILFXVYyjH
 qphKac/LWYBdJhR6+1BpuAGsVtJIHi5kAAwVENEe8Mb1wqIpYNKIbRxUFD6MDM6YM5
 m/tAlKOCcd3Ww==
Date: Tue, 8 Dec 2026 12:55:01 -0600
From: Rob Herring <robh@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>,
 Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>,
 Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 04/22] dt-bindings: phy: cadence-torrent: add phy-mode
 constants
Message-ID: <20261208185500.GA1019618-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-4-0b493387347b@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-4-0b493387347b@bootlin.com>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 04:08:49PM +0100, Benjamin Robin wrote:
> Add the CDNS_TORRENT_MODE_* constants to
> `include/dt-bindings/phy/phy-cadence.h`. They are used by the Cadence
> Torrent PHY driver and referenced by the "cdns,phy-mode" property to
> select an optional configuration for a given PHY standard.
> 
> The Torrent PHY supports multiple standards (PCIe, USB, SATA, XAUI,
> SGMII, ...). Some of them expose additional configuration options,
> each encoded as a bit in "cdns,phy-mode":
> 
> - USB:
>   CDNS_TORRENT_MODE_USB_IO_11V selects the 1.1 V I/O supply voltage
>   (instead of 1.2 V), which affects the TX full-swing magnitude
>   multiplier configuration for the USB TX/RX pad supply.
> 
>   CDNS_TORRENT_MODE_USB_G1 limits the link to SuperSpeed Gen 1 (5 Gb/s)
>   instead of Gen 2 (10 Gb/s, SuperSpeed+) to reduce power.
> 
> - SATA:
>   CDNS_TORRENT_MODE_SATA_LP limits the link to SATA Gen 2 (3 Gb/s)
>   instead of allowing Gen 3 (6 Gb/s), to reduce power.
> 
> - XAUI:
>   CDNS_TORRENT_MODE_XAUI_LP restricts the link to 1X operation
>   (3.125 Gb/s lane rate), dropping the 2X rate (6.25 Gb/s), again to
>   reduce power.

Limiting the link speed for power is policy which I don't think should 
be in DT. But you may need to limit because a board can't support a 
higher speed. We already have 'max-link-speed' for PCIe for example. 
It could be reused for other cases possibly. In any case, the need for 
this is not Cadence specific.

> 
> - SGMII:
>   CDNS_TORRENT_MODE_2500_BASEX overclocks the link to 2500BASE-X
>   (called "SGMII+" in the user guide) instead of 1 Gb/s.

Wouldn't 'phy-connection-type = "2500base-x"' cover this case? That 
property goes in the ethernet controller though. I think generally the 
controller needs to know about the speed, so I think that's the right 
place for such a property. We just need a way to communicate that to the 
phy, but that's a Linux problem, not DT.

Rob
