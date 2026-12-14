Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B25606A330
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMAl+dh0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6065810F499;
	Mon, 14 Dec 2026 10:13:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE34C10F49A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:13:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7127F60D90;
 Mon, 14 Dec 2026 10:13:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696D71F01565;
 Mon, 14 Dec 2026 10:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243206;
 bh=xBbGy1qjvPRAVEDyn8CoPvZA276wzE6z1LenngJGB+Y=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=QMAl+dh0vBwKtXY1YGDL5ZoOFUEcktsnS62dUs8TPleW6PHQexleb2O4QeJqXnetj
 D4sYRT6rnxRWDxh47YX78jUpNqw1kjwsZsLilS55kanalXhWz+hlG/jkC0WHFeKn0P
 Q7I7BxRHlESGdAbJ9XreNNOlnhqOBhnW2ZHxq5B6+9o21AOTPBf9s8M7AOiyqh3aim
 USgcvgmfXZsmO60ImDiDqn4XS6bKz54SLNOaI6LZkvbiwfrLP4AUxXihj/0V21bD/u
 KhzhZn0ve/TPNSpKnKeIQEG7B3F8MeTONXle4Fim4WHOLiQbnxYdRzzeTzL9EEPyD0
 s1mBBxDSRzf7A==
Date: Mon, 14 Dec 2026 11:13:23 +0100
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
Subject: Re: [PATCH v7 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C
 backlight
Message-ID: <20261214-daffy-righteous-skunk-d5382a@quoll>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
 <tencent_387E145A897CE311E63CC9FF86A18E8C970A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_387E145A897CE311E63CC9FF86A18E8C970A@qq.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:24:28AM +0800, Hefei wrote:
> Document the I2C backlight MCU on the VIEWE 7KF82 module
> (address 0x45, register 0x86, brightness 0..255).
> 
> Signed-off-by: Hefei <3066883572@qq.com>
> ---
>  .../leds/backlight/viewe,7kf82-backlight.yaml | 46 +++++++++++++++++++
>  MAINTAINERS                                   |  6 +++
>  2 files changed, 52 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
> 
> diff --git a/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
> new file mode 100644
> index 0000000..e65aa4c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
> @@ -0,0 +1,46 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/leds/backlight/viewe,7kf82-backlight.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: VIEWE 7KF82 I2C panel backlight
> +
> +maintainers:
> +  - Hefei <3066883572@qq.com>
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

