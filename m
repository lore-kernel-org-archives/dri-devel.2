Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D5E606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mxlJWaJR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AC6A10FF8B;
	Wed,  2 Dec 2026 09:09:48 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id BF57C10FF87
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:MIME-Version:separately:Content-Transfer-Encoding;
 bh=ed7dvCnRkVhpCOP0sZ6yfXT5z9VDZWxBZ/I/dOYJhE0=; b=mxlJWaJRF3Ju1
 UWqvirM6a2zCIN8adwX9UrD8zjfvn/Ll/1pXUhpt19BY+BrmES7cHNYPwshnU1pA
 FHtsRbNTC+I2TTNgnlxU46r/g6p9ATyrfeIsK77n6CnJ78tRtghkAvlAkJio/5KJ
 0FStvNO6lE4IV0bNOBJycdGYiZSpiU=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJzxN4A9rpSQcAQ--.730S2;
 Wed, 02 Dec 2026 17:09:34 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Subject: [PATCH v6 0/3] drm/msm/mdss: reset all block resets described in DT
Date: Wed,  2 Dec 2026 17:09:30 +0800
Message-ID: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
separately: it has its own GDSC (mdss_int2_gdsc) and its own clock family
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgCnJzxN4A9rpSQcAQ--.730S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtrykGFW7uF1UuFy5uFykKrg_yoWDZrb_Z3
 40ya45G3yjqF9xCF9akr4SvFyF9rWDAr1rur95tFyjyry7ZFyDAFyDKa95Kr13Ca13t39x
 CF9xXas3ZrnxWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbckYjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
 8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0
 cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
 8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
 64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVW8JVWxJw
 Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
 42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
 WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
 I48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r
 4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
 cVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jF_M3UUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAA1sW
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v6:
 - 1/3 and 2/3: the second reset is not a reset for the MDSS core INT2
   interrupt controller; it belongs to the dispcc domain described above,
   and the commit messages said otherwise. Only the messages changed.
Changes in v5:
 - 3/3: the same correction in its commit message, with the diff unchanged
   since v4 and all three Reviewed-by tags kept

3/3 is unchanged since v5.
*** AI-assistance disclosure ***
Prepared with the help of an LLM coding assistant. The author reviewed
every line, checked each claim against the tree and his own logs, and
takes full responsibility for the content.


Qianhui Xu (3):
  dt-bindings: display: msm: mdss-common: describe additional block resets
  drm/msm/mdss: reset all block resets described in DT
  arm64: dts: qcom: sm8750: describe the second MDSS block reset

 .../bindings/display/msm/mdss-common.yaml          | 15 +++++--
 drivers/gpu/drm/msm/msm_mdss.c                     | 10 +++--
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 12 ++++++-
 3 files changed, 31 insertions(+), 6 deletions(-)

-- 
2.53.0

