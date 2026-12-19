Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38F9606A33D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CssqdbBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjNHYgWw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 427B910E66B;
	Sat, 19 Dec 2026 11:13:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA0A310E11B
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:04 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6u5oa3612657
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=jrpghuRHpLFGAEjuRWRV5f
 kCEbsFrefWlgjOLUHhWd0=; b=CssqdbBHS3wptOd33XgpQ2yHsLFbZXD0XP2FR9
 sNYjEIrBSUjtouZ23jBqYDa4cvD/oBbRDtPGIN+s71DQ0f4sVKqUbrxgIvVkSqy1
 ISjbi3eQF05WLxnuAtADkWkQgKChU44avUneqWL/Bmh5GAGRx0WXiGYn0kCPVZld
 oTSuLSlOS7giu6EyNSS9EzZD9hT4SajQzf9tsmgiREXpgYlQQ5fnRg/9Bh9GFfyw
 YUrDF5dEzMyrivzlX3PtyuObsuGqol7VWKZd6FblXEM4+d2DWYfxg21XCDO9xeKW
 cPTGySvCsaqgnzhBvi8ckCHvUzBWtjzMCtnb/u54oGVjgatg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8gr6e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9496ff065bcso441333285a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797678783; x=1798283583;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
 b=JjNHYgWwwtFptypa+hRM8bndjHWlw0xpDID1fl4ZPjnXXNI95NpxQvtdnS7gmskH8X
 fqO3etL3azh1riMtJfzL16Qn+BI95sN0HHGwdchZHYXxTMBMj0MPsr+/6eYu0BMayVxO
 0qw71lxcCPc267xo8ttepLnKEwSgn1m9APvpciyR5a+bbDdwXRxvvr4bTyJn2TjIpCrz
 q/Zrctrz9XCgZt3uAE0Idk4N3Qoa0zAaPHl4CNwsQF3y6t97DxuMXxU8zYa196zUycgA
 aM34VdXHqu0fc9axYNffmnZ6KE/0zRPQwFuBMAE332o5GpAsv7kD+GYGwqzFTC4Bn3No
 TEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797678783; x=1798283583;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
 b=OrKj/O64vipgCPuvha6yGSW0Bt72qKe2mYpkqcLk0VPKVhDjdvakGL4KIwbs9gpO2F
 wYU+dlCv9fuOUsT2XHXx4QPQ49HsfeU/j6bKt0b/T5lw8FXbaEHO7qpTcxcqkFkTuY9U
 bWT/GdKULWK2+ybfXZxFhjZJixrZSo7QfzUbOWS6JSeETvsPDBv5meGGOzL1i4nYJ0I9
 e34t8R/xoZ+bTlLZYRhthpTUGJ3cDc5gOd+eoO136hfL3jx7lje2PcdHJomcSHKOCnsS
 ZhPHvXQHYf9bS0uL1rQk6hxg6qm3j5n/jBTYFCg21TuxbsykgbYyInvFfNpw/5Yej1rI
 DqBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHggSQzhnIS2ZmQM5HSfkVEFvfFHsjwCaqyX4MXm3EJRyEzv+CMpkN7zGVezJnyqTY/f0Mr0iLGCiY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF0tiat4IXi4/3AxIPOGKpvD5LckQO9gDJ/Z0+lzaL55q4WWbD0
 QOPyWppRPYDe0tZgnQN4lhTU8sXFJN6+IwI562WGDLQttjE65kL69h2ED5EBRdHwwmG82xd+M7E
 eKtU3p6oAuQq7FVo3joYa1c3V4uCKCEjsrzLrZ2Gz71WaeP42yFJTOcs2TEbfwJP5H2sXz50=
