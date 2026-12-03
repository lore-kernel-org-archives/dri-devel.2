Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EBD606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prrFzaJo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L2EiYLLf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34F2C10E38B;
	Thu,  3 Dec 2026 10:36:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 295F1112780
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:36:40 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGRLQ2692217
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 10:36:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=zDgV27fnK1GLm+iaP3KMyA
 QERPkwd25dNyMUgrpVQMk=; b=prrFzaJoqlBq28p9yW8ebRhsVD0d1iqcG8Uyxd
 ehCPpI5MYo1i/MxY6SwSVZOA3KcoYv8hEkycyu6mjpgnUCLl/PItaNbzrIc3O2hb
 +WDo6SaHpAaTiKWBoBCnW+LYe6hOnUYaFlTrDj96afhgvqQZVno53H2UEIA/33mG
 FeqiLr2dEf/wfy9TKfAesNDfUvtEFZeh0DqUGLB9punNsNrDniCgrpiYxKlMf+I/
 jY6SyYn43ZDuOm8ulwtDPIO3oE2eIk4qy0dUFGhcdHWYupvDJyzMLemBJIdpUiMn
 mbTLRYYDO6J/T/FLGiKeaUKRzYbMhoLTAhWiSEo+Yy8G/msw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9anr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:36:39 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-89f84753b43so11337901b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796294199; x=1796898999;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
 b=L2EiYLLfgAvNwOTMGw5oEOaINpFVByDLHmz3PzhZ+PkznNaDcuTKu44ruiO3w3JvnG
 XkSxRi7CHwHspxiTfD114C+IYv7MnFdvbK8eJWckJD/LLf6zZHlIsfuHUEjsvhmrFYry
 9KgSNE/D5GiyoNjg4yRwZZRLT3GO4s1gRJDVG7mQ7b1HMrPAVLgXnNHsK5upQx53Hu2r
 TSNyeTZJNhuHi+0ZH9OaeaRO5gRKU6lkandj54i4WqEtZjpdsuoZiwFRAtOjy+KoV3jM
 CO//9+vtbKyBMHgQ4lLTPh//4DTTE+cD8cEEnt2xtWh7xhZG0k9FFL+R8V/WsOAL3O1V
 MzMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294199; x=1796898999;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
 b=JdZ3Co+2wXtNFuzcst8Dpp/gTeUcT0E3G01NjRQmbQBLY7ydjfA/yU3PNeo+YNMJ3e
 jW7gb6Z80lyau13bPH5kvnkIGOje8XGW4SqzEPRI/RXl1vrioW5tq9wfXOKzLa4kB3Hy
 Z9eJB0U8km+f+g1HGMNt6/AZ5+Eaf9s/l9Qzo4LhvUfk37mib7Lb6AJORfqeJC5caogE
 0bMulAcZaxP8YvrPDfxY+Ekn58mYaA70zl153GhMP1qa+hPyJfrsBZ0g0xd+QqW72Z7x
 wQY2I6LApiKbEgbdFC59psQxC0SkvPaJbEDqyShgkiESfbmcNsRWEOYZt1VzYR7gYpLK
 2R0g==
X-Forwarded-Encrypted: i=1;
 AL+hErEtzi/5DByAh1Z4Ana5AqZsAmR/8srVr7zZNSwVt7aF+J7vVRPo8eLptWLiq+XipSz5ZogQEHx/0Sw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+tJBAl8ZnptqE5cszp0LtlrtB0r8UDBdjj0SBp0dOXM6VUEVhH
 mAaMjdFIg6BtB8aSKMs/0/94Ra26MS4ooAtWnz3SF4fcT09KhUGOqs0kitEfLkxC/zoy+Q9TAS3
 V/HIFc7CYJ17amzJbBRPS4+HGEOGINX+v7ncVjmbMFUaydzwHZt63kP5LoK0SeYvBXbWYczE=
