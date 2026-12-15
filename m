Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB16F606A32D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdYugrvv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OXaEjURg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2123710F7A1;
	Tue, 15 Dec 2026 07:13:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A2A410F7A1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:07 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GePh726350
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=4DDMVSpuo3EzasqX0h/wm1
 V3CLdpC6JdJbDTJ5zPZIA=; b=WdYugrvvj1x60aGCviPwJRyxQRXxqNaYql0ME/
 Fuppf7rQxkgONAJUc7VolsUT5lIpK8T2cjeZdJCfBbfl216f7cJZ+ISNOzOxFoKi
 yuuSc+jeQkgOohapeFLPGvdgHX7raBHd0bPeuU6FJwPsuoPyG3YkLACThUpGHoCn
 I6Hl9ggiZeNeUrzk8QjN37b1LMQhN0vcWpHWZ4Lk05F4GXFlu7ccPmDfpcvFhYq6
 Lrx+tn2JFBxO2BJxvHkZyeivpLbVidbshl4rqO/Vi0yFSDTc51p0We72vw6BThq8
 PQRphWCfzDsKko647CpdtPggiRxVZj2rYUIo+GzwH6/OycXQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhs900-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b85db0745eso472096a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797318785; x=1797923585;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4DDMVSpuo3EzasqX0h/wm1V3CLdpC6JdJbDTJ5zPZIA=;
 b=OXaEjURghA5dWGoWoZeHWbMAc4ySl4Uiuuil7yaAs8KLhjZDclDPjw4FG7wM+cJAZu
 oOSO0xOt+MHI+ozRd1L9vsoubXbEHKVnxEUbELB3r3LNXICsUoPfej+maHnV0NK0BDsC
 Gs/6Mh9zRbpYbYvqcg2rAsicw+vFvBzfZJOggESPwJCaaGrRkt+4HIsItp5zOR8aeUu9
 sGlt2n7+ND9nyJ1vl27nXXtwRIV07MgjdPcW62dD7qVnob4e10sEI05trRqGej153/l1
 mJn4cILb8Tu2tLr6rtUGH4aYTxUw6RaSZzlA5COJpkzAhWMQrfakvQNiyXH6mht6Lczh
 cTxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797318785; x=1797923585;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4DDMVSpuo3EzasqX0h/wm1V3CLdpC6JdJbDTJ5zPZIA=;
 b=2tlui8yYh/+g0V+8mlnHNkGt0/CzttcxPpsFAGoqtc7CHzsOMFgFY5cN0qorjlpnau
 4fDwQnLYywNX3VgdP88TfguahbSlY+IT46MPvC9HYavfJ+N1qduAaK6mGDfnAk4BqGMP
 bIkdoiVeh6BT01k+pxTwPHO4KiGoClG7Bei85SDKHAZM9D7pRNdwYAphqdErNnYc5FHd
 w3JlIN1HfVexTKUrx4vUiEaWdqwBA2XzqPW3+HRTHAw+6jB0eugAHWgtpj3tleRMF9K6
 vGZoc0XLxjofzZdyVQJCNHWvCDouCuEQsq31Aek6m1frSzx/K3RAsEde3BNScLoehjUc
 I/6A==
X-Gm-Message-State: AB4q+uHp2YyVx+n15tNXzRx3Dfwqk49fQ3xtjSIbrhTJeIFwy3Z/kkST
 FoA2/IiGR2D+/lRdq7FGycEWMzpNaV7UUP07yuMHkrob4B4xsEJ+VLVTCjpOh5+rt6isXJrvft9
 f1FZma7RaHCDSHYh/tAO09N1IplSUVZQ1VI5JDMSuZhmpOdqC+/99jWqn7v1EEzi9octGG+8=
X-Gm-Gg: AZFdTZfKWdIBJ28MdGgZqawhN35jKRYv+majTzy4a7WmCt2mIobMmQs3bsAfgUVd+Vj
 rzDidPXlfr6Y++Te3qi0zTYW0+PzV+mZsnI8W6A9NuVZI+AkzQ1Hz+KOoFs16t1nRYkVxunCzrJ
 ssZLJlxWkBQQO9uHa4hBOPVBzStAHIYze4Xvg3ns+d56RyAu0l1z1V5SmAWdgM9pSvDh4udOVNd
 9KyMCgCcmEqtAfM6+++3lBV2GS1mvaWSczoxOozpy06/j/V0yH9pX9YR9EFmfsD2+ENaJVmF3Z5
 R4hPM3zofpQNOOUPJOT5b38Y+GaQQeSBRnZrYSdTKf3cRjTsjq1/nORFgZuEZmVa01Zi9pnXr24
 6LM1HQJsI4IOCyujoE+h5x99EC8NtoipwYm+fev9Od89f0gwzukHPxTR/ZGHrNe5iUb1A3uPvlp
 9t
X-Received: by 2002:a17:90b:588c:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b931d0032amr837056a91.27.1797318784999; 
 Mon, 14 Dec 2026 23:13:04 -0800 (PST)
X-Received: by 2002:a17:90b:588c:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b931d0032amr837043a91.27.1797318784460; 
 Mon, 14 Dec 2026 23:13:04 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.12.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:13:03 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v3 0/4] Add Parade PS195 bridge support to enable HDMI on
 Glymur/Mahua/Kalambo CRDs
