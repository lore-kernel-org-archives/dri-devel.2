Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDE1606A68C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V06P3PlG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B6EC10F09B;
	Mon, 30 Nov 2026 14:37:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76CBE10F09B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:37:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3663A40C3F;
 Mon, 30 Nov 2026 14:37:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A86F1F0089B;
 Mon, 30 Nov 2026 14:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796049437;
 bh=rwNQa5shV5bka1sNMgt4RZFU8YpBmzFjjGTa1ct2ZCc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=V06P3PlGnxdeD4ey1CSzS+F0i2KE3gmc0taehBYcpFfXtYxNr5zXlie4++qh1kM+G
 LwZGuAxUejMqxhFVlAJTKofgmS8yd+kQ2zqex7UFXwUGjRr2V9LelwkgbrmYzSjKXt
 YowG/z2MhanUlhKx+1Qclz5ALbrn/4Forwlb/JWsZZk9alq17HyLHAXqa7lUiloyVr
 jvnr0obdQwH3PuQ8E5pBq5kEItRFeCF86L+YDMWwGNsRD4Sep20ES9smoh7tXGKvT2
 npqF+c4cnFaMNckiD/k8kekfbS0vIT/ZUwZtEfN7dGnrjFWWHKuSqLMFKY3dN5cjWr
 A0EIH5ee1H61w==
Date: Mon, 30 Nov 2026 08:37:15 -0600
From: Rob Herring <robh@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 02/12] dt-bindings: phy: amlogic: document the Amlogic
 Meson HDMI TX PHY
Message-ID: <20261130143715.GA412731-robh@kernel.org>
References: <20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr>
 <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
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

On Fri, Nov 27, 2026 at 04:27:03PM +0100, Ronald Claveau wrote:
> Add a YAML binding for the HDMI TX PHY found on Amlogic Meson SoCs.
> It covers the GXBB, GXL and G12A variants, which are described by
> their own compatible strings:
> 
>   - amlogic,meson-gxbb-hdmi-tx-phy
>   - amlogic,meson-gxl-hdmi-tx-phy
>   - amlogic,meson-g12a-hdmi-tx-phy
> 
> The PHY is a child of the HHI system controller.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/phy/amlogic,meson-hdmi-tx-phy.yaml    | 33 ++++++++++++++++++++++
>  1 file changed, 33 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
> new file mode 100644
> index 000000000000..c5dd1036c375
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
> @@ -0,0 +1,33 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic HDMI TX PHY
> +
> +maintainers:
> +  - Ronald Claveau <linux-kernel-dev@aliel.fr>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - amlogic,meson-gxbb-hdmi-tx-phy
> +      - amlogic,meson-gxl-hdmi-tx-phy
> +      - amlogic,meson-g12a-hdmi-tx-phy
> +
> +  "#phy-cells":
> +    const: 0

You have no resources here. Make the parent node the phy provider. You 
can use a auxillary device if you need a separate driver.

Rob
