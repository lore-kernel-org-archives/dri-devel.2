Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6AA606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cB05A3m1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wlzt0c8z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66E19113ABD;
	Fri, 18 Dec 2026 23:08:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8777B10F2DD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:59 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQFfE3499193
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 L79xMsoENkjuA7hFRqJpKkhIFq2AnIlF3Z5rgPFPQ0o=; b=cB05A3m1dYlTWbon
 rIR/Y0Sb+/pMbZ4F4A7AiCtpOtH++QXV86YB+rOVl8C+xRLwmvY7DVQGCUvNs77g
 o8fEOCv3X1v+rumlE5754U98ZgS/ag5JAcVSUBTDv2hjHSi0kwAyQbnhwNr9rK07
 TX42uWQxAnImivec+oWeS1SX0xtUQoi66jctVj+QWdqUGetryq8uuWHxuzXoXSPz
 WlqDnj+pNrrhBGyaVGyGbEfRUoP9Bll7/u84WQRojujOcAMB5IQnu+GMjf75/AFo
 sHUcx3jiN4lUKaNijLY9a/U/aLOo/nmI+xJR6ELtph0lGmIAGZp5sUybaC/o5K1U
 tshm9g==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jna2yrw15-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92422c9f7fdso26334626d6.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635278; x=1798240078;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L79xMsoENkjuA7hFRqJpKkhIFq2AnIlF3Z5rgPFPQ0o=;
 b=Wlzt0c8zmrF+eY8uZKR3OWMt49bsF4LSR6fGY1ynqFUUdX2Iw/qNuyMtRWIQkeRsXu
 EL5+WhkdZzkCxBhh7OW0MGu2RksZZmd+mW3dT2rzRjnQ+HukL0LfR6g01evWJMdOrHxg
 DudaYDioB3vX8Hc7RH2y44hUmANX/CKacl9kkSQsvu9smbVj/D5a/78IK1+bNPk40X0d
 V1mtTK+rwbkeXPy4cmcB0rhbDW/UKdmaCJ9bLM+IzFOivfd5O+vCtY15Gi0K0XTBPhWc
 a7iyPVntLeSb05WqXwzBY7d1lJ49Zp/UeFZ4HaaSiVFyrmizulcgscX2ehcvJMaA0C3O
 KgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635278; x=1798240078;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L79xMsoENkjuA7hFRqJpKkhIFq2AnIlF3Z5rgPFPQ0o=;
 b=1OGQvJkmqqPyT0nFnRWFO1GQOFJnez1aTq3l/qKxymNZcENULsQNg2OYhUdT9ESbcg
 RQofqZljOT1NF93MLn/3GjRGrw1n8f+90MrvV7JC9OAAVHIG1UrL0qA0sBvjzZyVT9Ai
 B2cfe7CP6p5RY9mb2NJShCLQg2VcGFtTBcqvWtDwErIwxEfgcKuO1LNtjPnmuV9K8nBA
 NuI1MHoAOXRzhcZwT7nOCwcTI9/PsLgYRIVyqSvJuFzW2oSfD6wDr7CH3ZTHIfpkuZZ5
 cXxRxVZOtTG1m3sGDCTH9w1T3frItAt8Sfej/4bS47pcqNB29KdM6ZvZW7B17pi0MyO7
 5TOw==
X-Forwarded-Encrypted: i=1;
 AL+hErFWoNIDb10k4+dXxEj0jjGt+7e4Fg1UI2Eql+zi3yQgAjfDnAqJ9lhA6UJajj+rw1zmGElu4gUZj84=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGkEWLnU/hRtZFSKhp+NLSg7WF6iqSJzCRw3Z3aFf4h1ANLhUih
 KnbrK80RHkhcxkTgMisdgghrddLGs8LW0M/arEd7dkwukjoQ2g8hy45nzgk8nl1lCrGrdsE9oX9
 7kHG0ZYQowWgZi/IbE/7wM6QFAWVMo5+RkhBVwUGRiyuodRfULpFAkebUgB/atFyxZtwt0KQ=
