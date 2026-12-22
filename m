Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA89606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axEjYFKP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 482E110E3AE;
	Tue, 22 Dec 2026 10:56:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F32E510EDEB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E03A452C8;
 Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEEB1F000E8;
 Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797937000;
 bh=s5ZL614wrOeRyMVxKWOEkXbo5+LSxRscBW6XinzJMNY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=axEjYFKP8ogJZOtcij9he6l60HVKNOyOVeoWA3ie9PJjz0EUVEPk0wnxZIl2RoWwi
 aJcgmX8MluSOLrMm7K7boRfs7E1lRU3NDJTfg1/ic4PSSayd+LQeDSCmvkRO2p/CcR
 r7QNFyjrs4gZs2WKNcsCEn99FlAikQCsHzLSypRipsbMzIWpLhL3Cgbx39PJTW7mrn
 QBEsSEdsz75wXXCKDGzwkotorDjMBy21q1ucR4zYOFCe1wymrYsJEkTUnY1WEanG+T
 mUTMxSAXeaPRb1SSKvHxqhcPDnyV21fYRWukx2c0zoL89oJkERSuKepiVRZxEpSEAk
 6RZQs+cSDGsrw==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Maxime Ripard <mripard@kernel.org>, phone-devel@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Lee Jones <lee@kernel.org>,
 linux-kernel@vger.kernel.org, 
 David Airlie <airlied@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Stephen Boyd <sboyd@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 ~postmarketos/upstreaming@lists.sr.ht, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
Message-ID: <20261222-resilient-pudu-of-prowess-9461b4@quoll>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 17:39:41 +0100, Luca Weiss wrote:
> Add Pixelworks, Inc. to the vendor prefixes.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




