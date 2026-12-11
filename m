Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25627606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BOdzNqnp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rl+tBcM9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8990B10E093;
	Fri, 11 Dec 2026 10:54:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFD1110E093
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:04 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8qGEj3115512
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=LYn26pSQcAX2GZlcJnbE+r
 fBfcltQFZjgEFfTnGGk4U=; b=BOdzNqnp0PQgxnvyZHEv50WiN2fzagc1/wLO7q
 S3V6wUpoUJFm0YIv1Evma55b8cnb+x824y31KR4a9Rcr+o/S6ZWVR/y4WHHy3b0F
 AjA96eU+ebRal8THfxD9qTVM04CQPehR4d9RgfqSHkz+QR27x+5oY3fe/E0lEEH+
 QSe7jPv2lNy9I7LDtEiQpBAvSKNlWJ/cpvFrurV8jpCn1WD29vy7S6P2v/o0k5ml
 S5pppo5FCyhD5z/P6HbdHWR23OQbNM7GkkgEmEQFGp0FxJMUPlfbqe/ACNQZgGT6
 aW7hhbMqhu9vumhMvUVzjOEtx4YSS2mK0H0OV4nfJ1nG5U1w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjpc1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f05c68629cso8019925ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986443; x=1797591243;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
 b=Rl+tBcM9fSMqNiysG+QddcIloRm6wv99GDVrWlB7Hi1GGa3Oz0ImtZqOOz3AVDHltQ
 euLRPZiRP/lVuZ02BHLghztWHHW46lHQSnUMHeDDwvXbRUknkj9X2RQN4/jJfRFLmA0E
 Qqe/zy8zaqtjhjpf7CtzTv+5v1tiVaxJDKAHWKGiFb8QnEQCvccYOHCm4Ji+4qdsfKwI
 uWbPPyxohkttTdfSxWZ9hnvo0GaxnuYPs8D5Z46CAfOCZQ8AL41TdQvriWAYqE8UcVKM
 NDFEaVxCRg1VsZIRxvs0/3moNk0NVchxdBNH4doU9dMpRLA2tH58QtdlZb1qmo1mBVMe
 e3NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986443; x=1797591243;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
 b=YsiTHuZOZdzfW91RVoEEoMeN/aErtUbOKF0yUd4CC6EgCH2q6w4FiP/LH5LlE/XLFp
 hMJZ6Jjfv9cr5r9/iugg1B6Peeh3YxkkOrrbAccVHFGd7C8jDhfhe1HGY+klVuzgKoqz
 iWahRjqv8cDoy5rg9u3CQ49S1e04gnky66EB71Sw7S/FdFlWwrVfhwBSrOLGSCXi5e8E
 5NbYegKcC5VBVSzScL4q0ZTs1ZtyxY2GOcKoM/7eijNE13GVTlDGzRPvdJ1jlHL4Hkgd
 Yb2EcE3ycDabCbQzky1KyjRdWOGNKqgqzhAdL4hkOWTla43GjtWeZQM9BoUum1FWpAJ6
 cIeA==
X-Forwarded-Encrypted: i=1;
 AL+hErFfnmEd5276Yis1isKN1pZVTTum2/kUYv0TdzslhlV3LB0S9S7zaOughoj2/SXXwenycm9/3tRHuvs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEhoh73P5tXRa/wy7s999/sbgAhzHGCdOkMmTwuoma1f1cuTl7
 ImeK/iTm/fiR5JeQcGHfciUCqM2ApaFKeN0+EI8hidJN0Kt+hiU0MD+UkACVCHqO+WxYxDHOxkA
 9lv8WNK4j47NHtoa76utj2PI+iIvtgB+XmodUFsxpV9fStqU6iYUI9oDwJsDraeDi7b0Rjhs=
X-Gm-Gg: AZFdTZcJ2tNCYCPbYZoAOU2xi5sg2yDq/TVt4I47+IOqGSHnk3xi7C3NKR+UJGm4TiL
 6xVJ45m+BuSEOtOpbFZ9iGzcX4AKr7McSWq/a1Ofu9X2zgun+aVqYd8GW1cPSnHi4azlMQblmYs
 O3K9Gh+kmr15ohhjTJyDiK6AlusL/i79hFs781LAOEL71OgKE1naqVoJADwgTPwUbfyUCOA6FUk
 n0PV833ygm78ux/YKL5ZvE/TZSGzpN/jBtz8DSjpAZ640xWuilJayxtkQZWltYKleHXHE3gIUWa
 dpZuPeN2G6zGz5XyXeIzCjcbZtdkz/HCklCnKGXhzE/LYrOZOEsTsrBkIj2JSAZxuv8wEyRtTOG
 RlZr7SNfLvE29w2BWYHtg0/8/sboAGbAp5g5TDyBo0W+fZXCeUvz6keRGS2Cryq+izd7CgnZ/Me
 0=
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id
 98e67ed59e1d1-3b8ba83878bmr1746898a91.33.1796986442791; 
 Fri, 11 Dec 2026 02:54:02 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id
 98e67ed59e1d1-3b8ba83878bmr1746889a91.33.1796986442318; 
 Fri, 11 Dec 2026 02:54:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.53.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:54:01 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v5 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 11 Dec 2026 16:23:44 +0530
