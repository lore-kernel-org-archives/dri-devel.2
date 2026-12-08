Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E013C606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsI7Ok3D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CE8810FC99;
	Tue,  8 Dec 2026 16:13:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6EEB10FCA7
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:13:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5E99B43D5F;
 Tue,  8 Dec 2026 16:13:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052F91F0092B;
 Tue,  8 Dec 2026 16:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796746410;
 bh=me4MlKXVCsD7Cq37DZEAm+7mHjrWBmgxtXkqSnT8ceI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=DsI7Ok3Dpt75Qsps32Cwmkx4H1GkjPoS3Sw8eF0C7pFu9/b/7z5dPDmi6RWNKuwVQ
 SECy7ZCl4RQt2uPMly9bpMQzRGmoh5wUFYLLI76DbNS3Fs+sHn9t7+/V2cFmVOE7Fm
 VyVpyaY+naGApGwVDAmQUS0J/pp8xbeiAo3A4HpsGKN/GUsIeMLCVl8fBEHprQEe8i
 e0jBGPqQj8QS3ZFObc+ziVqV5eS+Ne5Uu6tuScLqtwUzyOlLUiPdDSI5LTLuDsSOVc
 2bvXKwnR3OM3vvgj48e0UHluIdQxvJiJVcgUJ8xijn0JE01+gMI2p+2qVdR8EEL1hT
 pHUsQV6qk49Rw==
Date: Tue, 8 Dec 2026 10:13:28 -0600
From: Rob Herring <robh@kernel.org>
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
Subject: Re: [PATCH 4/6] dt-bindings: display: bridge: analogix,anx7625: add
 #sound-dai-cells
Message-ID: <20261208161328.GA444086-robh@kernel.org>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
 <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:12:07PM +0100, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The ANX7625 driver registers an hdmi-codec device when
> analogix,audio-enable is set, so boards wire the bridge into a sound
> card as a DAI provider. The binding does not allow #sound-dai-cells,
> and with additionalProperties: false any DT doing this fails
> dtbs_check.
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
> 
> -- 
> 
> 
> 
> 
> 
> Privacy and Confidentiality Notice: This email and all attachments are 
> confidential and for the designated recipient(s) only. They may also be 
> privileged. If you are not the intended recipient or among the intended 
> recipients, you may not use, read, retransmit, disseminate, store/copy the 
> information in any medium or take any action in reliance upon it. Please 
> notify the sender that you have received it in error and immediately delete 
> the entire communication, including any attachments.

Deleted.