X-Gm-Gg: AZFdTZd4qjUvNNYOT+eW4HBOXKKixo0KWwOqBNAbgagnl17RO3O/4L/3z09bQDTbRXN
 F2npFP8cwaEEuqm8FRyfxSDtAfCLwOQlz61kQr2nZgqgzdC5ICkCkx56iOhfZ5bHaKRGlxj1lXp
 ictPjeLXufNnPjBtZKgs3h01oL0xGJCaOOxoLIkFT38hUTnvPKRZJctixRVDqML9MBE4WSKG2qa
 kbViuQPO+jTRMkLL7/mTaorr0FfLWRbFeFXaPz0Dz8UwsWK6R+8T3kuQv0mDj4/Pi8WgX8o+DdI
 XcfrSPmzuCsQORTSDeRK0hdSPwl5NMbDridsJRold3vN3m6FVOc3tMEaXdZYGpnysG8WC6vr5qf
 VPNxQ2ah3XffGiTDOUL6/8FB0HvF2S1jx5IlbdAXD6TzKkNFlp5Hj7XKczQSC1VrszzhEckKRIE
 aCcnPD/op0GDMLpoW9RvSYWbGkYlIyeX5n8hcwmZHMPIJrJkFy6/0y7hOgWdTSt3IJFAiww0G9
X-Received: by 2002:a05:620a:45aa:b0:94d:91ed:eefc with SMTP id
 af79cd13be357-951dd1d1d88mr12428785a.42.1797635277756; 
 Fri, 18 Dec 2026 15:07:57 -0800 (PST)
X-Received: by 2002:a05:620a:45aa:b0:94d:91ed:eefc with SMTP id
 af79cd13be357-951dd1d1d88mr12418685a.42.1797635277152; 
 Fri, 18 Dec 2026 15:07:57 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:29 +0200
Subject: [PATCH v16 45/70] pmdomain: qcom: cpr3-cpu: compensate for silicon
 aging
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-45-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12991;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HPTqDakKXdDcQopGn1jaJTtckcB4f8Dp/wFjZiVYkCk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw323LfQwHfMY3Lkt6R4LOLfio/h6NbQst/j
 G/JJosTOjiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NwAKCRCLPIo+Aiko
 1dw5B/97uCZq008PnKOvRcKlRGmLg7D69xMfZupw8DEldRPZLZy9WD7KLPDvbXkkqKuSmWdpjMe
 x0rO3yzsr5L9TTGgkf5J06EvyVJ45b74jFl8EVfg0kDL/vhI1gsoJ2Hgrlu+GSl81TJ7vzxGZDD
 DJIrSemd24HSH0aDO6/Ottoljt8g3RPkM+UebFIJsk+z19Tkv4haqPIMsecrF8m9hudWP1vmKTB
 ZkArWE6FW+kXCFr+s5FVu0z/5XYVsnIqKlCIanhwthRUle/2d6roeG6Nq+OBePyjhB4EAh0yOCj
 3SU7dgWikY8XRYgN4/r9GCaLZM3x38WdB1YQ/PO+JSlH/2qK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXylNEm5phDDXk
 +K1P+O6uqrFI7RM4+XbDYTHc8pEX4s5trY6LeVbI8rUwpv6xx6mTjKiyPcBiEQ9CFEntfnc6eFT
 P7gOvHzNg6a32xBQpXBGKJj94LHl0vk=
X-Proofpoint-GUID: _XTX_0PRqZbpMAJbwmdBGbxZF5Tvr4JB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwckF0IGieDHW
 59/CuovJo0fOrzKA9s7QM6qsciPzQe8FYjzTnoFtZBL8JX0PHOO5ObdeMRQrdzdhn8uIH+EJqK2
 RtSqopjsCwmb5PV73oMUlzleGhJsMJkwt4rTsBG7Yi6YvnifEbnkEhg6f92A8DM6Y8QzaZjMMIm
 ZQL3V73dz58N2x/NEsMEQ3RPa+IYT9hFwL9sZitDf4HFIgG2iZRxdawaCM4Xe/8AeNZyVMi4JKf
 drjt1YKBW4ES/l05idHHucni+rQpgE8xXHBnyggltYrhf2+I0yCHjnGQaL54gKATfRKAvjzmCgR
 hzfUW5eXMmh6YOu6UdtIP8QuRjpZHQp46WKgjEqetDfgQfNEPPB5kRSkIneR3ZS9C/veoiiIRwx
 6kjTbPINAtPLNLMy31hR3+3KHyv/A2yJ7KjVNeppbBYAR4qR3lT3VRg/yMMJNNB7BX7p51uovXD
 ++iVD0Bt2q0adz9dfnQ==
