Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C34606A696
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SyYNAo+y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LI+LnNuH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C12DC10F276;
	Fri, 18 Dec 2026 23:06:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0EAB10EB67
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:05 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJR6FP106560
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=; b=SyYNAo+yajiCPANb
 omieqsnCOPHGJdOIY16tFw3tEeQkAcJU8YYBGS4TZmTvMUm8yoRDXxehYtLyf5dH
 Vg3X0Hq1oauTNBPw/LyxdCQ9H8yO4r8BmPuFtY7DnX38sxgwISX34Wb1W57I6mVH
 ogOvb+PYp/c8hnnJ8JC3J4WQeC4L22kyTp7nTZF0dpJd9quQyu5RknXh9eeo1yri
 eDvKagw79/43DyzOlTBc9dGm1kbzA/L+hikdrr/Sc8WqWel9E5ncyxqKxhWzmQjH
 Sh+GHjP32Eei696c6W4/wsJ7GfoD5/aEuzM5/926Gv+czQlzgE1jyJiBbspELeen
 UR+aVQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjum1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a18b54d56bso396867241.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635164; x=1798239964;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
 b=LI+LnNuHuBOqKmG2TDlWrfrBrA2V0cKszObbb6sS3DJ6yqWxgW0N4Nc5bVDfmM8GCm
 raZGXm7Pvkde5pnDUVtmH9G7tTxlvfFENV9L7dQRQpPEqMAcaiwFJm2NHCf/RSl0h7Zx
 ld1/AIiCzIWjnULTmcJXJrINOIeIxO2PefUHZUP1odrUTrYGNprf9Qy9dYVjMuHDtKYC
 S+0G8Ub7uic1kQBe34q/Oz02jk+SgKdx6iQFW+eO3h9mzhr8cxd4VhUq3IyRLU1yknS2
 Qv8cEOrlQJzrPvsljnyGF7qpnl36hHkDUZC0WOnHAFnqpGBuWMXQOYo01+nOuOO/x7Hb
 Fv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635164; x=1798239964;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
 b=HIw4OhjpJ593CB5KkkTYqsD0JLqzH20RmPkpUk0y5u9kfJBL5gyy0iaSjXK7F2va//
 eG8SizHuVw/xhV/W71s7yyKW/Rh5wT1zvy7OWNLHdeb+WUMdKoVuCiXgu3HDZfUP2+FO
 QEu9OBCJYY600ODcTSjoqmL9aMwaRTaht0t4eGKJC6uGrspdJU9Yl8TQFMOXDeHdruzv
 CVVJPKqMkFlBugiCLAHSKf6uQMcS0kKc+A7iHCGeOo3aatwKqoMX3xyltbGsjf2kxWWi
 u5mLhl3A3lCH37AJEEbFf6pTMeEQcaz+Ce/Bo9lpeacUZ8R1Rrd9seAOkGtT7+jCUmdB
 JBOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMtjhsVJp6LgL1FqOZ7z5V0sW1U5QyN/tBUP4qgdWEyrFt+fx0Yqb7qiXPJ/5+/1bWb+FajovX9LY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEar3B3Ci85UdguOSUERYA6gOFhz6Li2MLQUQC2SqONJ9AXf1oZ
 I0blJ42mxViYtWdM3rSCLJf2pWXOXPQCkzabi9RC0j06a+znfnlRFv13mucmR8wpwNvIbGS0DcB
 GezfH3WRfOGJjlBcencWEdDAbLigKC13KRYSyhF01l2Ejz3ErcVrmSrOC77ixFuIof/C5p+4=
X-Gm-Gg: AZFdTZchb+pCILJ3ArR5C30ewrjjU4mhTT4bdpZTDCk6e/eM9/BbR2dncwhD3bwEnv6
 lYdDvHXjYTfDQZ2QkiMZ4Jtfdl4UkJmS21rgIbdhAr3j1Daf+FFv5y4CtyhuuxrZU1uM+zAz3zf
 rtFnhgw7GpwOb1ivxdKhJk//7MkJRnQ66uNgxm1rhX0EJq5nRBj5u4dgKwziRDFFbKw2CvJrXSQ
 e+pC93UOESDdFcKn7UV2ewaFFuKkXMcsc7lXHEs90aDmSDwvPzDZRWOgoFq16dS8k/GC7vmyCQ7
 ps/kdhpC+LmBKsg2sr94BsEDX1OGWl0UAx3EWIZ9t2HWPebWIXahmRTimPoE88a3og3Z2YbyUrq
 FQJu6fHrRQ+mmQB2Xtf8EyK+DGPMaLgrZwY/nhXrkZpzjdLFHuyWZQUsgOZteYd68NH15fROKPw
 Vpe8HtIsOyNbT8wMGfaSB8EwwXKVyW9qJpcJuqRWtThWox6oZ1pZb8jBttXQ3YqLko5yIhBXmh
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id
 ada2fe7eead31-7dd908c4c18mr61842137.31.1797635163690; 
 Fri, 18 Dec 2026 15:06:03 -0800 (PST)
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id
 ada2fe7eead31-7dd908c4c18mr61787137.31.1797635163163; 
 Fri, 18 Dec 2026 15:06:03 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:51 +0200
