Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4423B606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3M3Danq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A652010E613;
	Mon,  7 Dec 2026 19:12:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA44810E613
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:11:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C8DFC41323;
 Mon,  7 Dec 2026 19:11:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0651F00936;
 Mon,  7 Dec 2026 19:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796670718;
 bh=YwDOikNYxc9m44bOHjPu0GXDkiXM2zBYGr0u3cp39tQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=K3M3Danq6HWAlYIKF3FcWHasBMzIhpQWBjbfMwasTBHMkfixRmbUievUfw2dpn8kN
 rEI/7PGTm69ZgIQ/7RLrzS/nnHS30BtTVa6keAkF3ab7a/reqMVd3rHk9avPO51tMd
 Y1iswvIVG5WqUmhL7Yc+4f/k7ITHO/lF/Y1fcJzS+xc6hBLKqTvrmj3AUDtBU2/h/n
 jCtsprtcJX6KsK9p9QDNx0/tkr9cJGa48+zr0vDmG69iA8YwloqU2m0SH8+ELDF9v0
 LJLGnx80Iyi8js0bI4TyDWxWpXAFpS5ovGjeN4x8/mL4GwIeJl8EuxdVMuTm4xydkX
 inLvF0DJdRCeg==
Date: Mon, 7 Dec 2026 13:11:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 David Airlie <airlied@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>, devicetree@vger.kernel.org,
 sashiko-reviews@lists.linux.dev, Maxime Ripard <mripard@kernel.org>,
 dri-devel@lists.freedesktop.org, Jessica Zhang <jesszhan0024@gmail.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 linux-kernel@vger.kernel.org, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH 2/4] dt-bindings: display: panel: sitronix,st7701: add
 the Miyoo A30 panel
Message-ID: <179667071611.2484066.6680026780391458721.robh@kernel.org>
References: <20261127020815.1621790-1-romain.tisserand@gmail.com>
 <20261127020815.1621790-3-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127020815.1621790-3-romain.tisserand@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 03:08:13 +0100, Romain TISSERAND wrote:
> The Miyoo A30 handheld has a 480x640 2-lane MIPI-DSI panel driven by a
> Sitronix ST7701S. It is connected over DSI, so it has no D/CX GPIO.
> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/sitronix,st7701.yaml      | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

