Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE35E606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G/ocwVNu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R7qDT3J/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B47D112EE5;
	Thu, 17 Dec 2026 10:09:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4653C112EE6
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:13 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH9AMtb1013554
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=ae7QDcCHv59Ua7i0FlYH44
 HylvidBEtT9LAkwIdiZ8A=; b=G/ocwVNuVhQYsqAoD4PcYk7zGJOb86bqIedLyI
 mQZkATKug7RjCFmUg+VLydQA3WQSVMC0KxZxT6dLFzyZJY3IVS+dTVpWrlAW2qVe
 iEqyh1z+BR+YJ16Eip6wrklYzJAoRW4aeE9fYB4YUJgCU8afEBloT8ERP1HW44Qo
 IIObSZb2Bp7Mf7tV/8h0f7QTsAdm2LcOz7SPu5EzfYk6dTSTY87m2fUilxA3gHZN
 DBT3R+BCspMQU0r9C5gXvBG1cj0Q/4bt0UKpLrZ1MySv9cGr6lF6hzCTJOJVODVO
 kxjIdk3+Dl2RrmIMWbT1ERAUGq2hVp/b+0UnXxi35qOn/BtA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7ka-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-948d83322f6so104930585a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502152; x=1798106952;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ae7QDcCHv59Ua7i0FlYH44HylvidBEtT9LAkwIdiZ8A=;
 b=R7qDT3J/QcMGY1IjGD+qeANfiWiB5PwCtTLAAaam7SPeEaa6UB1sNlVa6zZF4WPEsO
 27M95I8Abkai5A66zWTFZCAeBO1i/TRfaDst9NaF7M9CrrdgoWHPU5rtex5WAanGkxi9
 W6wLjqkf7wvFT5njp70EhTMPzXhxqSvtRQk+AJmd0vjIZiVjIlYsYuBZhrWT6PTsKkgq
 ildLA47BbNViKOzLAizP3Ff7QccQAVybQAEyHn+QmrRxFg5m82wmVtv51UkznP8sUz/+
 9Dsz5jcZtwVq+8wTvzJDzAbEjQbPaIA8+iPhBaj2jiUzWHLx3VvOczcyL1e5x+UcchY7
 ADvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502152; x=1798106952;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ae7QDcCHv59Ua7i0FlYH44HylvidBEtT9LAkwIdiZ8A=;
 b=rrw2U37ezGvw4G5YXURIk6OQaVFVmFTouN9xrqwVQ9WmuACaQVu0aXE+cRRm8i0VIk
 RTAocBijvGStU++LT04WB6D3P63Pc+V8XuW4vv7FhwazF+sY/GYm89r7PmuA5O9Gtoi7
 w64bXs6wbHsdcWB5D++rpyjB7GvR1F3F8YkbgL2m1+y1ng4vrzFypgcj7Kw5SGsWUUn2
 LiGDHpmhFxc75WYVrRCTKFsAfG+9AinOs5JU9Tq6ZNYko9ZuD/ImpKaB3G+2LyjiCu7S
 usKnteSTucU6ooiTBcNpeUpt4eXDsksbCu1jdRAjnJnr6m7IvlX3CM8ywllkndQBNQq4
 RyDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFww8psL+UbcKGxyF9JGHZkxO81hUoGRZqDOJ2C+RAfErH1Iuh47/28wNcZBubMWik6xAOvQ7I5a0U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFGdPfNDkp0bAWQOgxle+8hDDItF003TWXTOUf/NFRTC5DMkThk
 38ZNKbMgQufSyY+ca6n1sMzDMnK8oBGCoFGtLOYMXi2stKbOI741I/UpkiIe8vEmUhLgQeYv2T7
 APXYUaqvtSN0i/b05wMdpm7WZJqtbWGAuUlLkh096cUVAGH0XrY7OPN4F+7z2Waxbmq1XVCx37a
 NKlN4=
X-Gm-Gg: AZFdTZcCjc/jvtcFhS53BMOLUtpIgSFEyW3I0j/eciDrelRZaD1GuiEhQq1fb0E5IMN
 zrZyN8EyMOsq7GnbLpGpklU6zenUigzzWmrEwTwcI7VlRnJrglfZbnHpZvRy9HbgtQcICyO//qr
 DH5FSxeX8otBbVok2nX4MzZxeW2YahtEfCqv/ZYpclbIKoX84xEFCVBuXCKYQPeU3H3EzDTBxor
 2h0NIojjtb1D2rT21yQDxFk7+wW86ONiYbZJ5qt0ecDt186v+6mgze8MGKP8u4Gfay1FsG1JjHU
 TZ2EKRPIpi2wZboYPQ6AZOPzizVn4qNXNpqtVnbBZGIC5gaLLrcna9NzTFEZhiqIjy/6/O4ikae
 jLM5E4HSB5QWK33xCJJYBuBEhEyW1gDko1kehpTx3wWyPBqygi89Aq8UGa5ujHNsmOTrCBf9HmA
 w46YU1H/JGv78ui3M/9b+jo/fvKoVNVyTagcYjawPAwPHiNGF3topqzSMBqbwy7ExYs1nRYKJS
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id
 af79cd13be357-94f1326d6dcmr136326485a.59.1797502151589; 
 Thu, 17 Dec 2026 02:09:11 -0800 (PST)
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id
 af79cd13be357-94f1326d6dcmr136323085a.59.1797502151079; 
 Thu, 17 Dec 2026 02:09:11 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/7] arm64: qcom: enable display card support on SM8150 HDK