Subject: [PATCH v16 07/70] regulator: dt-bindings: qcom,spmi: document the
 regulator modes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-7-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SPn8kifcOqVqEhGS8cGyVyMu7Gq7GPQQ7KBR9PDh0RM=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHoUGxvD67pnP7dIuPWtxF9i6OFsvk+tFi5fujY9lz
 /9MUFPrZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEKlM4GJqPnL/R3tylNKHr
 1ez9BbWPwvS+Rmtar7D2DeZ5LmEi2Ds1vOO/8WfuB0/3/F4Ypu7P2pBr4PSmvOnSio16BrwLt1T
 +4Bb5ucVS7vqGByq/Z/84ceFv4c9XkW1yu6Q3tlwPM1kpuSJgq09rfVVLVMnkhqcWU4LnZ7Mvmr
 f/xYPmgv4NJVbvZ24sL6465nIt9VCu43W3wNZbwTqp1851/0pwmzCDYU7er8IcZbauE3rtR5qjC
 qUfh7PaJq7LZM+7KurIetvUWXd2Wk375oNMPEyVrFlfuxO/1bKbiF4QTjV9YxlgLKe05Z/XhuMX
 tBRZzXVdzFd3f1pSvuBavmlEp8VEz+lzlzC0WHzwKU0FAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: K7x5uP0V5qgSXj_ck92ftY_goYEOai53
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/yG+5m7KSp83
 rMxfcCuHM5y0lCKYEm2znStInQd14HXN2OuMx+L7p/e23dafeSntYgOzVwdLbXmbhMgH0x49wKI
 3Ge496D0LggVXxVBWIeINTTu8zSD8gBRRoVPmK+fuuShVL9Qpr2WH/cL8fAPit/HTVlkQXbRQff
 yJdCwA21JCnxuSfwPW2j5DgqjppQeT+daYyC1KCwMV6YuyzoAHIpNcKl/qb8UHI8psfd49Nf8zD
 qoE4XYNl2f6kw41n6BXrbW44m0nzi9E2rcFIibTo8mzMqYpUDycbG4LdkzHFuAPdqCKx+f6RqlQ
 cBq77cpUCpF0PtZj9V6mnwQv/N7B/M54yuV4UjgJNrkUpjoTOiA+UedlqZggrUOpXxf1vA69ZTq
 7T12aMePQ3dlaSsCeqsFZoZkBV4DdY5ao7q4/HiXkshEtB2fX20AaVWbLHfPv/uQEPn/KVMGmFJ
 LpoWJz+TXb0NUdySeUQ==
X-Proofpoint-ORIG-GUID: K7x5uP0V5qgSXj_ck92ftY_goYEOai53
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXytl0XuxeHkPA
 hNTAvwRTgcOwY7Fl3iwGtSXn4YZ0K4pzI5LM7G+QPqDx87jgmqKNj3xsCo4rVAMAPDZpl+KaL9N
 cPpeqhofQJI6wAaMKF4MfRLoEhKWUd8=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc5c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=9bCsQruBRjYJu1ijA2AA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

The driver maps regulator-initial-mode and regulator-allowed-modes
values to the PMIC modes, but the binding never said which values
exist, so a board wanting to restrict the modes has to write bare
numbers.

Add constants for the three modes and document both properties.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/regulator/qcom,spmi-regulator.yaml  | 13 +++++++++++++
 include/dt-bindings/regulator/qcom,spmi-regulator.h         | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
index aea849e8eadf..c6299233ea69 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
@@ -43,6 +43,19 @@ patternProperties:
     unevaluatedProperties: false
 
     properties:
+      regulator-initial-mode:
+        enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+          For switching regulators HPM is forced PWM and AUTO lets the
+          regulator choose between PWM and PFM by load.
+
+      regulator-allowed-modes:
+        items:
+          enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+
       qcom,ocp-max-retries:
         description:
           Maximum number of times to try toggling a voltage switch off and
diff --git a/include/dt-bindings/regulator/qcom,spmi-regulator.h b/include/dt-bindings/regulator/qcom,spmi-regulator.h
new file mode 100644
index 000000000000..0566fc9e67bb
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,spmi-regulator.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+#define _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+
+#define QCOM_SPMI_REGULATOR_MODE_LPM	0
+#define QCOM_SPMI_REGULATOR_MODE_HPM	1
+#define QCOM_SPMI_REGULATOR_MODE_AUTO	2
+
+#endif

-- 
2.47.3

