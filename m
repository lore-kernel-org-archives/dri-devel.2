Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BEF606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBuw86i5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6D2A10E7E9;
	Fri, 18 Dec 2026 07:10:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F9FF10E319
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:10:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E85754438F;
 Fri, 18 Dec 2026 07:10:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61321F000D9;
 Fri, 18 Dec 2026 07:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797577819;
 bh=IN6zQCpvIYV8pddDv31LuUEV2KLrJHCBdgd87da4YJQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fBuw86i5uUXhyFwFmfgleta1T8NQ6In//MWK0pvm/bhICNOwSV/4JwUq+lORuPXc3
 RpoYVecqUb3ZQ9y0pCdIVaB+wnzJ0wuPwjgjh7IDKH+xMtYa3sezb69x7Db5xVkIo3
 DqN7Xl0PYodjJUsp/gyxNTotip4d/Frt19dCIfZKX4f5CQCJatTKYm0zEdXCajCz+k
 zyVaflye7cmrcGeWbngVE8yptbaGHRWpz0RPcKyw/xoi1X22vh5OvPP3Tryeji/nBo
 CMZOC2yBgQM4SRuKSAiqLnN+yH37hSTA+/xZTM4Sv4yIQEoFc5rK6MxEKkUtui6wt5
 VJ00dm+ku9Eyw==
Date: Fri, 18 Dec 2026 08:10:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Xin Ji <xji@analogixsemi.com>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Riccardo Mereu <r.mereu@arduino.cc>, Srinivas Kandagatla <srini@kernel.org>, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,anx7625:
 add #sound-dai-cells
Message-ID: <20261218-amphibian-mindful-salamander-772e01@quoll>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:14:55PM +0100, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The ANX7625 driver registers an hdmi-codec device when
> analogix,audio-enable is set, so boards wire the bridge into a sound
> card as a DAI provider. The binding does not allow #sound-dai-cells,
> and with additionalProperties: false any DT doing this fails
> dtbs_check.

Drop this sentence.

> 
> Allow #sound-dai-cells with a value of 1. The cell selects the
> hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
> today. This matches other hdmi-codec bridges such as lontium,lt9611.
> 
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
> ---
>  .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
> index 6ad466952c02..e9eff7b43806 100644
> --- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
> +++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
> @@ -21,6 +21,9 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  "#sound-dai-cells":
> +    const: 1
> +
>    interrupts:
>      description: used for interrupt pin B8.
>      maxItems: 1

Missing ref to dai-common.yaml and then unevaluatedProperties: false
instead of additionalProps.


> @@ -226,6 +229,7 @@ examples:
>              vdd10-supply = <&pp1000_mipibrdg>;
>              vdd18-supply = <&pp1800_mipibrdg>;
>              vdd33-supply = <&pp3300_mipibrdg>;
> +            #sound-dai-cells = <1>;
>              analogix,audio-enable;
>              analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
>              analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
> -- 
> 2.56.1
> 