X-Gm-Gg: AZFdTZdUSegY+/xKR2zoxvArgUOUJcvX9l56yTVNg89XDV8cKi9rFsotaBlE5qbE6KD
 T8NopN81cZtVtJRZK8aj5iXl974/vpoTEaGhf2xaK91e16zRYAdS0FQS5/s2JCZehbFco+OSUjf
 aLztwjP22LytcBP6iHNbBPeBi9YpBKPyMBasrnrH5g6V/B2eYi/pMzlLZJx7iPCbsrG40NMfSoW
 ULQSyPFHwtmev0mdJ5YGYEcL62YDsyH5A+WEf8OQfOB4NVRZs5gAL/Hq5a9Abjo6Xzc9zmmS56a
 kVTISsSY1ywJ3XGYb/VKl/MKIIKylZ2sr4bXWmZN3cT/NT6kQeAbbJsN2GkVxCsY6RJxJ9xbKwD
 Q4p/jzOL2A4IbCflBLVkskVZkmbMhgQy7FbX8up2ESOLkvqFrEUnyc3SsqsvI6X5Qie0ZJL/qus
 5BghKMWfypS7yhw4CD7tOoUpbDYA45j0TbfpgudA05/Ce96HestSWj/jF1YrSlEMi5Bzf1NFQt
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id
 af79cd13be357-951d99b0babmr233063285a.10.1797678782995; 
 Sat, 19 Dec 2026 03:13:02 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id
 af79cd13be357-951d99b0babmr233058885a.10.1797678782432; 
 Sat, 19 Dec 2026 03:13:02 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:13:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 0/6] arm64: qcom: enable display card support on SM8150 HDK
Date: Sat, 19 Dec 2026 13:12:56 +0200
Message-Id: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALhmJmsC/3XPTW7DIBAF4KtYrEvE8GfIKveousB4aKjiOAHbS
 hT57sFOpHbhbpCeNHzz5kEypoiZ7KsHSTjFHPtzCfKjIv7ozt9IY1sy4YxrYCBp7gwoRtuYLyd
 3p96llqIUiKphxmsg5eclYYi3Vf38euU8Nj/oh4V6TyS8jmXd8BojjctIfd91cdhXtTa2gM7Ug
 DYoo31goIOsFZg6CCcgaKmaliz6MeahT/f1hAlW7N1WbbadgDKqPEjLjcfA7aHPeXcd3WlZvyv
 Pyk78L2W3KV6o0o4ppg0Gr/6hxC/Fod6mRKHA+nImBO4CblDzPD8B89tIC7EBAAA=
X-Change-ID: 20261014-sm8150-display-card-e43ee5b08c61
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3201;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+f2cymKOvt446m7tAqlX/gp3Zv0zeOfkNhJnVcl4PrY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma5A24QBQsCxfLJTtaOlAO38X52A7GO305mz
 wBKFUAiGEWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuQAKCRCLPIo+Aiko
 1XYQB/wPkRjEEaF31E+SF1GjM1ii26isRwxol9W59MboME0Ht8V0X4+FNsv+EKpgYOl3jTqU1Jk
 7Xzxy/GnBLFFYnlHBz/LIH7sCXk7b3XfdJXh/Qz0cAGPyaBunLvAmcHX42i0BhCUps8biKVU3x9
 BfxEHY3/la5Gnj9uBFxIFnCkTSE1rNL2/HfHLTZ3I/gEKS37TtVb8GGHaSl7TWi6o4vdhxhqn6P
 XLTSak+9cq1cQZFes8mAjMsuBEM5ve/baALXvLOfhgmdNSSgJtphVyPmQilejC+muz1fcuCMDyn
 Y53LOf0caFCXWnZkeiEkUoCVaLcnMCt6RVTo7wG4ZbW11Fub
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: Dd8kZBfPYvqtJjxXDzPdnLEhx9RcM3tm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzNF5JkWa04RZ
 SN7dJ4OVEDa2cI9RV3d6hz5VMb60U8aIO8upq2ahRMAiubNcPPKAlFZrg18V5zk7PYtPi9DVyyr
 rraJrGG1c0tsoEN+C5omsWDAK/oRoA0=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b2666bf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=bhf0sn73Kcn6o7N_j20A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: Dd8kZBfPYvqtJjxXDzPdnLEhx9RcM3tm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX1Czwrh9x5fE3
 2jk3m9vic9xuxQtptm4vi9n7vt9Gy0wzi0HcQ9OLQ2K4PBdPiNiUE33HRu2Q9BrXOs631g1ODiL
 ju5leWIzDyH7Bm2sR3dcWbXXBDqbD5FQVu6FvaVe6XziA6Z90uU8sjgj4+zBDKsALAIsIo330CO
 jkqiAvFmxAwUdgWeCVcpU2lGuEyNNmHY5RfD3+QaWgkmMKZ4jr5DRgsFDHdURVF2s/hTLzJRytP
 Z1kKN0y3ucIgS/NW7TLZNBvJcGF2Kt/MbZ5+EYVufLTguW/IPUrQ/3Vxs5EJvr+5S4ANyLqyM00
 whhsISGEHShw0kSOiLrYHKZi9Kfq/5PDvCOLZqnOenh1FBHrRd/MMUlC94fEuAhSTAiftBcj0Mk
 gEwmv+LMpSHAnDxdiqBY5oewObkupATfG6zmNM4/uuxPEZWJ8km/51J4JTZMQLhcB0oZ4tSd3w6
 PfwzI9Hd1SW+244/ccw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Qualcomm SM8150 HDK can be equipped with an optional display card
