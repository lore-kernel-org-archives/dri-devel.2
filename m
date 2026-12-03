Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B29606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSWKHUMu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04C4B10E758;
	Thu,  3 Dec 2026 16:18:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A0AF1129CB
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 16:18:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8FB5462BE0;
 Thu,  3 Dec 2026 16:18:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185351F000C1;
 Thu,  3 Dec 2026 16:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796314694;
 bh=6ykY1X1cLug9d8cfD9k2O2cxj+BaOaxG/5iy6V4y/lo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=DSWKHUMuoe4a1L08KszsjbSY/umHqEU2vBPaSm8NXjrvoo4fZ/aHjrs6CslHlOoBJ
 wFnk7gzY58loqIfuiIOvInxFRQl6hNZjLPrJjUg/SnrqdYVshwPUjw05NQ7u9SVuLs
 8RX/yEHMgiwmxn+uno8N8FSZY7jUyM/U3zfCCxrDtbrK1gUPqvk1DOYRcznZ0qhx+v
 S+UMflON3vZsfC/druT4c7hTc4aemb4eRvstBiH24+I9kHxO8FQPdL8F4ysxOzoveW
 FOqHd0rq06XPh6uJcTEftzej471vQcICYaI/KHVh0rGZj/Rjt4Ap/g7VbarFUb9h/v
 bqVbwNQMj5r4w==
Date: Thu, 3 Dec 2026 10:18:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: luca.ceresoli@bootlin.com, neil.armstrong@linaro.org,
 tzimmermann@suse.de, mripard@kernel.org, devicetree@vger.kernel.org,
 andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
 krzk+dt@kernel.org, cix-kernel-upstream@cixtech.com,
 rfoss@kernel.org, laurent.pinchart@ideasonboard.com,
 conor+dt@kernel.org, jernej.skrabec@gmail.com, jonas@kwiboo.se,
 maarten.lankhorst@linux.intel.com, wuyi.shen@cixtech.com
Subject: Re: [PATCH v8 1/5] dt-bindings: display: add CIX Sky1 DisplayPort
 transmitter
Message-ID: <179631469125.3065677.3900629344145888438.robh@kernel.org>
References: <20261130022510.762141-1-Luo.Liu@cixtech.com>
 <20261130022510.762141-2-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130022510.762141-2-Luo.Liu@cixtech.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 10:25:06 +0800, Luo Liu wrote:
> Add a binding for the Trilinear DisplayPort transmitter integrated on
> CIX Sky1. The USB-C and the native DP/eDP transmitters use different
> RCSU video-adapter register offsets and bit layouts, so each has its own
> compatible.
> 
> The binding describes the full video link: port@0 is the input from the
> display pipeline, and port@1 is the output towards the display
> connector, a bridge in front of it, or the USB-C combo PHY that carries
> the DP lanes to the receptacle. The driver drives the link through phys
> and gets its connector from drm_bridge_connector_init(), so it does not
> parse the output port; the port documents the board wiring.
> 
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
> ---
>  .../bindings/display/cix,sky1-dp.yaml         | 133 ++++++++++++++++++
>  MAINTAINERS                                   |   8 ++
>  2 files changed, 141 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/cix,sky1-dp.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

