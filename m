Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5480B606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZXoJwCb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A88B210F497;
	Mon, 14 Dec 2026 10:12:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 367EF10F439
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:11:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 448376061D;
 Mon, 14 Dec 2026 10:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216091F00936;
 Mon, 14 Dec 2026 10:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243116;
 bh=6Nh/8Bf6W/4Nxi7LuZElUBc2Pbiwu6d9tRGba+Ip9aM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LZXoJwCbCo4EnocEhRWd3xEUnPb/NqNSkq7yepv+z72J2L9iAarndiJT+W9KWD4aj
 nOdQcR81Fc3Hx985kXOUjNmlM2OomJNo0JORIZ2VC8o0pnuSfnWr1UtcEANWI4CsBi
 +BOG6izBdzf2M+BCkyQqiaQUp0kEM3iwdOaI9g78GW9X5tUBhUxdsaJUbDSvm4yGDQ
 0vtCuNDNMWVJzE4PVIJieYFPnFiR1uriQ8cxyLsUReo6Bq9CkrsTx+u7biH6Z/bshF
 Co4JqGXHPXvQFj+/5K/GsITIDXcd6kYeHGzXx7548Y3/tkRU/MVZm9lYpXeehBy1sX
 B44lEV12OJvkA==
Date: Mon, 14 Dec 2026 11:11:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hefei <3066883572@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 airlied@gmail.com, simona@ffwll.ch, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, 
 jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, rydberg@bitmath.org,
 deller@gmx.de
Subject: Re: [PATCH v7 1/6] dt-bindings: display: add VIEWE 7KF82 JD9365TX
 panel
Message-ID: <20261214-big-sage-hyrax-bccb71@quoll>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <tencent_5EA1FB93D66F246AD178C1479FD5E6771F06@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_5EA1FB93D66F246AD178C1479FD5E6771F06@qq.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:24:26AM +0800, Hefei wrote:
> Add the device tree binding for the VIEWE 7KF82 720x1280 Jadard
> JD9365TX MIPI-DSI panel, and register the viewe vendor prefix.

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830

> 
> Signed-off-by: Hefei <3066883572@qq.com>

...

> +  vdd-supply:
> +    description: Panel VDD supply, usually 3.3V
> +
> +  iovcc-supply:
> +    description: Panel IO voltage supply, usually 3.3V
> +
> +  reset-gpios: true
> +  backlight: true
> +  rotation: true
> +  port: true
> +
> +required:
> +  - compatible
> +  - reg
> +  - vdd-supply
> +  - iovcc-supply
> +  - port

If this is DSI only panel, then port should not be required.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

