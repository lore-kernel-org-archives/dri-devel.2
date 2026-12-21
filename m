Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE043606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASqA2ySv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2159F10E945;
	Mon, 21 Dec 2026 10:44:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF6E110E945
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:44:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EA2B961D9D;
 Mon, 21 Dec 2026 10:44:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75DD1F000D9;
 Mon, 21 Dec 2026 10:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797849886;
 bh=NQfoRRT9tFHECBrIATztWxZ1bBREUZ2UN/yfArQX4rU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ASqA2ySvvBkL0n4/dYT+rmWhJo0K9Hx38xpPm3g5+gluqv2W+kv0FJUJzDCKW7G3G
 Y6FQAo3XYiXlyIMTQ1e0WS3USbZnx5fjJTgAvjoTSFxRW04cM21KMenkZDRjEqWVWS
 6j6Fpajl2m50unXJJSBHqGhkw7pXM4ZeaxXEZdzty+Xj3wxzTrAJ9ArUZIrPS/lVBs
 Ehv8zk8z5jQv03TM1yPreAKLoPSw+jSH4fVLygACSqtlm868Xs/3pj7s9WFNTIXXd9
 y7a0lt9yord3QXhlyjRx0D3Ob0zuhAL807VAtwUZjJ+N8Md7pX16rrddv4HWVaY9A0
 FhvCK9JfPnrPw==
Date: Mon, 21 Dec 2026 11:44:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: display: panel: Add Renesas
 R63350-based panels
Message-ID: <20261221-light-tactful-tarsier-4a1691@quoll>
References: <20261209-renesas-r63350-panel-v1-0-7b15fc57c50d@proton.me>
 <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:54:40PM +0100, Devon Openheim wrote:
> +title: Renesas R63350 based MIPI-DSI panels
> +
> +maintainers:
> +  - Devon Openheim <devopenm@proton.me>
> +
> +description:
> +  The Renesas R63350 is a MIPI-DSI LCD DDIC used in 1080p video-mode
> +  panels, including the 5.2-inch Tianma panel in the Motorola Moto G5S
> +  (whose exact Tianma module model number is undocumented).
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +
> +properties:
> +  compatible:
> +    enum:
> +      - motorola,montana-r63350-tianma

Usually this is followed by IC compatible.

> +
> +  reg:
> +    maxItems: 1

Best regards,
Krzysztof