X-Authority-Analysis: v=2.4 cv=H7dOUOYi c=1 sm=1 tr=0 ts=6b25bccf cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=eZEBTJroMvcq-wpACz4A:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: _XTX_0PRqZbpMAJbwmdBGbxZF5Tvr4JB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 spamscore=0
 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0 phishscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092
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

The CPU CPR targets the quotients fused at the factory, so as the part
ages the closed loop settles closer to the edge than the vendor driver
lets it.

Measure the aging sensor once, like the vendor driver: as soon as every
domain has voted for a corner up to its NOM fmax one and no ceiling is
above the 905 mV aging reference, move the rail there and compare the
sensor with its fused initial difference. The difference, capped at
15 mV, raises the target quotients of every corner, and on MSM8996Pro the
open-loop voltages, floors and ceilings too. Until the measurement is
done, or if it fails, the corners carry the largest margin. MSM8996 only
compensates from fusing revision 3 on.

The rail is forced to PWM for the measurement, as the vendor driver
does. In AUTO the FTS2 drops to PFM and the ripple swamps the reading:
on a db820c it ranged from -6 to +26 in AUTO and from 7 to 10 in PWM.
If the mode cannot be changed, the full margin is kept.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-cpu.c | 249 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 232 insertions(+), 17 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr3-cpu.c
index f27b66e925e4..b6271b8e2e51 100644
--- a/drivers/pmdomain/qcom/cpr3-cpu.c
+++ b/drivers/pmdomain/qcom/cpr3-cpu.c
@@ -57,6 +57,7 @@
 #define CPR3_CPU_NUM_FUSE_REVS			8
 #define CPR3_CPU_NUM_SPEED_BINS			4
 #define CPR3_CPU_MAX_OFFSET_SEGMENTS		3
+#define CPR3_CPU_AGING_TRIES			5
 
 #define CPR3_CPU_LIMITATION_UNSUPPORTED		2
 #define CPR3_CPU_LIMITATION_NO_CPR		3
@@ -163,6 +164,28 @@ struct cpr3_cpu_ldo_desc {
 	int max_uV;
 };
 
