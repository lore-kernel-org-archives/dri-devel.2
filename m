Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA7A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG7xDZq0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8182D10E08C;
	Tue, 29 Dec 2026 08:12:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 094E810E08C
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:12:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18381602C3;
 Tue, 29 Dec 2026 08:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646A71F000D9;
 Tue, 29 Dec 2026 08:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798531938;
 bh=vauidakwivAOm60dO1+iSEDVX4k5rJ4d5nvKGGCZaCo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=nG7xDZq08mgI85tcLFr+7axNxEVsKZSLkEVBliKBKOh2dIhhR/2dpNpAzBSJkiSy6
 B0yLz5usJTO7mumg+xJFj0gTMmpoZQW0gQOHGqHG3ZW8qhbP35BoiTDCRmSCGxECja
 BBI3TJhqI1uVOdfLOa0fOpy8KjFnE+a+FErTSaeJuaKqa0dzSqQuIEMAIx/3FKjz2N
 4GJ+jLkgimEjZzKvBQ6DPlDdqpJD3Ibqairz2BbK0T1KfFcE8TxoK3q5RraoD8fZxy
 tprmNNnmHDZKGhX6IKaPCvC1jU5L+ynaMANO4Ka9jsrjtypksITwagpNWU6QXYey0P
 thZ0+EnGVHO7A==
Date: Tue, 29 Dec 2026 09:12:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and
 G12A HDMI TX PHY
Message-ID: <20261229-jade-curassow-of-development-bb9ae6@quoll>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 06:28:39PM +0100, Ronald Claveau wrote:
> Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
> found on the GXBB, GXL and G12A SoCs, using the following compatible
> strings:
> 
>   - amlogic,meson-gxbb-hdmi-tx-phy
>   - amlogic,meson-gxl-hdmi-tx-phy
>   - amlogic,meson-g12a-hdmi-tx-phy
> 
> The PHY is a child of the HHI system controller.
> 
> Since the binding is no longer specific to the Meson8 family, rename it
> to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.

Filename must match compatible.

> 
> Also remove the "clocks" property and drop it from the examples as it is
> managed by the VPU.

I don't understand how this is relevant and related. You add new device,
so old/existing device loses clocks? Really, how?

Best regards,
Krzysztof

