Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5577F606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaEf3HKG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B320A10F332;
	Sat, 19 Dec 2026 15:53:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE98E10F332;
 Sat, 19 Dec 2026 15:53:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 87D6C4094A;
 Sat, 19 Dec 2026 15:53:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37C31F000D9;
 Sat, 19 Dec 2026 15:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695622;
 bh=3xOELdiZh+5pFjx6Esrc1gjrdiarqs5gXodCSfJ8L2s=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=KaEf3HKGS1cn85LuAE3/7XtCCEIrSkcWJt96Yd66Z1zAsTSdRsg7EB493lGHReKSx
 wFqnTsBywV9Fmwu2IyjjuUp7e4HG0OxXp6jTZOPvPP/PNVefnL7qIOY4W91LpVezbG
 8q2EsYKRoEC6ExWcuuRGY6FkgJQKBDnTe4jIlLZesD6J2Yjm8n9l3eBuN3oe4RIG5f
 o+oIQkdZD+DHTv3vJPpxFo6ws/F8134NPe5NiX4pnBCo/ANNMIS1/p48I6nMeXp8RD
 lcJXzdr4Msh2U5gO2+fTEcVXfhBRz8ME3yh87XahUnKoeGdPf/+jKd/T1dLK7mzqwo
 6NeHN6b6nueeg==
Date: Sat, 19 Dec 2026 16:53:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Brian Masney <bmasney+clk@redhat.com>, 
 Rob Herring <robh@kernel.org>, linux-pm@vger.kernel.org, 
 Jordan Crouse <jordan@cosmicpenguin.net>, Lee Jones <lee@kernel.org>,
 linux-clk@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Harry Austen <hpausten@protonmail.com>, devicetree@vger.kernel.org, 
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Jon Hunter <jonathanh@nvidia.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Sean Paul <sean@poorly.run>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
 linux-arm-msm@vger.kernel.org, Rob Clark <robin.clark@oss.qualcomm.com>, 
 David Airlie <airlied@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, Maxime Ripard <mripard@kernel.org>,
 linux-kernel@vger.kernel.org, 
 freedreno@lists.freedesktop.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Abel Vesa <abelvesa@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, dri-devel@lists.freedesktop.org, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Robert Marko <robimarko@gmail.com>, 
 Romain Gantois <romain.gantois@bootlin.com>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, mfd@lists.linux.dev, 
 Marijn Suijten <marijn.suijten@somainline.org>
Subject: Re: [PATCH v16 53/70] dt-bindings: arm: qcom: move the OnePlus 3T to
 the MSM8996 Pro list
Message-ID: <20261219-efficient-ara-of-champagne-8c924f@quoll>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-53-34de6f321794@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-53-34de6f321794@oss.qualcomm.com>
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


On Sat, 19 Dec 2026 01:12:19 +0200, Dmitry Baryshkov wrote:
> The OnePlus 3T is built on the Snapdragon 821, which is MSM8996 Pro
> (MSM8996SG) silicon, but its compatible is listed with the plain
> MSM8996 boards, so it cannot carry the qcom,msm8996pro fallback.
> 
> List it with the other MSM8996 Pro devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