+/**
+ * struct cpr3_cpu_aging_desc - silicon aging compensation parameters
+ * @sensor:      aging sensor parameters
+ * @min_rev:     lowest fusing revision compensating aging
+ * @ref_uV:      rail voltage of the aging measurement
+ * @max_uV:      largest aging margin, 0 for no aging compensation
+ * @ro_scale:    aging sensor RO scaling factor in quotient per V
+ * @diff_step:   quotient per step of the fused initial aging difference
+ * @diff_width:  bit-width of the fused initial aging difference
+ * @oloop:       the aging margin also raises the open-loop voltages
+ */
+struct cpr3_cpu_aging_desc {
+	struct cpr3_aging_desc sensor;
+	u32 min_rev;
+	int ref_uV;
+	int max_uV;
+	int ro_scale;
+	int diff_step;
+	int diff_width;
+	bool oloop;
+};
+
 /**
  * struct cpr3_cpu_desc - CPR controller description
  * @min_soc_version:    lowest SoC version the parameters apply to, 0 for any
@@ -199,6 +222,7 @@ struct cpr3_cpu_ldo_desc {
  * @voltage_offset_min_rev: lowest fusing revision with voltage offsets
  * @voltage_offset_step: voltage in uV per step of the fused voltage offsets
  * @voltage_offset_width: bit-width of the fused voltage offsets
+ * @aging:              silicon aging compensation parameters
  * @ldo:                CPU cluster LDO parameters
  */
 struct cpr3_cpu_desc {
@@ -233,6 +257,7 @@ struct cpr3_cpu_desc {
 	u32 voltage_offset_min_rev;
 	int voltage_offset_step;
 	int voltage_offset_width;
+	struct cpr3_cpu_aging_desc aging;
 	struct cpr3_cpu_ldo_desc ldo;
 };
 
@@ -267,6 +292,7 @@ struct cpr3_cpu_domain {
 	int *oloop_vadj;
 	int *cloop_vadj;
 	struct cpr3_cpu_corner *corner;
+	int fmax[CPR3_CPU_NUM_FUSE_CORNERS];
 	bool voted;
 
 	struct cpumask cpus;
@@ -296,6 +322,9 @@ struct cpr3_cpu_drv {
 	u32 limitation;
 	u32 partial_binning;
 	int voltage_offset_uV[CPR3_CPU_NUM_FUSE_CORNERS];
+	bool aging_pending;
+	int aging_uV;
+	int aging_init_diff;
 
 	struct cpr3_cpu_thread *threads;
 	struct cpr3_cpu_domain *domains;
@@ -640,6 +669,88 @@ static void cpr3_cpu_program_quots(struct cpr3_cpu_drv *drv)
 	}
 }
 
+static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom);
+static int cpr3_cpu_corner_compute(struct cpr3_cpu_domain *dom);
+
+/*
+ * The aging sensor is measured once, at the aging reference voltage, when no
+ * domain needs more: every domain has voted for a corner up to its NOM fmax
+ * one and no ceiling is above the reference.
+ */
+static bool cpr3_cpu_aging_ready(struct cpr3_cpu_drv *drv)
+{
+	unsigned int i;
+
+	if (!drv->aging_pending || !cpr3_cpu_all_voted(drv))
+		return false;
+
+	for (i = 0; i < drv->desc->num_domains; i++) {
+		struct cpr3_cpu_domain *dom = &drv->domains[i];
+
+		if (!dom->corner ||
+		    dom->corner - dom->corners > dom->fmax[CPR3_CPU_FC_NOM] ||
+		    dom->corner->ceiling_uV > drv->desc->aging.ref_uV)
+			return false;
+	}
+
+	return true;
+}
+
+static void cpr3_cpu_aging(struct cpr3_cpu_drv *drv)
+{
+	const struct cpr3_cpu_aging_desc *aging = &drv->desc->aging;
+	unsigned int sensor = aging->sensor.sensor, i, tries, mode;
+	int diff, ret;
+
+	if (cpr_read(drv, CPR3_REG_SENSOR_MASK_READ(sensor / 32)) &
+	    BIT(sensor % 32))
+		return;
+
+	ret = regulator_get_mode(drv->vdd);
+	mode = ret;
+	if (ret > 0)
+		ret = regulator_set_mode(drv->vdd, REGULATOR_MODE_NORMAL);
+	if (ret) {
+		dev_warn(drv->dev, "cannot force PWM, keeping the full aging margin: %d\n",
+			 ret);
+		drv->aging_pending = false;
+		return;
+	}
+
+	ret = cpr3_cpu_scale_vdd(drv, aging->ref_uV);
+	if (ret) {
+		regulator_set_mode(drv->vdd, mode);
+		return;
+	}
+
+	for (tries = 0; tries < CPR3_CPU_AGING_TRIES; tries++) {
+		ret = cpr3_loop_measure_aging(&drv->loop, &aging->sensor, &diff);
+		if (!ret || ret == -EAGAIN)
+			break;
+	}
+
+	regulator_set_mode(drv->vdd, mode);
+
+	if (ret == -EAGAIN)
+		return;
+
+	drv->aging_pending = false;
+	if (ret) {
+		dev_err(drv->dev, "aging measurement failed: %d\n", ret);
+		return;
+	}
+
+	drv->aging_uV = max_t(s64, div_s64((s64)(diff - drv->aging_init_diff) *
+					   1000000, aging->ro_scale), 0);
+	dev_info(drv->dev, "aging quotient difference %d (fused %d), margin %d uV\n",
+		 diff, drv->aging_init_diff,
+		 min(drv->aging_uV, aging->max_uV));
+
+	for (i = 0; i < drv->desc->num_domains; i++)
+		if (drv->domains[i].num_corners)
+			cpr3_cpu_corner_compute(&drv->domains[i]);
+}
+
 /*
  * Aggregate the corners of all the voting domains on the shared rail: the
  * highest floor, ceiling and settled voltage win. Until each domain has
@@ -656,6 +767,9 @@ static int cpr3_cpu_update(struct cpr3_cpu_drv *drv)
 	if (drv->cloop)
 		cpr3_loop_enable(&drv->loop, false);
 
+	if (drv->cloop && cpr3_cpu_aging_ready(drv))
+		cpr3_cpu_aging(drv);
+
 	for (i = 0; i < desc->num_domains; i++) {
 		struct cpr3_cpu_corner *corner = drv->domains[i].corner;
 
@@ -700,8 +814,6 @@ static int cpr3_cpu_update(struct cpr3_cpu_drv *drv)
 	return 0;
 }
 
-static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom);
-
 static int cpr3_cpu_set_performance_state(struct generic_pm_domain *pd,
 					  unsigned int state)
 {
@@ -992,7 +1104,6 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 	const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
 	const struct cpr3_cpu_fmax_map *map;
 	unsigned int bin = drv->speed_bin;
-	int *oloop_vadj = dom->oloop_vadj, *cloop_vadj = dom->cloop_vadj;
 	int fmax[CPR3_CPU_NUM_FUSE_CORNERS];
 	unsigned int i, fc, n;
 	struct dev_pm_opp *opp;
@@ -1014,11 +1125,10 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 		return -EINVAL;
 	}
 
-	memset(oloop_vadj, 0, n * sizeof(*oloop_vadj));
-	memset(cloop_vadj, 0, n * sizeof(*cloop_vadj));
-
-	for (fc = 0; fc < CPR3_CPU_NUM_FUSE_CORNERS; fc++)
-		fmax[fc] = map->fmax[fc] - 1;
+	for (fc = 0; fc < CPR3_CPU_NUM_FUSE_CORNERS; fc++) {
+		dom->fmax[fc] = map->fmax[fc] - 1;
+		fmax[fc] = dom->fmax[fc];
+	}
 
 	for (i = 0, fc = 0; i < n; i++) {
 		u64 freq;
@@ -1051,10 +1161,54 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 
 		dom->corners[i].freq = freq;
 		dom->corners[i].fuse_corner = fc;
-		if (i < ddesc->num_vadj) {
-			oloop_vadj[i] = ddesc->vadj[i];
-			cloop_vadj[i] = ddesc->vadj[i];
-		}
+	}
+
+	dom->num_corners = n;
+
+	return cpr3_cpu_corner_compute(dom);
+}
+
+static void cpr3_cpu_corner_aging(struct cpr3_cpu_domain *dom)
+{
+	struct cpr3_cpu_drv *drv = dom->drv;
+	const struct cpr3_cpu_desc *desc = drv->desc;
+	const struct cpr3_cpu_aging_desc *aging = &desc->aging;
+	int margin = min(drv->aging_uV, aging->max_uV), oloop = 0;
+	unsigned int i;
+
+	if (margin <= 0)
+		return;
+
+	if (aging->oloop)
+		oloop = roundup(margin, desc->vreg_step);
+
+	for (i = 0; i < dom->num_corners; i++) {
+		struct cpr3_cpu_corner *c = &dom->corners[i];
+		unsigned int fc = c->fuse_corner;
+
+		c->quot += cpr_quot_adjustment(desc->ro_scale[fc][c->ro], margin);
+		if (!oloop)
+			continue;
+
+		c->ceiling_uV = min(c->ceiling_uV + oloop, desc->ceiling_uV[fc]);
+		c->floor_uV = min(c->floor_uV + oloop, c->ceiling_uV);
+		c->open_uV = min(c->open_uV + oloop, c->ceiling_uV);
+	}
+}
+
+static int cpr3_cpu_corner_compute(struct cpr3_cpu_domain *dom)
+{
+	struct cpr3_cpu_drv *drv = dom->drv;
+	const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
+	unsigned int i, n = dom->num_corners, bin = drv->speed_bin;
+	int *oloop_vadj = dom->oloop_vadj, *cloop_vadj = dom->cloop_vadj;
+
+	memset(oloop_vadj, 0, n * sizeof(*oloop_vadj));
+	memset(cloop_vadj, 0, n * sizeof(*cloop_vadj));
+
+	for (i = 0; i < n && i < ddesc->num_vadj; i++) {
+		oloop_vadj[i] = ddesc->vadj[i];
+		cloop_vadj[i] = ddesc->vadj[i];
 	}
 
 	for (i = 0; i < ddesc->num_bin_vadj; i++) {
@@ -1066,11 +1220,10 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 		}
 	}
 
-	dom->num_corners = n;
-
-	cpr3_cpu_corner_voltages(dom, fmax, oloop_vadj);
-	cpr3_cpu_corner_quots(dom, fmax, cloop_vadj);
-	cpr3_cpu_partial_binning(dom, fmax);
+	cpr3_cpu_corner_voltages(dom, dom->fmax, oloop_vadj);
+	cpr3_cpu_corner_quots(dom, dom->fmax, cloop_vadj);
+	cpr3_cpu_partial_binning(dom, dom->fmax);
+	cpr3_cpu_corner_aging(dom);
 
 	for (i = 0; i < dom->num_corners; i++) {
 		struct cpr3_cpu_corner *c = &dom->corners[i];
@@ -1470,6 +1623,33 @@ static int cpr3_cpu_read_voltage_offsets(struct cpr3_cpu_drv *drv)
 	return 0;
 }
 
+/*
+ * Until the aging sensor is measured, the corners carry the largest aging
+ * margin.
+ */
+static int cpr3_cpu_aging_init(struct cpr3_cpu_drv *drv)
+{
+	const struct cpr3_cpu_aging_desc *aging = &drv->desc->aging;
+	u32 val;
+	int ret;
+
+	if (!aging->max_uV || drv->fusing_rev < aging->min_rev ||
+	    drv->limitation == CPR3_CPU_LIMITATION_NO_CPR)
+		return 0;
+
+	ret = nvmem_cell_read_variable_le_u32(drv->dev, "cpr_aging_quot_diff",
+					      &val);
+	if (ret)
+		return ret;
+
+	drv->aging_init_diff = cpr_fused_uV(val, aging->diff_width,
+					    aging->diff_step, 0);
+	drv->aging_uV = aging->max_uV;
+	drv->aging_pending = true;
+
+	return 0;
+}
+
 static int cpr3_cpu_read_hw_state(struct cpr3_cpu_drv *drv)
 {
 	const struct cpr3_cpu_desc *desc = drv->desc;
@@ -1543,6 +1723,11 @@ static int cpr3_cpu_debug_state_show(struct seq_file *s, void *unused)
 	seq_printf(s, "speed bin %u, fusing rev %u, limitation %u, partial binning %u\n",
 		   drv->speed_bin, drv->fusing_rev, drv->limitation,
 		   drv->partial_binning);
+	if (drv->desc->aging.max_uV)
+		seq_printf(s, "aging margin %d uV%s, fused difference %d\n",
+			   min(drv->aging_uV, drv->desc->aging.max_uV),
+			   drv->aging_pending ? " (not measured)" : "",
+			   drv->aging_init_diff);
 	if (drv->desc->voltage_offset_bits)
 		seq_printf(s, "voltage offsets %d %d %d %d %d uV\n",
 			   drv->voltage_offset_uV[0], drv->voltage_offset_uV[1],
@@ -1755,6 +1940,10 @@ static int cpr3_cpu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = cpr3_cpu_aging_init(drv);
+	if (ret)
+		return ret;
+
 	ret = cpr3_cpu_read_hw_state(drv);
 	if (ret)
 		return ret;
@@ -2063,6 +2252,19 @@ static const struct cpr3_cpu_desc msm8996_cpu_desc = {
 	.mem_acc_mask = GENMASK(4, 0),
 	.mem_acc_low = BIT(4) | (2 << 2) | 2,
 	.tz_clk_ctrl = true,
+	.aging = {
+		.sensor = {
+			.sensor = 11,
+			.bypass_mask = { GENMASK(7, 0) & ~BIT(3) },
+			.gcnt_scale = 1500,
+		},
+		.min_rev = 3,
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 3200,
+		.diff_step = 2,
+		.diff_width = 6,
+	},
 	.ldo = {
 		.max_headroom_uV = 470000,
 		.min_uV = 545000,
@@ -2281,6 +2483,19 @@ static const struct cpr3_cpu_desc msm8996pro_cpu_desc = {
 	.voltage_offset_min_rev = 1,
 	.voltage_offset_step = 10000,
 	.voltage_offset_width = 4,
+	.aging = {
+		.sensor = {
+			.sensor = 11,
+			.bypass_mask = { GENMASK(7, 0) & ~BIT(3) },
+			.gcnt_scale = 1500,
+		},
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 3200,
+		.diff_step = 2,
+		.diff_width = 6,
+		.oloop = true,
+	},
 	.ldo = {
 		.max_headroom_uV = 470000,
 		.min_uV = 545000,

-- 
2.47.3

