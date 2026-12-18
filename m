Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25666606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=MG30KXvL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84AF010E174;
	Fri, 18 Dec 2026 04:32:51 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id 5ED2D10E174;
 Fri, 18 Dec 2026 04:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:MIME-Version:Content-Transfer-Encoding; bh=9GmU9iWgZk
 5dtK0nUOiKKo5Ils+/1qqRfJcnDMl3os8=; b=MG30KXvLVzdPwjbHqofNCbtL/h
 J9afkcaCd6lV5/Q8UucpDKu6WjNB5KurlpJ09nJzAjIyJ4+OkZCcHiWlfk5QxR8L
 T7nPSy7s0dahUEtveDK2iHkGli659MOcsUVY0TMAkmxsPGhPzJoxB01QzvxgiFJ6
 Jlq6WgN2oI5qKiRN8=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgCH+CxotyRrBax2AQ--.2371S2;
 Fri, 18 Dec 2026 12:32:40 +0800 (CST)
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
Subject: [PATCH v8 0/3] drm/msm/mdss: reset all block resets described in DT
Date: Fri, 18 Dec 2026 12:32:37 +0800
Message-ID: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgCH+CxotyRrBax2AQ--.2371S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4kWr17Cw47Gry5KrW3Wrg_yoW5KFWfp3
 4xCF1DX3WjvFy2g3yvgFy8urWUXwnYya4xJFs8Z34xta15Aw43K34agryDXF4UAFWxZa40
 qF47W3yYv3yktr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
 8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
 64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
 Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
 wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
 0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
 17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
 C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
 6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
 73UjIFyTuYvjxU2X_-DUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREFB2skcKUIDQAXsa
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

*** AI-assistance disclosure ***
This cover letter and the three patches were prepared with the help of an
LLM coding assistant.  The author reviewed every line, checked every
statement against the tree and his own logs, and takes full responsibility
for the content.

This is v8 of the MDSS block-reset series.  It supersedes v7
(<20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>) and changes only
1/3.  The shared mdss-common schema now describes one or two resets, and
every platform schema states its own bound: the other 28 consumers set
maxItems: 1 and SM8750 sets minItems: 2, so only SM8750 accepts the second
reset.

2/3 and 3/3 are unchanged from v7; 3/3 keeps its three Reviewed-by tags.

Qianhui Xu (3):
  dt-bindings: display: msm: mdss-common: describe additional block
    resets
  drm/msm/mdss: reset all block resets described in DT
  arm64: dts: qcom: sm8750: describe the second MDSS block reset

  Documentation/devicetree/bindings/display/msm/mdss-common.yaml      | 4 +++-
  Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml  | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,glymur-mdss.yaml | 3 +++
  .../devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml        | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,milos-mdss.yaml  | 3 +++
  .../devicetree/bindings/display/msm/qcom,msm8998-mdss.yaml          | 3 +++
  .../devicetree/bindings/display/msm/qcom,qcm2290-mdss.yaml          | 3 +++
  .../devicetree/bindings/display/msm/qcom,qcs8300-mdss.yaml          | 3 +++
  .../devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml          | 3 +++
  .../devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml         | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sc7180-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sc7280-mdss.yaml | 3 +++
  .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml          | 3 +++
  .../devicetree/bindings/display/msm/qcom,sc8280xp-mdss.yaml         | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sdm670-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sdm845-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm6150-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm6375-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm7150-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml | 3 +++
  Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml | 6 +++++-
  .../devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml         | 3 +++
  arch/arm64/boot/dts/qcom/sm8750.dtsi                                | 3 ++-
  drivers/gpu/drm/msm/msm_mdss.c                                      | 4 +---
  32 files changed, 95 insertions(+), 6 deletions(-)

-- 
2.53.0

