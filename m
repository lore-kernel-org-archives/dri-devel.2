Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AB2606A330
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 23:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=lCr9v4ql
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B98910EB8C;
	Sun, 13 Dec 2026 23:05:20 +0000 (UTC)
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E2F910EB8C
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 23:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru; 
 s=dkim;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
 Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NCcwNuRRy1koz5QGFd1AHBE0bVkZhafnOUsegAiy1rQ=; b=lCr9v4qlxpLmX6u+V+fFV6cQ3a
 sCbFeh7DVcS7XoMssei1acd/op59fAa4LMP3B4lIF1cKkGts5doc48PTnlxSdt5NHsk93pGn8XsN4
 szMTURosVkVPThfjntlRsnLcgfdEEUyQuKQeqUCQ6uKm47ovlRyC9YdbJw/fi8/rrpzc=;
Received: by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls
 TLS_AES_128_GCM_SHA256 (envelope-from <alexeymin@minlexx.ru>)
 id 1xcscV-00000003Tfp-1AU9; Mon, 14 Dec 2026 02:04:44 +0300
Message-ID: <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
Date: Mon, 14 Dec 2026 02:04:42 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek, nt36672a: Add
 NT36525 CSOT panel
To: =?UTF-8?Q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
 <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 00:20, Adil Hüsrev Tepe wrote:
> The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
> made by CSOT that is built around the Novatek NT36525. It is a single
> link panel with the same three supplies as the NT36672A panel described
> here, so add it to this binding. Its reset line is active low.
> 
> The panel has no OF graph connection: it is only a child node of the DSI
> host, whose binding does not require an output port. So "port" is not
> required for this panel. The requirement is kept for the existing
> NT36672A panel so that its schema does not change.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
> ---
> Changes in v5:
> - drop the new file novatek,nt36525.yaml and add the panel to
>    novatek,nt36672a.yaml
> - rename the compatible from novatek,nt36525-xcover5 to
>    samsung,xcover5-csot-nt36525
> - supplies follow this file: vddio, vddpos, vddneg (were vdd, vpos, vneg)
> - port is not required for this panel
> ---
>   .../bindings/display/panel/novatek,nt36672a.yaml   | 70 ++++++++++++++++------
>   1 file changed, 52 insertions(+), 18 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
> index 5d16d851172..b7e077e0f48 100644
> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
> @@ -4,30 +4,34 @@
>   $id: http://devicetree.org/schemas/display/panel/novatek,nt36672a.yaml#
>   $schema: http://devicetree.org/meta-schemas/core.yaml#
>   
> -title: Novatek NT36672A based DSI display Panels
> +title: Novatek NT36672A and NT36525 based DSI display Panels
>   

...

> @@ -54,7 +59,17 @@ required:
>     - vddpos-supply
>     - vddneg-supply
>     - reset-gpios
> -  - port
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: novatek,nt36672a
> +    then:
> +      required:
> +        - port
>   
>   unevaluatedProperties: false
>   ...
> 

Hi!
Isn't it a bit strange to drop "port" from common "required:" section,
and leave it required only for nt36672a fammily?

--
Regards,
Alexey Minnekhanov
