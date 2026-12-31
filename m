Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E6A606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlsLPN8G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 475CB889BE;
	Thu, 31 Dec 2026 10:36:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6880310E13E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:36:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FC4760E13;
 Thu, 31 Dec 2026 10:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78791F000DB;
 Thu, 31 Dec 2026 10:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798713401;
 bh=xrAcB6o+tYWlwpw2vJ9o51P5kssS1ls6k5fl0p1iDXg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=XlsLPN8GpnguNE2AgfrssQHmPBrsdqZSMmW+jgoYX8lWfnb57tVMbwOhmIYMAExN3
 VmpAs6kCIt0BEVAXyecIyTvS1sDZffUTWOGrA4IrBvWS1HcsaAJkaGrJLwUlo+cwSQ
 7BjMERBMFqr4uWfykcTfnBeOmIRxoE8AAC3ey+Mep0coNzMx9F/wwcYjypSYD0izBn
 zSVotARDtZ6c/VLQHTsQ/aLOxf7qvK6nQTlwVedEIH3d5+jsWA6OTyeCMs1qpSgcz0
 3bhQl3ypT/X8gkbm2bddl5+oelMg7muuF+fJG26U1sRzDdr57RW5I90MXgNoQCG2xL
 GthIuoFqOCqJA==
Date: Thu, 31 Dec 2026 11:36:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vladlen Grachev <webholt@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3 and
 S6E3FA5
Message-ID: <20261231-conscious-quail-of-artistry-44f82d@quoll>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 07:50:17PM +0000, Vladlen Grachev wrote:
> Add a binding for the 1080x1920 AMOLED command mode DSI panels with the
> Samsung S6E3FA3 and S6E3FA5 display controllers. The OnePlus 3 uses the
> S6E3FA3, the OnePlus 3T was made with either of them, and the OnePlus 5
> uses the S6E3FA5. In the vendor device tree of the OnePlus 3 and 3T,
> both panels use the same supplies, GPIOs and timings. Only the init
> sequence is different.
> 
> The model names of the panels themselves are not known, so the
> compatibles name the controllers.
> 
> Signed-off-by: Vladlen Grachev <webholt@gmail.com>
> ---
>  .../bindings/display/panel/samsung,s6e3fa5.yaml    | 72 ++++++++++++++++++++++
>  1 file changed, 72 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml
> new file mode 100644
> index 000000000000..fa0fc77205ef
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml
> @@ -0,0 +1,72 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/display/panel/samsung,s6e3fa5.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Samsung S6E3FA3 and S6E3FA5 AMOLED DSI panels
> +
> +maintainers:
> +  - Vladlen Grachev <webholt@gmail.com>
> +
> +description:
> +  1080x1920 AMOLED command mode DSI panels driven by the Samsung S6E3FA3
> +  or S6E3FA5 display driver IC, as used in the OnePlus 3, OnePlus 3T and
> +  OnePlus 5.
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +
> +properties:
> +  compatible:
> +    enum:
> +      - samsung,s6e3fa3
> +      - samsung,s6e3fa5

Missing actual panel compatible.

> +
> +  reg:
> +    maxItems: 1
> +
> +  vddio-supply:
> +    description: I/O supply
> +
> +  vdda-supply:
> +    description: Analog supply
> +
> +required:
> +  - compatible
> +  - reg
> +  - vddio-supply
> +  - vdda-supply
> +  - enable-gpios
> +  - reset-gpios
> +  - port

port should not be required, if this is DSI only.

Best regards,
Krzysztof

