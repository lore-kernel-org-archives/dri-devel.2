Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392CC606A322
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iycp1Pi5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F98210E2ED;
	Mon,  7 Dec 2026 05:01:14 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F33C710EE6B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:00:49 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7473nH2481585
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 05:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=2xamIuegJ/oOulIs97YshX
 YARi7V2vf2QyDXGAOx4xM=; b=hOJZGv8g8xK3oli+y7uUx4H8DuQf/MVZtCFkNQ
 Gijiisyt3Of0I/R3nDE29CD/T5vWIcoK9x3iszI6g/Szpsb1wmDCQphElhCg0ZRS
 ATwdj28nTFp6+oZUic7ayVWsZdkLA5JWvvZdk/AIc8StoMbFPsxHxf+x3Hc7Oksk
 HzPkQufgOa2m2eztmWywx0XxfVjee03dq0QaGNpaQXAZDlknNrn3tQ+Liq7pZAeE
 aJZ7t18II0PNZUSbTPoMT96GmML+Cyahh7l9nx6U17ljjA8aLyMLbCELtVeBk0qp
 +D1XkRA/63dxt9nHEzH5cudi27JmK4gbd6eilhaztpqGKvhA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk55jgp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso2550474a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796619649; x=1797224449;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
 b=Iycp1Pi5Eq516adncOvYVWPEqfmAf1slxDK3atQ/BauOb781mfKcP1a7j1ftQ07zLd
 EHQMurXuQVLw1xPWRl7q76QgaphkpWlXP9kTP2xAd703kSl5AYsJKIoNkqBg6SK4TfgZ
 Qi31AYKqPwC+szsR7q7+H7DvU3U3OBZf2SF1Q/cLmOVaOY571ZnaA5tAd1hnyvJBb79k
 OQ1n9WhSS7joR3DiwutLAkwHR/uRB/7Di6/YqTI0m8MmnRszg1kV5pVDeY0WWHs6pQ0Y
 pxmn5bRe9WrQid6kWULCv4S4PY0DEEnAWdJrKpXK4k7J8bK3lSFYFdQ2ek2IYUCMSFcF
 PFBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796619649; x=1797224449;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
 b=ctK4BxT2mft4xgMJRSm2NeVaAhJ0kGvIfvrEobxHOSLk761RzRPzceYkkask/AnmH1
 oBIwzbwgduVveJ36uEIBqx/2nh68y2+Xft/wBoo80l+IWKjQtIwxoz63Tqso4UM3ZXeh
 UYcYvx7A+Q/1n2XoRbezzCbPmuPeA3QpFnxs6OJ9Gjxf4UOkQWxUFzPz3FYHWrE0Fbws
 u8L57HWIzY+iAMRbziYhw6xq7xKSKEFuIzrQHogwX84yMNpwwv1XstuPUfQX8u0Co90m
 dyuPTpz7WT3fjq+ImIHBidWYeaKMY7E8ZsHmpLZNhDAhW4XJagkyhrTzNUfv2FddFD1p
 2w7g==
X-Forwarded-Encrypted: i=1;
 AL+hErHqMs2nGrD5QRwVjP9a2VstXQ8FURg2c5xAhCymRYugC+gfRDqQCBcYb8mT7OXeihNtQ6Nh+SIbU0c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbPkIhxr+DpECI3Sclcj2FsFiQhqz/Te5nPNqifM71yXQux0y5
 24KYS/wa2P42QitRyiIO0+anSzhU84WCEUs9Pb1yrhI0kDI0VygLjUGZVLe4i/jL3rflRPwC0cR
 P7VZmiAWllvgZ3pk95Bd/EwTxfmTDTPz8Rc7v70JWU6CIizW1SZz0hUJhCxvGPzFdIYcNHDU=
X-Gm-Gg: AZFdTZcRbNNEI+fJQcjUSCsfiSTxQxoAb7/kVO0GutKIPfLBK2rrGKq6sMCm0Omq7yR
 bvD6SNhGnqf4WD7Hs42xcJTqf6xXB6uz9ma9Mi09FPYWPzdY9HnrI/Y4qdJdTMGWWr0bvhcJhgh
 q8j8y6IHpzH2+ubPjheRRtEpsjObSDb/fjKwtcuUGsXdzUNwaLy0rS6USgSw7cv22mle1VEBdpC
 kB++OXNq8MyIiYG6dias1wwE4P4wSSHFk7ZFZHpeaFg8wKqmcoiLAyLHvL0324b+N/sOy9Xb9Md
 NPSCuMpnSCMtRQ5eDKCMuKUOd17CSwOZmUiiHg7OSoxsB5XnjL90HwF9+zmVRClrf9hu0MLVcvd
 iBGGg3QulbTOuFoE337nHSgJJ3X/fF7oCM1+j0QOoBR/cvRaUHL8Mto/aJwzjGWVxTOgdL+NHoj
 WHYMpxnGZkCQDtXkGygHE8WiqxZ7C0
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id
 98e67ed59e1d1-3b5e0651439mr8820448a91.65.1796619648227; 
 Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id
 98e67ed59e1d1-3b5e0651439mr8820400a91.65.1796619647673; 
 Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6321a2ffdsm5306576a91.0.2026.12.06.21.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/8] drm/msm/hdmi: Add Eliza HDMI and HDMI PHY
Date: Mon, 07 Dec 2026 06:00:17 +0100
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Pyw6CMBBFf4V07RBaxRJX/odxUeggYyxIpxAf8
 d9tIe7cTHKSe+/JvAWjJ2RxyN7C40xMQx9BbTLRdKa/IJCNLFSh9kWldmC9A8cOOusI8EYvA/X
 WmrJtS12VUsTi3WNLj2X0dF6Zp/qKTUhLKdERh8E/F+ssU+4nqP4JZgkF7HW12yqtLUp9HJjzc
 TK3ZnAuj0ecP6vI4zjFJ8JqF7VhhBSicMh6fARIHqkKGRufLywwqCb+AAAA