Message-Id: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADnWG2sC/3XOy2oDMQwF0F8JXtfBkucRd9X/KF34IScOzbi1J
 6YlzL/XTiFhINkILkhH98IypUCZvW4uLFEJOcSphv5lw+xBT3viwdXMUOAgFACfYnLcpcLdzJ1
 QBsHLUZNi9eIrkQ8/V+394z/nszmSnRvRNg4hzzH9Xt8VaHuP5QJccMLeilFaD2Z4izlvv8/60
 8bTaVsHaw8K3ggQgGsCK6FRG6W96juHTwh5JwCGNSFbC+mk8YLQduoJ0d0JFHJNdK3FTimHUns
 x6gfEsix/6mVCJYgBAAA=
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=5394;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=+QkJOgKD3F5a3sWWOd2JpQ3Gm8YfqWEdYFf1ymVMjuA=;
 b=Gn9BC1FDZPz/JTQGJsM07A9NC7yPTlWptMBWExW/3ODcqsDeWl/XJGGM2VmEeibT2Sjr8ROxF
 e3ShYaMwmItB67sSby8Ce6YohSrj248KVdkjl+WYzhiTQJXR20iAlQk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX2m8Nw1DK9AAD
 Jh6FN2DHG+rq8j/K7H+gHTZid12PqOPXWjQy1XOeWwIJQ2SDPM8L57oYKXDXF4ZEta6AgHgEw0M
 gZ0CYT/PLk+xZOiCgCWkgzGqiORIMEfKAV85qgIRvOzp5+AJePgT5oPALRpLsnB6Uj3xIEcmXUP
 ouQrGY60JFgWyYmTUHMikt8PGJL9R9Fga3o70BNSjoNjD1yyqNKfIwkEucgloDorU/TZrOArHhU
 WrhLGf2wWFVKiLGBZH/oFeOLN6fxeXqAHwkukeTe8f3QIEqD+h7FMqPWxkNrsgp407yq/m2iEHL
 dZizhx6qXiTlagJTu6XBtHy/4SmRtho2KSb0IFp4y3JkA73pZ5x46ITbxQmsaWOEzRFkPbT0ZT4
 G1j9RHX4UVdKxu8hxsQJeigVoVtkYd7gRk+rJmsDO0dHn8RpuhTWmpwrjLcFPwJlJ4/sLI5yjLi
 FZKG/bgXbqxw/wwH4DA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX7PzDA8L9vQv3
 NkbCwoAVxDRlIJmRdquUHhuJUMsF3KX6FEdCRCyX/FDkd3Ouj75XhgeaifyDdTE0Kdn3ka5Hrj9
 kDuQmD2QXSrUPO9++EnrVaUcgy5hDWI=
X-Proofpoint-ORIG-GUID: K2Ay4NSpoxLo_6bnF_RnOQQ9oNt6HZ2w
X-Proofpoint-GUID: K2Ay4NSpoxLo_6bnF_RnOQQ9oNt6HZ2w
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd64b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v5:
- Addressed and fixed all the sashiko comments. 
- Sort the msm_dp_desc_sa8775p table as per IO address.
- Fix Nord DPU IRQ mapping by correcting WB_1 done bit and remapping INTF_6-10 underrun/vsync
interrupts to their hardware-accurate indices.
- Update Nord DCC calibration to correctly handle 1-lane mode.
- Use the existing function definition instead of adding new one for Nord.
  - qcom_edp_phy_com_resetsm_cntrl_nord => qcom_edp_phy_com_resetsm_cntrl_v6
  - edp_phy_vco_div_cfg_nord => edp_phy_vco_div_cfg_v8
- Link to v4: https://patch.msgid.link/20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com

Changes in v4:
- Add Nord DCC calibration. 
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as 
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry) 
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1. 
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add INTF_9 and INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 409 ++++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 386 ++++++++++++++-
 14 files changed, 1352 insertions(+), 21 deletions(-)
---
base-commit: 693de981a44b0e7e3b6a73f0b0bcbae9c8d068e6
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

