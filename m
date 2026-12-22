Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A8B606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdfyZezy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD3AF10E00C;
	Tue, 22 Dec 2026 10:57:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1FAE10EB2B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7B8EF44689;
 Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75531F000DE;
 Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797937000;
 bh=3JgWVurC+KOGxBrkWlEKr3S7txBaesLoXar1eU4+Z74=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=OdfyZezysQmpcF8fZZwoDZbJWEnoUy0dyXuYxL91zg2DKVefTluW7l8IzPc8r0rYc
 UZn8WkiT9cXpHPXJSeFRWdfRwdXWGI5XeMyIMcqylWaMyKPbXvdYalDs6UXvAVxXdm
 zVpempDzmK+s1w90W3F/HYrSBwRMK9sfHvHop5AIjqVdBnRv5QsCsqtQ/yONH3HnUS
 UpH9seDAdev+kDmakiN3fJw3WfH//FwDyKovv3YGB2aqlItRyckseMd8ZHC2vvFq4T
 Nk3ozuGqM6HMvvadSwGLTnB0l0Yo6SxtVv/WaDwWvayvzF8jxICmxjqmpzetPlD/1L
 hgdZ8LE6VA8NA==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Robert Foss <rfoss@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Bjorn Andersson <andersson@kernel.org>,
 devicetree@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 ~postmarketos/upstreaming@lists.sr.ht, David Airlie <airlied@gmail.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Stephen Boyd <sboyd@kernel.org>,
 mfd@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konradybcio@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 phone-devel@vger.kernel.org, Lee Jones <lee@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, dri-devel@lists.freedesktop.org,
 Abel Vesa <abelvesa@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
Message-ID: <20261222-nippy-faithful-beetle-1cae18@quoll>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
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


On Fri, 18 Dec 2026 17:39:39 +0100, Luca Weiss wrote:
> Add the clock-controller name for spmi-clkdiv to the allowed subnodes.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