X-Change-ID: 20260824-drm-msm-hdmi-eliza-b3da5ff57851
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2922;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8ublTxAyuzLXrbLWX31Jfvm2kjhlCfDdkGvKuGfi6w8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1ojlWPztgYdz+lSumZBr8gChC7KUqHAdLxv
 qj7IHn66+yJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aAAKCRDBN2bmhouD
 1xOLD/4hjcJIIb9W+UgdRkgrRMSQ16OCmEJXP5TJYMnEXYjZN6xhZOiv3fX5gL2K5ztzLaxm5Gb
 OAxw9Bp9V6Uu76oK06CMpxUUwg0QRvPkPTx4ORoI94s/rLWl1U5vFJjlug8mzth5t5BDwAHtbof
 tcx5MLZ9m8RZ859tlC0862yaIdBLzH+jWsVY3jIBZy1WLLh1vDEbVv4bX3QOVDemFrmdHEMOHFy
 WR4saWJ4Q2iuZ41JpYInxndk1JtVDJPpZKJWrdSMXbzZta3c+FvzrSQ97yBNILznJYp43f64URN
 gpfMT4aMGaYGyvWjkWy2tGhDh6Zm9GEgpUv4QFqSLyUy7uRuRdmucnOD7jp759yTZtW45BDWCdJ
 GC7477I17dn7FhXYR5fd79ZnJQsOmrmjm+ZVoT02IVJykQzNU/A9TRZO6IBVjppOsnqDJZnhgGZ
 uX+qED7z7KL4jI/6QdDB9AgDmZQBznrjfMB/bjAV5YHHKHen3p+eFKcoOEW4hDibGzftK+lAxvK
 ZUj6bNJai/fp9TCS1vkT/bkHJy5gVqIyYS+Z8cRlLzqjwGNh07gE819qDIhO7mqfuknNHau2AeY
 TEXTMHyBGazqIXGY+Z54gRWXQ2Z2vCWBsSHgURx4u1XKeMFIS1AJV9RtlM5xBCueMXTdJ9NzOpT
 shtFHB6v13/OxjQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX01L9nitBLkI7
 JwLH7G/5wQgWNCrhGTmS32ww6jTNpDAHkDo3XWhuAikSzY7lspK67soWPnr6cAmpiQL+UAbi+OH
 LT8X/rwG5whxl+7aYGuzj1gCqnCm6Ww=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2F9TvbxiLr9xKynHWmIA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: MOux14abGfVDijwSj2kyZFfdTWVwwhqG
X-Proofpoint-ORIG-GUID: MOux14abGfVDijwSj2kyZFfdTWVwwhqG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4DxC1JWMnN3P
 z7J+BQ5BHl98PflNtCRtINGXIq4LHmeXBedc7D4Ayzx21WNzZu6azhS4M/fbb/c04VmizXvabHE
 HhPj29anNUSWdZDkGcC2Il04QuSF3ur+iMcCfPu4ka9pCESy9dmJc/BMXGNkmFifjrIgF2cO1t9
 h2WoaWMUFBUHf1B4/FT+ttIRP2Vgmml/Kt9rM+CVnyJnG+wTF5kaTlFo8dyrXxzjji7zhAAtqSh
 Qp903iw5K609QSr+1Bd83/URs4Og6k87hHGlffpMpE/iJPxneb9bBAxosbgkXE9Eye88zqq9oHD
 1lFYYabeyFj3bTP3ImjTxiMPCUk+X95Bk1y83QVj4HjOU5hhC9ZvMmgqtWNRzlUG20yAjBrxAWg
 YiEWC7DH7zEuIiyL3fnVaJunTPe81Yq44wQPYniQ88QlVf9fWrDDuaffOQGXLg8WW5ug/JafRWF
 mH+FDVuPc9b3K7F0vzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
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

Changes in v2:
- Drop applied patches
- DT bindings: correct compatible in allOf (doubled vendor prefix)
- DT bindings: re-order properties, use generic node name for phy
- Implement review:
  - Handle runtime PM resume and enable failures, as well clock prepare failures
  - dev_pm_opp_set_opp(NULL) when unpreparing the display
  - Implement Sashiko review (see:
    https://lore.kernel.org/all/20260828141923.8E5F81F00A3A@smtp.kernel.org/)
- Handle different TMDS clock rates, including not-perfectly rounded
  174499999 Hz
- Several Snps phy driver changes after more debugging, including
  implementing proper recalc_rate() callback for PLL

- Link to v1: https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com

Best regards,
Krzysztof

---
Krzysztof Kozlowski (8):
      dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
      dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY
      drm/msm/hdmi: Split PHY init from power up
      drm/msm/hdmi: Add support for PM OPP table
      drm/msm/hdmi: Add HDMI for Eliza SoC
      drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
      arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
      arm64: dts: qcom: eliza-evk: Add native HDMI

 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 +-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      |  96 ++-
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          |  71 ++
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            | 103 +++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  94 ++-
 drivers/gpu/drm/msm/Makefile                       |   1 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |   8 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  15 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  44 ++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  27 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 149 ++++-
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  28 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c          | 740 +++++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +
 drivers/gpu/drm/msm/registers/display/hdmi.xml     | 140 ++++
 22 files changed, 1570 insertions(+), 29 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260824-drm-msm-hdmi-eliza-b3da5ff57851

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

