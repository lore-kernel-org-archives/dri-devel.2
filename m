Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6164F606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQOmuT77
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 044E810F27B;
	Fri, 18 Dec 2026 23:06:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13F1710F260
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:00 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJXFqu3158576
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=; b=EweZ7rk48iwvltPT
 /SQrHKc28I8W3GeBjFcZwvcB6F+SS32GOUNJtWX0GTvq1DWHXUAyttFlNtz8SA7j
 J0PYgIlfcXkduI8z4kAk6Sj3woEUlar8YxU2P1P9kYxoRgFZK6eOYs4oK3opqGYe
 kYvdr6EvmXE8YuBqb6QrCbpdPn5jZV3ZkChqFKF7SKZhq4tPfsvqV4CPWmXE6Toe
 hPzdB5b2xuC+u5r3PeZ09N3oLL8uPg/ARdNkLUUjflijiIywyg8NO+B1K3CRG84p
 szmoGjmJMmigUZYOXZwYdEJwMmxLVptXRvJjzcD6P+fD/aB56ICSV3HnW7PhCKod
 bQnM2w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8kwg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:59 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a1840dc0f2so358459241.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635159; x=1798239959;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
 b=bQOmuT77TASsMA4Sio/mBM6UdztYjEncqEnK1uIiQ0gWbVdx3m5qD1QkLd+LsoIdmD
 92DBDns4RYLqoId9lZIljMmM2i2U8SmGg8hp2c36nYYaiUM48X5niJz01cdXgwIGVnx4
 dJof/LD35oNlePuyOxKvLuM2AVRMqCMkDTbCFPYgTWr1+BF/bCFsODJsqxcpE5tFTyCI
 MAcGDlVn69Hi9eES+dVRQB38GMqcuxzOdorbWvVU1PcJ0XKTvMdfHpsLs0eNuTc+q9ce
 cMmu0SNKZIK7xhDOLzMGCeEouj8gRu0COkr3NZuyXxMq5WGDy+Lpy4aN8PItS7PKoPGu
 USiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635159; x=1798239959;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
 b=m2Axs+fXFro3awNOP+7W28bmWDVi3TDiI2N5Autm+4L//YfZLzFbpxKii2zMEWWJdI
 u6YdI8JF1p0zF88gvuYXmWuujpOT5GnOk6ZtqUIoFVMYChdyehU6/dSC+AO5K+MqYz/Y
 DlNlySdwVQUMjYGp6rctO6DsnatuOiwq+16g1n6XLr20fjZyigx8qiSf82kOgebj+KOG
 OH5A9PlFJUd6eLWAr8TPDkxdQIozaHNFn2VzGZzKVYc1DpMbhg/E0Ky3bBTYt6zQtRz4
 gkLUmfzqhGWQffNF4+UdOvL8/wvNPSBeyc4dDfHZLjwzNH9U6hAeuxoBEGhgJpywcPB6
 6YFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFX1O/6/1jtsdqj1G2Ar/UttLUt/jOj6h5kJPYw/b9fsdBa9XPyaEiCHbGvVdLe0/Q7uAPGRcIwo34=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPPFgTtl4tjOAjO2DdrAr4aurX2i9fH65sgvGo5+rA8GNuJ3XC
 Z7aECqLzI30mCqwczd/K9kH5aGohqzP+oQ/R3GfWroFkn0svaomDz8OrPBXUsGC3m0tOo0dEct4
 t1ZP0UzqfxzK64ELuYDJesO7aEOcrPL0PmWoxsU3gB8LxeXTo5PBetNvkkjyEPbg1SN0V+Ek=
X-Gm-Gg: AZFdTZfolY0/HGRsgj4m2VsIFmVbcD3QZPD3QlZpysuy8dbM0RwMbIuofmYSt/GxdpS
 NDWYXZIz7K87MZY0iwoFKdx40cgXE4fImsSBNWTzLqNYIZMVyY2FNVA3wGQKmzQbVw5qMdqNcnQ
 i2ImA1zksKbzUg4p4WnnbLQhqBXO4W1VWM825mvvTJ8nvz6m7yxDBAsP4232sXPR1eyiQESLRwM
 tqQOx4mxuw2yD+XwnBjnxMGPHeVjmqKx3R9Auzo90zEvKtZmmGnRH1mtQ6h5RUol4+zEn6WKG6i
 nsKqfqjqUrHI+VoI1ThYFO4hBAzx3jxNqa/mIgftZz9kqEkcfQJD8FPPsfgRsec9mKOc/Na8+95
 oKzMEnZcqzLCi1e9VPrHwJKeg8YyZ+CayFTIdhE6N4kTk+aAjBdPee0q5gTBEsQoFVojY1i8jn9
 hWeNen+sbZv5Yrr988il6MVMZIJdO7D/6N70mIkJz+Mg7f7v011JV1Xa9W/H+Hhez9Lhy36/3/
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7dd90868d36mr56458137.13.1797635158501; 
 Fri, 18 Dec 2026 15:05:58 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7dd90868d36mr56367137.13.1797635158051; 
 Fri, 18 Dec 2026 15:05:58 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:05:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:49 +0200
