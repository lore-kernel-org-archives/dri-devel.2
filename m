Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F80606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrAPKdUY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F20B10E5BF;
	Tue, 29 Dec 2026 08:14:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAB7E10E5BF
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:13:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3A71844288;
 Tue, 29 Dec 2026 08:13:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82EB1F000DA;
 Tue, 29 Dec 2026 08:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798532038;
 bh=64c+xya5f95CSOpJAyM9+lkbZRFurOGDJg3fr7wGfoo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=nrAPKdUYmjSnjAYyVhbdpucgETmtlsm7/IpOobybPGRsvKALMJmhJjQUmQesXgCe6
 0HS7IaxHXAEYx92rRWOsV00Vc/QKe6/uEziVs69TM8cVW6zlaIKCqYzPNnl4NdXFOF
 A36fHE29iMW46xY1fODe7IUxplA2Yea6tgON4ST5C9B4Geigle/umHA1T+dn0IMkKh
 eSjE0BRwJuSqXdT3zhUn44vC5RG+zTe0RqMVK9r9+0T/uWMy+pWN8Tzm0BRnGLO1rB
 3JcS5f9HzdFMBGV+AaFZQmOYMuz5VYGWwrk0JXzucuXJba1Ph4rHLrnDSZ6Oso91cN
 d+/RkOT2zyEeg==
Date: Tue, 29 Dec 2026 09:13:52 +0100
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
Subject: Re: [PATCH v7 03/11] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add hdmi-phy child node
Message-ID: <20261229-scrupulous-wondrous-markhor-e4ef17@quoll>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 06:28:40PM +0100, Ronald Claveau wrote:
> The HDMI TX PHY found on Amlogic Meson SoCs is a child of the HHI
> system controller.
> 
> Add an optional "hdmi-phy" child node referencing the
> amlogic,meson-hdmi-tx-phy binding, and add it to the example.
> 
> Also add "#address-cells" and "#size-cells" properties needed to
> describe its "reg" property.

Drop sentence. You should explain here why, not what.

> 
> The node is forbidden for the other system controller variants.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 23 ++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> index 285edac4c082..137d3b6aad9f 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> @@ -36,6 +36,17 @@ properties:
>    phy:
>      type: object
>  
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^hdmi-phy@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/phy/amlogic,meson-hdmi-tx-phy.yaml

You have already children without MMIO, so don't introduce
inconsistency.

Best regards,
Krzysztof