Date: Thu, 17 Dec 2026 12:08:56 +0200
Message-Id: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALm0I2sC/23PQW7DIBAF0KtYrEvEYMCQVe5RdYHx0FDFccLYV
 qPIdy92sujCG6QvDW/+PBlhTkjsWD1ZxjlRGq4l1B8VC2d//UaeupKZFNKAAMWpt6AF7xLdLv7
 Bg88dR1Uj6lbYYICVn7eMMf1u6ufXK9PU/mAYV+o9kfE+lXXja4y1npCHoe/TeKwaY10BvW0AX
 dTWhCjARNVosE2sfQ3RKN12bNXPicYhP7YTZtiwd1u923YGLrgOoJy0AaN0p4HocJ/8ZV1/KM/
 GzvI/5fYpWajSTmhhLMagd6hlWf4AxgcNFGYBAAA=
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3084;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CqHtzb9JC79KcP49aAfDFuJPztf0xNsnnOAgtS4wQus=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7S7CTTZkzbt50L3RGptUlUM5XS3gYqKnA3lL
 C7XwTKlq/2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0uwAKCRCLPIo+Aiko
 1WAWB/9JCSew+LIQKfJj7rJ0huc6yJTCOk/+vUPbzoWIaUXIf8u1SGUmBkW6sCTY7KOSnejabkK
 DRYRuhnrnOzZUbpbcbVXPB6f5n9BGpUYPYkXUB2PlxtSkhVxc/D9zqLGEiXLFOfNH8++l/Iq/d/
 LDae/C8xC8kmGTo3UXooyguwTGARNz+miWls5UzkcDgD4t5IoMCQfiqA1sQ6dsT1DBLXYXQwKT7
 VzubRPE8DoV/0Mst283dFHLcUA9q+HP8E5dCxkfe0wM34u3iTCSxOCSYnfv3Oyfj8vkbCazB+xS
 eaZBO1sLGhqY4cNdnXcLrZJ9fd3BWPKEY98M3638Z6oyXrl4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX4kiv+voS/hri
 9M0qMBflFU+J2VhxLw1xD1F+2/zaORs8c47CHlUeH+ffsXwo5G0O/rJQpCERV+BgEMSO030dkcT
 o0U59EufgNzffYiBJ3Ny3kyNu4aE+Rk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzcYhI9JvHvYz
 vVJMEdDDDFDAa/KP1zFHmBw5JbHLlHB6QqUd2ICFnYoqCt8R3YeXHQkeadjF2wSF1kAPg1lFZuJ
 yJ45yMgbMjfKC4CAibfS0ZmeaflkDAiiGih1OIet013/JiR6XttqwsjiZrVgprpoQyhYfLYLJC2
 duVen93xXq/RXePyVqzeoJdBZDhE0o5XppVmDZxMVtX37KbhdZuTRvNFLatHThChPh+M5IZoSjM
 TzWT+ms8CbNJp9D2iQx5etrODXmwigaE/txM7sPmSGRV1nErbcnRodoEE4lDclzeb3FWifj0RjT
 x4Ya1W3252ZN2bA+Lz+CJl2J8o1rIWEBKB4CriGOFk/mnvkrsWf/0T5x8IMmwfSH1eJ1OplVCsy
 tF3YIRlBGsCHKXSTiGlNSDTdx6+QOJsapUfdlUv1L6h0/IEC3rLoMbEyH95ouFuTyx8UEK955RM
 AY43tPdwrARX9mllLYg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4c8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=bhf0sn73Kcn6o7N_j20A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: v__CLUeZf3LCYMlIb0HswEIFtZcWRtQv
X-Proofpoint-ORIG-GUID: v__CLUeZf3LCYMlIb0HswEIFtZcWRtQv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040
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
- the LCDB fix on top of the LCDB driver already in the regulator tree;
- the MFD binding references the LCDB schema applied to the regulator
  tree (487f55870c60 in linux-next). It can either go through the
  regulator tree with the MFD maintainer's ack, or through the MFD tree
  once the LCDB binding is in v7.5-rc1;
- the DTS patches through the Qualcomm tree, the PM8150L one after the
  LCDB binding has landed. The FSA4480 address fix is independent.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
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
Dmitry Baryshkov (7):
      backlight: qcom-wled: fix string detection brightness on WLED5
      regulator: qcom-lcdb: limit short-circuit restarts to ten per second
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
 drivers/regulator/qcom-lcdb-regulator.c            |   4 +-
 drivers/video/backlight/qcom-wled.c                |  58 +++++------
 8 files changed, 165 insertions(+), 37 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261014-sm8150-display-card-e43ee5b08c61

Best regards,
--  
With best wishes
Dmitry