Subject: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-5-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1476;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWyssFfwPyE4ZNyjTAcmA/vwmbpaafpkMM3D2c5JCvI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHvnGR9z3da6sUzO92HL7wvFTrsE8evvncj5a8XDNf
 GU+Vc2VnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyGUz9v9Z2XEKnBast6cs
 +uAf5vfeZcKKtbc9Hhx/o+36TdZ5weKumL2cn4yj55gJS66cKrSpeIP3uqVxSd2p7OxqxbKCPxL
 /mMdUu/j8CMjOuNgsF60d1Pt0GYvza4dGWa51svkT6kyTi9PrrzCb+glkc9ocLK6+yJCXkef0/n
 toYujs/1ZLz7TNktrG6/vtUu7N2sXT2h7MOlNR5JyfX/HVmWvBpw9H/FfwLC4InJylGmaq3ffHb
 e+rkL/qDNxhL82nBTkcOfTg5IvjnxNLGVjmVzXbCLXOzZv/lU3trP1vrXPieefiS6pT2x/OeqP0
 8CZjbNKio46SCo6zZKVuPeGt3Fcavst2QfyC5QzXW9iTAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: WJx3IaJBpQDiztXG_PbWA4N9G46cIhw4
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bc57 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=y_Mdrpg5IuBuByT15vYA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: WJx3IaJBpQDiztXG_PbWA4N9G46cIhw4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2a7KLZgzZViV
 XS0lFgEuhC9ExjOXty9jLoGGSJ0ynFKtaatYlezVFKFbeI+gQTOMdNdE1Qq1l8qXWN7X+ktAkGb
 vg2W4DR8o4yO8TJZiTd7Wyg4pbyynMo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4iROPQxhOSKM
 6nYeq5mevNTyxl7MggLkET5SE/iFRK33Ffg/5DIrVxcfmd7pb2Pe13XLrmwjj029NoutxlVigQ1
 fGhvIwRoB+GuUJmDl1vAF1DAlY0CLIxoXZpdtHLkbS4Jv5UCcdc+dtD8YF+VawoV+Kh/o+WB7PZ
 rHF6nLbFZhXFIpDR1XKkukC0gkMYyKotIgMPWKu61tKCORehN/BrxUyhFLzByB3Hi+r3dRflcnZ
 goD6R1dEGZUMnrydDIkzSyLvVxx35GidM4Yq0D924XI5QeceSJOYfxPjSpuZWIR1SbL9hF8tfyR
 K6Jq1PnKV43qhhzRCtO6t4b1lEOitemBH5mFz7ws01uhId2VnMbEzWbN5S7Yui+ihVEvr0H1Ryr
 6/Aq8Qd7yNJz1mTRoD5u+9iKOv5P0PPFZlKaUjE6sNx5nB/QQFnM5X0LDO5PYBfkKlSlByK++d8
 hA+DLujdEHXJu5fMlig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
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

A regulator that needs its supply to set its constraints, such as one
in bypass, resolves the supply early in regulator_register(), which
also registers its event forwarding notifier on the supply. If setting
the constraints then fails, the error path puts the supply but leaves
the notifier on the supply's chain, and frees the regulator with it.

The chain then points into freed memory. The next regulator allocated
at the same address and supplied by the same regulator - typically the
dummy one - finds its notifier "already registered" and fails with
-EEXIST, along with a warning from notifier_chain_register(); any
forwarded event would touch the freed regulator.

Unregister the event forwarding before putting the supply.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..d65b75c48006 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
+	unregister_regulator_event_forwarding(rdev);
 	regulator_put(rdev->supply);
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);

-- 
2.47.3

