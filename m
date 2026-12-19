Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F0C606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opF9LHF1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F3DC10F32D;
	Sat, 19 Dec 2026 15:51:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A50BC10F32B;
 Sat, 19 Dec 2026 15:51:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3819540BF4;
 Sat, 19 Dec 2026 15:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6110C1F000DE;
 Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695510;
 bh=+r6tIFv7LVU+cj9y1F43CIaEKUkCbJTNnBLLAoMzrMk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=opF9LHF1c/xOPbN336Y8mZ87YPwbBqv2THpZZkK5DoyjVSyjdaJroAV/QM/woGGbE
 Ho1nUPz72s2EMlalExX8CU42yIYM2xD/Y4vybOmX34PTgSQMoWoGS/iOvbLRbjgdOM
 ehuqRf/B55n2VQGngePGC+bMnmoo30hbSelZH5bavYhVeutikyyyt+FltIeKr8gtkv
 6Nu3NHO7nS70EMnLjtxBrJkbfs0vMBgR/sFH4Yjco7bx5vY9OFE5cdeIwkTASK42FP
 C5Md9XaCK7FFkOlkjT2I1pHeNRiK7TgeSvmjvypEJUi+cpxv4VRzG1VR9dX1JflJNq
 QIwMQ1PEIRKVQ==
Date: Sat, 19 Dec 2026 16:51:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Romain Gantois <romain.gantois@bootlin.com>,
 Harry Austen <hpausten@protonmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Brian Masney <bmasney+clk@redhat.com>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Maxime Ripard <mripard@kernel.org>, linux-clk@vger.kernel.org,
 Mark Brown <broonie@kernel.org>, 
 Lee Jones <lee@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Ilia Lin <ilia.lin@kernel.org>, 
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Jon Hunter <jonathanh@nvidia.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 David Airlie <airlied@gmail.com>, 
 freedreno@lists.freedesktop.org, Stephen Boyd <sboyd@kernel.org>,
 linux-pm@vger.kernel.org, Viresh Kumar <viresh.kumar@linaro.org>,
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, mfd@lists.linux.dev,
 Sean Paul <sean@poorly.run>, devicetree@vger.kernel.org
Subject: Re: [PATCH v16 07/70] regulator: dt-bindings: qcom,spmi: document
 the regulator modes
Message-ID: <20261219-wondrous-amaranth-lionfish-ae191a@quoll>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-7-34de6f321794@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-7-34de6f321794@oss.qualcomm.com>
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


On Sat, 19 Dec 2026 01:11:33 +0200, Dmitry Baryshkov wrote:
> The driver maps regulator-initial-mode and regulator-allowed-modes
> values to the PMIC modes, but the binding never said which values
> exist, so a board wanting to restrict the modes has to write bare
> numbers.
> 
> Add constants for the three modes and document both properties.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/regulator/qcom,spmi-regulator.yaml  | 13 +++++++++++++
>  include/dt-bindings/regulator/qcom,spmi-regulator.h         | 13 +++++++++++++
>  2 files changed, 26 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




