Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52764606A323
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 03:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dLWYL0YZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76CCC10E138;
	Sat, 26 Dec 2026 03:20:34 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id 3D92710E0BF;
 Sat, 26 Dec 2026 03:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:MIME-Version:Content-Transfer-Encoding; bh=akzqD0FVSa
 qh8rYFzJ1nVnrlpitmn6oV35mIsOSGwWo=; b=dLWYL0YZZrexLvJ2fNfUTdA0RI
 wXw5wOtnLlb9reCrpOOMfdlBN21mqrR/ndYgdwUeUJ1Wt3m/oNlPvbOyZQ3E3Buo
 n5hXnTrQAiSJA4wWsqU/I7KGpdxyKm7bEFtNEeZjFCa+TVC2E0/lgA+Y7Bh+V2UZ
 jyazrC/rjxTTo75ZU=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.186.175])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgBXyy92Mi9r32ydAQ--.63S2;
 Sat, 26 Dec 2026 11:20:23 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 konradybcio@kernel.org, lumag@kernel.org, abelvesa@kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v9 0/3] drm/msm/mdss: reset all block resets described in DT
Date: Sat, 26 Dec 2026 11:20:19 +0800
Message-ID: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgBXyy92Mi9r32ydAQ--.63S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4kWr17Zr45CF1fKr13CFg_yoWrGF4kpr
 97CFyDW3WjqFy2g392gFy8urWUXwnYy34fJFs8Za47ta15Jw43K34agryDXF4UCFWxZa48
 tF47W3yav395Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUvKb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
 C2z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
 F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
 4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kI
 c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbV
 WUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF
 67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42
 IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF
 0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxh
 VjvjDU0xZFpf9x07j0fOwUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREMB2stqydX8ABTsl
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

*** AI-assistance disclosure ***
This cover letter and the three patches were prepared with the help of an
LLM coding assistant.  The author reviewed every line, checked every
statement against the tree and his own logs, and takes full responsibility
for the content.

This is v9 of the MDSS block-reset series.  It supersedes v8
(<20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>) and addresses
the comments on the v8 patches:

- 1/3 also limits qcom,sm7250-mdss.yaml to one reset; that binding is in
  drm-msm-next, so the other 29 platforms are each capped (28 to one reset,
  SM8750 to two).  The commit message no longer claims SM8750 is the only
  SoC whose dispcc defines a second MDSS core reset: the series converts
  SM8750 only and leaves the other platforms' bindings at one reset.
- 2/3 releases the reset control array right after the reset pulse with
  reset_control_put(), keeping the one-shot behavior: the resets are no
  longer pinned by devres until unbind.
- 3/3's diff is unchanged; its commit message now states why RSCC is not
  part of the MDSS reset list, and it keeps its three Reviewed-by tags.


Qianhui Xu (3):
  dt-bindings: display: msm: mdss-common: describe additional block
    resets
  drm/msm/mdss: reset all block resets described in DT
  arm64: dts: qcom: sm8750: describe the second MDSS block reset

 .../devicetree/bindings/display/msm/mdss-common.yaml        | 4 +++-
 .../devicetree/bindings/display/msm/qcom,eliza-mdss.yaml    | 3 +++
 .../devicetree/bindings/display/msm/qcom,glymur-mdss.yaml   | 3 +++
 .../bindings/display/msm/qcom,kaanapali-mdss.yaml           | 3 +++
 .../devicetree/bindings/display/msm/qcom,milos-mdss.yaml    | 3 +++
 .../devicetree/bindings/display/msm/qcom,msm8998-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,qcm2290-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,qcs8300-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc7180-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc7280-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc8280xp-mdss.yaml | 3 +++
 .../devicetree/bindings/display/msm/qcom,sdm670-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sdm845-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6150-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6375-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm7150-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml   | 6 +++++-
 .../devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml | 3 +++
 arch/arm64/boot/dts/qcom/sm8750.dtsi                        | 3 ++-
 drivers/gpu/drm/msm/msm_mdss.c                              | 4 +++-
 33 files changed, 100 insertions(+), 4 deletions(-)

-- 
2.53.0

