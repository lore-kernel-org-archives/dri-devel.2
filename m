Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDAD60A382A
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGGQWyUs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B2B11131AD;
	Fri,  4 Dec 2026 21:40:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B945710E5CC;
 Fri,  4 Dec 2026 21:40:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6090046420;
 Fri,  4 Dec 2026 21:40:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE311F0182E;
 Fri,  4 Dec 2026 21:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796420421;
 bh=WFjPyMCp2/Kvn3/wvEkvaDrclOoZWdN9rv8UqI1OXgs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=FGGQWyUsGHyz2DojoaRBvbwm0T+oTj/3PgwoCMHTlrltEG2B+aDmuAa9kr3VQ30o+
 GAPofDHHd3Fbj+Ri4Q6LYKqIJsHfcjzamAxBW7348KHrMzKuOw7VoJtkybsmE7EYrv
 yH93cSxdCF+iAxl33aD9nLy9zwECWcaIiv/mJTRYMTWUCd2Fkfu1boYxNP5iXlC0QD
 I9sPxovkW0EYbCxACgDrhKoeaIUbwkBmp3BQTLGPp+YXHxKDzKuutNCtKWc8mXhzEG
 ZPIiapqakbjVwz+B7oX1aVrhabB/QrnouuV5ElP5R4l4J2L7E/f5eUABHcnEfwFk9t
 cQzjLXyXov3vA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Luca Weiss <luca.weiss@fairphone.com>,
 Del Regno <angelogioacchino.delregno@somainline.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Mahadevan <quic_mahap@quicinc.com>,
 Richard Acayan <mailingradian@gmail.com>,
 Danila Tikhonov <danila@mainlining.org>, Robert Foss <rfoss@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 0/4] arm: qcom: display/msm: Require DSI graph
 endpoint
Date: Fri,  4 Dec 2026 15:39:45 -0600
Message-ID: <179642032060.1328189.11929368975575331367.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114-display-msm-of-graph-v4-0-b8de044c6c1b@oss.qualcomm.com>
References: <20261114-display-msm-of-graph-v4-0-b8de044c6c1b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 14 Nov 2026 18:54:35 +0100, Krzysztof Kozlowski wrote:
> The DTS can be applied as is. After that, the bindings can go independently.
> 
> Changes in v4:
> - Add new patch #3 for msm8996pro-scorpio.
> - Link to v3: https://patch.msgid.link/20261112-display-msm-of-graph-v3-0-7fd0c06ec6df@oss.qualcomm.com
> 
> Changes in v3:
> - Add missing mdss_dsi0 to apq8016 (patch #1)
> - Adjust commit msg (no probe failure) of patch #2
> - Link to v2: https://patch.msgid.link/20261111-display-msm-of-graph-v2-0-fdf8fd97f49d@oss.qualcomm.com
> 
> [...]

Applied, thanks!

[1/4] arm64: dts: qcom: msm8916: Disable disconnected DSI
      commit: 05104f99c3ecb41913102933e2a55713584a8d16
[2/4] arm64: dts: qcom: msm8996-oneplus: Disable disconnected DSI
      commit: 9288b06c250d5448e75bedc7f95adba6a4f5a02c
[3/4] arm64: dts: qcom: msm8996pro-scorpio: Disable disconnected DSI
      commit: c4664db4b7129f2652f7ca03e49f42439a6a8dbe

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
