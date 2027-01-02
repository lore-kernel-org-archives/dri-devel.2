Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8609A606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqZMfLtb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E725D10E2E9;
	Sat,  2 Jan 2027 09:40:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 075F510E2E9
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 09:40:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 95CF8601D5;
 Sat,  2 Jan 2027 09:40:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B10F1F000C4;
 Sat,  2 Jan 2027 09:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798882824;
 bh=n++md9FRb3cPsNY1ZYFsJmQJGvwL0imiAAjAx6iYb74=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=gqZMfLtbntlPH3oj8RSAkx3xiVmInz6lgVbxt8lVT0eRMseOyBwl4uJqYZ29w7FTY
 TbEQ0Bfnj2P9EbB4GS2t83otlJOms4rMx2pLvn4DBI4OK0RYpeUmoPEtSt6+IdoFN0
 JxjmpeIGj9uAf9P2tMMKKcP14IROnExqskO/K8pyC5WCdqP21Dc/1E0eMXZGdZ25tq
 gFThb203eQ0P3yJX7io4nX7wmlRVo4KfKXgCfCK6ZyPc9abbRKvUKK5/4fwz7w9hsC
 aSAwKJluLO5q1/kFVDcwC5IcYgjTHng3Ib7NTIJvjJVHfbeMeh1jaszgBRHloTvLOx
 cmxUrBMhk+8XQ==
Date: Sat, 2 Jan 2027 10:40:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Leonardo Brstilo <leonardobrs285@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, 
 pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, deller@gmx.de, dri-devel@lists.freedesktop.org, 
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Subject: Re: [PATCH v2 1/2] dt-bindings: backlight: qcom-wled: add PM7325B
 compatible
Message-ID: <20270102-careful-naughty-pronghorn-15f010@quoll>
References: <78e28421f5739e623438884bf1df8311.leonardobrs285@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <78e28421f5739e623438884bf1df8311.leonardobrs285@gmail.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 04:58:22PM +0000, Leonardo Brstilo wrote:
> The PM7325B/PM8350B PMIC integrates a WLED backlight controller that
> shares the WLED5 programming interface of the PM8150L (same register
> layout, 15-bit brightness). Document the new qcom,pm7325b-wled
> compatible and group it with qcom,pm8150l-wled in the WLED5 brightness
> constraint block so dtbs_check applies the 0..32767 limits.
> 
> The compatible is intentionally not made a fallback of qcom,pm8150l-wled
> even though the programming interface is shared: the WLED block sits at
> a different offset within the PMIC peripheral space (control/sink bases
> 0xfb00/0xfc00 versus 0xd800/0xd900 for PM8150L) and uses a different
> interrupt, so a device node describing the PM7325B block cannot be
> correctly matched and operated by the qcom,pm8150l-wled compatible
> alone. Per Documentation/devicetree/bindings/writing-bindings.rst, a
> fallback compatible should not be added when software cannot use it to
> match and bind to a device and still operate correctly.
> 
> Used by the Motorola Edge 2021 (berlna) panel backlight.
> 
> Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
> ---
>  Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
> index bca00b774bb0..18110766e292 100644
> --- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
> +++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
> @@ -25,6 +25,7 @@ properties:
>        - qcom,pm660l-wled
>        - qcom,pm6150l-wled
>        - qcom,pm8150l-wled
> +      - qcom,pm7325b-wled

where is any user of that?

>  
>    reg:
>      minItems: 1
> @@ -217,6 +218,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - qcom,pm7325b-wled
>                - qcom,pm8150l-wled
>  
>      then:
> --
> v2: split the DT binding change into a separate patch ahead of the driver
> change, per Documentation/devicetree/bindings/submitting-patches.rst.

? Please read the docs above. They explicitly ask NOT TO submit this
separately from driver patchset.

Best regards,
Krzysztof