Date: Tue, 15 Dec 2026 12:42:42 +0530
Message-Id: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGroIGsC/23NQQ7CIBAF0Ks0rKUptAV15T2MCyiDxUhRaImm6
 d2FutGkm0l+8v+bGQXwBgI6FjPyEE0wbkih3hWo68VwBWxUyohWlBFCKLainwTulTV4D8Bb2Wh
 FDwKlwcODNq8VO1++OUzyBt2YhdzoTRidf6/fIsm9TTgSXGHZsFpxSZTicHIhlM9J3DtnbZkOy
 n6kvwL7E2gSKtkKzaQ+AK82hGVZPu3lfN7/AAAA
X-Change-ID: 20261112-mahua-hdmi-8ee75b4fd29a
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=3467;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=iuHJ1y8I88lmXvlQqM8TJhWeC2oIWrbdqqyLr8doz3Y=;
 b=XHNcmQpNCKBgiy4QELA6/OA/vfdmggLjDIOu0FzW1LqHTlmbYLzr1deEJfO4BGwXYZzzevi5t
 XRhPheC3CJHC2KAnrw5crbAF6olnF3lmgLcrOP4HfP7BDjE2Tu07I2y
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXxPVNdouEumBh
 LBxwHIl9EcD/BSJR4wHOmP0oa9ylmHcJkKL/APHXg1dFtScyCfokNX6IAl+pxzaJZQ0N3O5MT0c
 rMq2Kbjb41BPC03Txiyko+9ViwtFhrG9CU39GpUCKBsHz60K2W5DtzUMup86smsmh+ODamvJbkK
 YIb+9LXY8HY+ZKeYVQ/xDl6KkCm43IO3uLQQiyeycx7LquU2V50C15JX7wufIDWfBVdUkw51DLp
 hJFNPVmIK/gUvegtLRDtSiGiSySw2bTQh6bod9soBv6Kz+EIogHZWTAP92zlbkgr0Ui7nGi06Nh
 JQu5o3Zkm85RCuGfhOCk4VXu2hEEpDO7XyZE4PZwzvlg5Kx/NP1MoUaT7AuZFdQVyG6wyAsNc23
 wmcBqN1wwjlXq7228geZUgZmjmOEeJDo7DdQt7sv2xv2xdoByJcPwp7Prir5yKpCBwykcQT5cHL
 2Tdzgy9Gg/gYPalC62Q==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20e882 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=P1BnusSwAAAA:8 a=pGLkceISAAAA:8 a=P-IC7800AAAA:8
 a=e5mUnYsNAAAA:8 a=Vl28STUz-e5Og-itK1sA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=D0XLA9XvdZm18NrgonBM:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: HWgiRIg4BsuUofPCYeZtHLXTYllqunYY
X-Proofpoint-GUID: HWgiRIg4BsuUofPCYeZtHLXTYllqunYY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX5Zn0t7AHXnPN
 7gC+fF8KYOBP+pOyo3Gvz1ZJ7Vz+bbH/zTadcaJarRJr3LpNkzZQDC8r/KD1NUvZK5neKcZ5fjB
 R6MD8W+u/rvAa2zvWaViYLkakiCsnX4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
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

This series adds initial Linux support for the Parade PS195 DP-to-HDMI
bridge and uses it to enable HDMI on the Qualcomm Glymur CRD family
(Glymur CoB/SiP, Mahua, and Kalambo).

The PS195 operates autonomously using firmware loaded from external
SPI flash — it handles link training, EDID access, and hotplug detection
without host register intervention at runtime, so no existing bridge
driver fits its power-sequencing and reset model.

It introduces:

- a DT binding for PS195 (supplies, optional reset GPIO, and port graph),
- a DRM bridge driver that implements PS195 power sequencing and PM handling, and
- arm64 integration (defconfig + shared glymur-crd.dtsi wiring) so all three
  variants can route DP over USB2 QMP combo PHY to HDMI through PS195.

---
Changes in v3:
- Drop the DT deps as required changes have been applied.
- Drop the driver deps change as DT change can not depend on driver changes. (Krzysztof)
- Rebase onto the latest linux-next tag, next-20261214.
- Link to v2: https://patch.msgid.link/20261116-mahua-hdmi-v2-0-0b5af6bf9e70@oss.qualcomm.com

Changes in v2:
- Converted the driver from a platform driver to an I2C driver
- Replaced the platform hdmi-bridge root node with a proper I2C child node under &i2c13
- Chane the order of power on and reset action in the driver (Krzysztof)
- Link to v1: https://patch.msgid.link/20261112-mahua-hdmi-v1-0-b463d7b1dd7e@oss.qualcomm.com

To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Robert Foss <rfoss@kernel.org>
To: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
To: Jonas Karlman <jonas@kwiboo.se>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

---
Mahadevan P (4):
      dt-bindings: display: bridge: Add Parade PS195
      drm/bridge: Add a driver for the Parade PS195
      arm64: defconfig: Enable the Parade PS195 bridge
      arm64: dts: qcom: glymur-crd: Enable HDMI output via PS195

 .../bindings/display/bridge/parade,ps195.yaml      | 111 +++++++++++
 MAINTAINERS                                        |   7 +
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 147 +++++++++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   6 +
 arch/arm64/configs/defconfig                       |   1 +
 drivers/gpu/drm/bridge/Kconfig                     |  10 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/parade-ps195.c              | 204 +++++++++++++++++++++
 8 files changed, 487 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261112-mahua-hdmi-8ee75b4fd29a

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

