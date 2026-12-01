Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DCF606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkMZACb2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83F8D10ED9B;
	Tue,  1 Dec 2026 06:05:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BC9610E239
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 06:05:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EBC9743809;
 Tue,  1 Dec 2026 06:05:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDE341F000C1;
 Tue,  1 Dec 2026 06:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796105103;
 bh=Ea7VKDxCfvdGmS6CPaLFcNvlaFzutjqXP/KEtK6hpB8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=MkMZACb2DQ6vxqB2xtaeAxhYDvP9lyv+uq5FOtWr5/625s9NiJQlTaCG1MMKge0Bj
 DE7zFP4PMSVSSTL5P4M8AsdHZ6VGYVqTrMn2oXoRbbF19g3LyAe0zU/UNZusbZkKWC
 KKeY6XR2DfhwbVPNHfgO/ELINgQkb9uPbh6gulEIi6fg+V7wi706A7VVMkFBbGIMQv
 tfzwZoL4n0nu7ytHrwqu9ESUGg9YppOmxTUjazeI4t65HgJGj8YwzZpZOT/W/6IZHF
 9f7WX9l8AM0wBNZNYGZeuWQX2L2XzZ376L+UwfNJen7JGp8MwjBzQfdvATPVYMQfRY
 hnoh1sBzH4J5Q==
Date: Tue, 1 Dec 2026 07:05:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Petr Vorel <petr.vorel@gmail.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v4 1/9] dt-bindings: display: panel: s6e3ha8: Adjust to
 reflect the DDIC and panel used
Message-ID: <20261201-annoying-mega-gorilla-cddeec@quoll>
References: <20261125-crosshatch-panel-v4-0-120adc58e737@ixit.cz>
 <20261125-crosshatch-panel-v4-1-120adc58e737@ixit.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261125-crosshatch-panel-v4-1-120adc58e737@ixit.cz>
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

On Wed, Nov 25, 2026 at 07:12:45PM +0100, David Heidelberg wrote:
> S6E3HA8 is the DDIC, while the panel used on the Samsung Galaxy S9 is
> the Samsung AMB577PX01. Introduce a compatible reflecting that using
> established practice 'vendor,ddic-panel' format. Adjust the example,
> and deprecate the DDIC-only samsung,s6e3ha8 compatible as
> the DDIC isn't able to auto-detect the panel attached anyway.
> 
> We're going to introduce another panel with different sequence, so keep
> calling original panel sequence just by the DDIC name is confusing.
> While we're at it, we can cleanly fix reversed GPIO polarity.
> 
> Update the polarity to better match newly introduced compatibles with
> fixed logic.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../bindings/display/panel/samsung,s6e3ha8.yaml         | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml b/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
> index 00ce5a4e1c6be..ca250b1b91712 100644
> --- a/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
> @@ -1,28 +1,35 @@
>  # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>  %YAML 1.2
>  ---
>  $id: http://devicetree.org/schemas/display/panel/samsung,s6e3ha8.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
>  
>  title: Samsung s6e3ha8 AMOLED DSI panel
>  
> -description: The s6e3ha8 is a 1440x2960 DPI display panel from Samsung Mobile
> -  Displays (SMD).
> +description: |
> +  The s6e3ha8 is a display driver IC used in 1440x2960 AMOLED panels from
> +  Samsung Mobile Displays (SMD).
> +
> +  Known panels:
> +    - AMB577PX01, 5.77", Samsung Galaxy S9 (samsung,s6e3ha8-amb577px01)
>  
>  maintainers:
>    - Dzmitry Sankouski <dsankouski@gmail.com>
>  
>  allOf:
>    - $ref: panel-common.yaml#
>  
>  properties:
>    compatible:
> -    const: samsung,s6e3ha8
> +    oneOf:
> +      - const: samsung,s6e3ha8-amb577px01

Just make it an enum already, to avoid changing the same lines twice.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

