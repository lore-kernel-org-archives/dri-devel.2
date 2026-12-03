Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2759606A68B
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGgNZfFf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4218D1128B4;
	Thu,  3 Dec 2026 13:41:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 068A810E701
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 13:41:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D72A43D7D;
 Thu,  3 Dec 2026 13:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1D11F000C1;
 Thu,  3 Dec 2026 13:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796305263;
 bh=Xdzh+SEy4tAMedhWn+EMphrSRxXjUUrrEFnHJMVezJ8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fGgNZfFfna+ALO8oxITWWjcUFLsiLFRjg8JMPNHjDwSQU1qTe8cKq9Xyt+p6S/ZRr
 13LXM3OFBcFCGLUePPmWPZNmPzF2NwzmNaJy83clOGYe/nOyBVFrkKEtoihbc0ZSY6
 R1l1yrLDFjb+n+cEQUPouaq7JS5kusaxfRGdFVO9cqIktyVf8To+jGpLlgrv5T4HYC
 V5hWt5QC04/qD9wmxOi/zu8b8D5noICHpBYWhIL8pthWtrV0POkxgi61sVCybDCFqf
 /uE3yDOxHAwH3rybnjJqfNDsHdKacoD4FhH4SS+NPpUu9Sdu2j4N5h7SKuPmnD4v6O
 X+HrSTD6ZCMpQ==
Date: Thu, 3 Dec 2026 07:41:00 -0600
From: Rob Herring <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 10/13] dt-bindings: display: tegra: Document
 nvidia,contiguous-rgb-pins property
Message-ID: <20261203134100.GA2375065-robh@kernel.org>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-11-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130114155.72920-11-clamor95@gmail.com>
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

On Mon, Nov 30, 2026 at 01:41:51PM +0200, Svyatoslav Ryhel wrote:
> Document nvidia,contiguous-rgb-pins, which describes the type of panel
> wiring used for RGB.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
> index 69be95afd5627..4d14fae3d606a 100644
> --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
> +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
> @@ -127,6 +127,18 @@ allOf:
>                $ref: /schemas/types.yaml#/definitions/phandle
>                description: phandle of a display panel
>  
> +            nvidia,contiguous-rgb-pins:
> +              type: boolean
> +              description: |
> +                Type of panel wiring used on the board.
> +
> +                Default is MSB, which corresponds to:
> +                LD[23:0] = {R[1:0], G[1:0], B[1:0],
> +                            R[7:2], G[7:2], B[7:2]}
> +
> +                If the property is set, corresponds to LSB:
> +                LD[23:0] = {R[7:0], G[7:0], B[7:0]}

My default position on this kind of property is every display controller 
needs to describe the format of the pins, so we don't need any more 
vendor specific properties and need a common set of properties to 
describe it. Maybe this one is unique enough. Maybe not. We probably 
need either a mapping that could define any component bit on any pin or 
a property with values that encode specific formats (much like pixel 
formats). 

Rob
