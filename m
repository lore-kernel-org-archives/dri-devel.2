Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC08606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 08:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWUxkt3R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B97DB10E0A3;
	Fri, 25 Dec 2026 08:16:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55ECB10E0A3
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 08:16:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 07F484168B;
 Fri, 25 Dec 2026 08:16:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AC9A1F000D9;
 Fri, 25 Dec 2026 08:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798186606;
 bh=OW2QEfnb1tZJxFPJ5DPPlvA1nkwCxh608vmOQHYn/xg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=hWUxkt3RYjkrYEOl2ENGQwNvklLFqnTBjlgK0nAs62Emmfdl76E0I514MNHXMvO8N
 fsp+mD3g6fU31e6qeWb/gIQn/BcR0bnwaDoUl+2Y+xwaJMHjzIDq3bvtdORdtbt2Dr
 1RW37LQC31OK+94rXOsqpfGVehYd8xeCUptkwMTbv/wlMNH+jRO4ujE0uAP7Jf+hfh
 s8LHkT+EhL0Lu7j9uTcE7qKQQ0p2c150aYtKz9eHelrrjJ8Gibdn4iazvRIm8ioLXn
 tyAUvH7pYnssDwbgGqlrd6XnRzDbpAx0ZrNyqK5ITGdgiAeZNBAD896o0RFCe7cIM1
 7xgxfAgUak82Q==
Date: Fri, 25 Dec 2026 09:16:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: display: panel: add optional
 wled-supply
Message-ID: <20261225-poetic-quaint-bloodhound-3e2f23@quoll>
References: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
 <20261224-wled-supply-series-v3-1-4ba7851bb5b0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261224-wled-supply-series-v3-1-4ba7851bb5b0@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 04:21:35PM +0530, Arpit Saini wrote:
> On some boards the ILI7807S panel's backlight LEDs are not driven by
> the panel controller itself, but by a separate WLED driver IC on the
> board. That driver's enable input (LCD_BKLT_EN) has to be asserted
> before the backlight turns on, while brightness continues to be set
> over MIPI DCS.
> 
> Document an optional wled-supply property so the panel can gate the
> external WLED driver. Boards without one can omit the property and
> keep using the existing backlight handling.
> 
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> index ba8c5bbf8ffc..eeb15da4895d 100644
> --- a/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> @@ -34,6 +34,10 @@ properties:
>      description: Negative LCD bias supply (AVEE), typically -5.5V
>        (range -6.3V to -4.5V)
>  
> +  wled-supply:

I think I was clear last time and I think also Dmitry agreed - it is not
a supply to this device. You just sent the same, even though we had a
lengthy discussion that there is no such supply.

Best regards,
Krzysztof

