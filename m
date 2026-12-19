Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A8A606A6A8
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChvbqQFl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70CCB10F326;
	Sat, 19 Dec 2026 15:51:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 449C510F326;
 Sat, 19 Dec 2026 15:51:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1DFDB45294;
 Sat, 19 Dec 2026 15:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0101F000DD;
 Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695510;
 bh=+owx6LQR6klEz15+hLOyN7MiuztqV/yBSNMkKa9yqA4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ChvbqQFl1/NOGgKlHYfddJi334Bc9ELSTZVDR3fVJ1+f3h2hZTNfinDbGW9ISUjF1
 wt9JcHLyuyk62UJCH5sHV5KI/+gDeSFHydelAkfgncKGmVygp4wDQBhvRnVgYVBouA
 CUv9jy5a9IBDrHUNKe9LgRxZUMsktf3et0SgDFqRKZyF3juz0kufw+luTFgovt8lhi
 DNZYosTCAJGigbxbuKMyqY0Guwd4eeDIhH7VZ1NL9GkydHVaRDJIhfLfn3hkE8piuc
 8YQGEx6hYkf/qtjM8m9wcBEMnfrUuiC6IagnPdDiXyv83DmzgyFX3na4ao4hUOdxmW
 XQrlXDwCMKcKQ==
Date: Sat, 19 Dec 2026 16:51:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, linux-pm@vger.kernel.org,
 Sean Paul <sean@poorly.run>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Romain Gantois <romain.gantois@bootlin.com>, 
 David Airlie <airlied@gmail.com>, Jordan Crouse <jordan@cosmicpenguin.net>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Mark Brown <broonie@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Rob Herring <robh@kernel.org>,
 Jon Hunter <jonathanh@nvidia.com>, 
 Ulf Hansson <ulfh@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Dmitry Baryshkov <lumag@kernel.org>,
 Lee Jones <lee@kernel.org>, 
 mfd@lists.linux.dev, Maxime Ripard <mripard@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-clk@vger.kernel.org, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>,
 Bjorn Andersson <andersson@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org, 
 Liam Girdwood <lgirdwood@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
 Harry Austen <hpausten@protonmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Simona Vetter <simona@ffwll.ch>, 
 Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, 
 Brian Masney <bmasney+clk@redhat.com>
Subject: Re: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
Message-ID: <20261219-lush-caribou-of-superiority-acf182@quoll>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-10-34de6f321794@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-10-34de6f321794@oss.qualcomm.com>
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


On Sat, 19 Dec 2026 01:11:36 +0200, Dmitry Baryshkov wrote:
> The APCC global block of MSM8996 holds the array power mux and memory
> accelerator selectors of the CPU subsystem, which the CPU CPR switches as
> the CPU rail crosses their threshold voltages.
> 
> Document its compatible.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