X-Gm-Gg: AZFdTZctCbgnOMnjwIJd+4h2F4NjVaaFkl1MvoYLKgpzdw5Jc7LCFjN5zemTjHVQbN+
 hyXjCLsL0HQqNWckTXseHWFX+Z6d7pDxJZBfTFwJwZlJVWnhmfYaemj1JIikVzAvf5GnZmQPbni
 kd+8kdcr3gvmd11JtMs7S91YkUpoNIY7H/D6j/dFdx3THebWaatWTvGN8Av+cCtupyeh85l8AcD
 vTnK+EFD7mWEsWqch0F1NlFJ5D4LR7IxJogAMUuWIrN3HEFshzTuK+B0v2ljAnJNZPHEl2AI3+C
 YxlFk0wpxh2ZbmnvnfgL5C9HPK3Z/BjNIpkDU6esqr/Fuo32gHk+rRXBquS6yL9VdLsMhD0uXkv
 Yax+n6TEHr1QE+uaOnZtSMSn3htdIdgfUQoGRYniTDVr7KQHeTknb/eJ1YPcohtRz5poTouyR1Q
 iC
X-Received: by 2002:a05:6a00:21c8:b0:89d:f19f:5dd1 with SMTP id
 d2e1a72fcca58-8c87c862aadmr41329036b3a.33.1796294198904; 
 Thu, 03 Dec 2026 02:36:38 -0800 (PST)
X-Received: by 2002:a05:6a00:21c8:b0:89d:f19f:5dd1 with SMTP id
 d2e1a72fcca58-8c87c862aadmr41328990b3a.33.1796294198403; 
 Thu, 03 Dec 2026 02:36:38 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:36:37 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v4 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Thu, 03 Dec 2026 16:06:10 +0530
Message-Id: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABpGEWsC/3XO3WoCMRAF4FeRXBvJTHZX4lXfo/QiPxNNqRubr
 KFF9t1NVlAEvRk4cOabubBMKVBmu9WFJSohhzjW0K1XzB70uCceXM0MBQ5CAfAxJsddKtxN3Al
 lELzcalKsbpwS+fC3aJ9ft5zP5pvs1IjWOIQ8xfS/nCvQeq/lAlxwwt6KrbQezPARc978nvWPj
 cfjpg7WDhS8EyAAnwmshEZtlPaq7xy+IeSDABieCdm+kE4aLwhtp14Q8zxfAX/4vPVFAQAA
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
 Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=4758;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=JHxLEeMzPYZwhRA+v30cMnW+hRQ2TVc7nv+BcqXs8G8=;
 b=JF6AGN5nvkWlI2FxYbye/QbY3q1yU5cXr3g3fWrWRMno7V0H7S1YFn+AVJmugitovPz5AwCoN
 2r/PR286I29APhi5GlRe5NsvkOSkp747FVXSghsZNl0NeSruWMNbbqm
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: P8yvT3fwh72abuaX9wDw5-qJToP_PGJw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX801xRcUSCUnJ
 fTmNdKaNyFDLFk60g6BtFRneIgfjB9ZU4b9TGWZBsamW8paTvJC0b68jOWfhVjiKEoBSjcaH88L
 8E8nJYepAh1M994vp8dRU7sfwEAfkJNtkzWmqDSNVUDuEysHT2Q3FJ9ygDYQPhOc0/+CqFSMI0q
 CppthuWld/mw/nZ1r8OhPa2mPmmWQT/eMITUMpn4a7sAP6SLc5YpTxWE2yh3NiXczNMrUsSwJ/c
 TTWr6O+JK07ZXd+CFfS/D+R8j8E6sprmKLNvQRk4y15zHKxzq2cn3nDI1X95OWaCgTp3kkH7qkT
 z5lXKNec9mjJgEXvBUQfhErfrM3PnWIDqxQlkSPh3xiIhB8iADZn8aDUlL99QjqcZDGaLKoHszZ
 Sna7OUjcPOSqMfuCe5m3zpIwznp2/KQatsJtn7BLYgIrPm6H5RjOx4jq8RsWmulvHM95CxMBgMk
 87V/NYPJgb5tNpQhwbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXz9BMYyozuvpQ
 s2KuM6LGUxvctB4md/3e3QuL0VZxIP2xoWoerX0X6JnY9hwabj8yRmgs9+wAo8eBbPdTvwmpPei
 xMuIH2jUQecgRoFpKrPshSDDNXni9TQ=
X-Proofpoint-GUID: P8yvT3fwh72abuaX9wDw5-qJToP_PGJw
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b114637 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=VLagYuF82rudLD4T15cA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
      drm/msm/dpu: Add missing INTF_9/INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 403 +++++++++++++++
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
 drivers/phy/qualcomm/phy-qcom-edp.c                | 376 +++++++++++++-
 14 files changed, 1338 insertions(+), 19 deletions(-)
---
base-commit: 693de981a44b0e7e3b6a73f0b0bcbae9c8d068e6
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

