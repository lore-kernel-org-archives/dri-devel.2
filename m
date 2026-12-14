Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D81606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXDE48kd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63BC410F492;
	Mon, 14 Dec 2026 10:12:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DF5A10F494
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:12:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E453261FDC;
 Mon, 14 Dec 2026 10:12:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B341F01564;
 Mon, 14 Dec 2026 10:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243161;
 bh=7k2Ba/ecwfECq5tFCVSUb8kYNHQVvI+6zj2c23hGn+o=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=hXDE48kdLBz4Ls1DVDfH86a+Fr4vODi60llaxmqXNjW3GLYPcxj66BvFI8EnSXHNY
 4svwDoeDzI0rSS1qQOgaUu7jUZC4pRSU3gzZNc4e+uJ9HOFWLrWK0Q3J4Ezp55fECu
 Ed2ch+oNF1Pmw089z1wcFiBClKoYlM6+HqAcgfw9SoV/PnNANo6jygrcEvAnCbs+aj
 2nk91wTauS9lxF4m1zXoF4j7nBI37WNEUWrEKNxF9bVE5TS+eVUsNKqAEJ/E3UkZyS
 XV93VdJ3nDYzqavpOHA9k2T6LR95Wplke23ut0pC8dh6+Vk2dkvZMH5S9l4JrqOAhL
 hBeyYBDBjdg5Q==
Date: Mon, 14 Dec 2026 11:12:38 +0100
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
Subject: Re: [PATCH v7 2/6] dt-bindings: input: add Jadard JD9365TX touchscreen
Message-ID: <20261214-quaint-holistic-boa-cf512d@quoll>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
 <tencent_5D0711763EDDFFF2A1E28C577DF859497F0A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_5D0711763EDDFFF2A1E28C577DF859497F0A@qq.com>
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

On Fri, Dec 11, 2026 at 11:24:27AM +0800, Hefei wrote:
> Document the in-cell I2C touch companion used on JD9365TX modules.
> Many FPCs omit the interrupt line; boards may still wire one.
> 
> Signed-off-by: Hefei <3066883572@qq.com>
> ---
>  .../input/touchscreen/jadard,jd9365tx.yaml    | 63 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 69 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
> 
> diff --git a/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
> new file mode 100644
> index 0000000..a49a558
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
> @@ -0,0 +1,63 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/input/touchscreen/jadard,jd9365tx.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Jadard JD9365TX in-cell touchscreen
> +
> +maintainers:
> +  - Hefei <3066883572@qq.com>
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

<form letter>
This is an automated instruction, just in case, because many review
tags are being ignored. If you know the process, just skip it entirely
(please do not feel offended by me posting it here - no bad intentions
intended, no patronizing, I just want to avoid wasted efforts). If you
do not know the process, here is a short explanation:

Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here ('b4 trailers -u ...').
However, there's no need to repost patches *only* to add the tags. The
upstream maintainer will do that for tags received on the version they
apply.

https://elixir.bootlin.com/linux/v6.15/source/Documentation/process/submitting-patches.rst#L591
</form letter>

Best regards,
Krzysztof

