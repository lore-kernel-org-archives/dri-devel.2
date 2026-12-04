Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BEF606A687
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDkHp57x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AED9310EC63;
	Fri,  4 Dec 2026 19:42:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F5CB10EC63;
 Fri,  4 Dec 2026 19:42:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E75D6407F4;
 Fri,  4 Dec 2026 19:42:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842C01F00AD8;
 Fri,  4 Dec 2026 19:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796413360;
 bh=MMVkRDjf2RLt1RU4xGLzef+La7mwF8w9uUAb6aY3X9E=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=KDkHp57xD+8UrgxovzsCNnrLzk3EyMavlH/MHuMVAXmKIsvFpCxrev6LRg9pB2Xjd
 hfhWEc8B02e9zgodsKGGIvxNKoEiZLkpyKLnywrWiy5LzIzdCAlmFgbWWC6WdHcv0X
 ptDfNoS/u8NS+a9I4so5Zs/Azzh7a1awq5J8k9aEXhhIk57cx2mf57eWODxuOc/i73
 +04cVC2PPX7H/1R/UcnXohi1IyKh4KdpwEB7eu8TsfRmH7/aztY6GwHvB59EEMNlq+
 /LtuKEkICLUkbnMU3kLeuhjn/X104Oi3k6LxsR0M+9LOD1uVCXYCF4PpIRbA8CZAye
 TPktR684FuvVA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Michael McAllister <me@michaelmcallister.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Adam Skladowski <a39.skl@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Fix SM6115 MDSS register access during runtime
 resume
Date: Fri,  4 Dec 2026 13:42:15 -0600
Message-ID: <179641334366.1124094.17405318477473446125.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
References: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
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


On Mon, 26 Oct 2026 21:46:23 +0000, Michael McAllister wrote:
> This fixes garbled compressed scanout on my device (Moto G10, SM4250)
> after display power cycling. MDSS needs the DISPCC AHB clock before the
> DPU child resumes, so this adds it to the binding and shared SM6115 clock
> list. I tested this on 7.2.9 and power-cycled the display 20 times.
> 
> Changes in v2:
> - Remove blank lines between commit trailers.
> - Add the received review tags.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      commit: 0079f4470dcc97b6698aa3d4c9a120011e8965ae
[2/2] arm64: dts: qcom: sm6115: Add missing MDSS AHB clock
      commit: 2f5435d556858431d887d1850df1b19a6944f8f5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