having the same panel as the display card for SDM845 HDK, supported by
the NT36850 driver now in linux-next. Enable display card support on
this HDK.

The patches go through different trees:
- the WLED fix through the backlight tree;
- the MFD binding references the LCDB schema applied to the regulator
  tree (487f55870c60 in linux-next). It can either go through the
  regulator tree with the MFD maintainer's ack, or through the MFD tree
  once the LCDB binding is in v7.5-rc1;
- the DTS patches through the Qualcomm tree, the PM8150L one after the
  LCDB binding has landed. The FSA4480 address fix is independent.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- WLED: read the brightness before the WLED5 setup, dropped Konrad's
  Reviewed-by as the patch changed (Sashiko)
- Dropped the LCDB short-circuit fix from the series, it is posted
  separately (Mark)
- Link to v3: https://patch.msgid.link/20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com

Changes in v3:
- Rebased on next-20261216, dropped LCDB binding and driver patches,
  applied to the regulator tree.
- Fixed WLED5 string detection leaving the module lit at probe (Sashiko)
- Dropped stale review tags from the WLED patch (Konrad)
- Added fix for the LCDB short-circuit restart window and count
  (Konrad, Sashiko)
- Described the merge path of the MFD binding and DTS (Krzysztof)
- Link to v2: https://patch.msgid.link/20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com

Changes in v2:
- Dropped WLED patch, duplicating one of the applied patches (Konrad)
- Rework the WLED auto-calibration patch, also dropping the reviews.
- Tighten voltages in LCDB example (Konrad) and in the DTSO.
- Renamed the node to regulator@ (Krzysztof)
- In LCDB driver, fixed handling of pull-down on disable, fixed caching
  of the state, added REGULATOR_EVENT_FAIL and fixesd short-circuit
  recovery (Sashiko)
- Link to v1: https://patch.msgid.link/20261015-sm8150-display-card-v1-0-5c14928cef29@oss.qualcomm.com

---
Dmitry Baryshkov (6):
      backlight: qcom-wled: fix string detection brightness on WLED5
      dt-bindings: mfd: qcom,spmi-pmic: add LCDB
      arm64: dts: qcom: pm8150l: add LCDB regulators
      arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
      arm64: dts: qcom: sm8150: add MDSS reset
      arm64: dts: qcom: sm8150-hdk: add display card overlay

 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 arch/arm64/boot/dts/qcom/pm8150l.dtsi              |  14 +++
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts            |   4 +-
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |   1 +
 drivers/video/backlight/qcom-wled.c                |  65 ++++++------
 7 files changed, 170 insertions(+), 35 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261014-sm8150-display-card-e43ee5b08c61

Best regards,
--  
With best wishes
Dmitry

