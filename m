Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6671260A2623
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTFx0J1p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YBZGZNQe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67F8210F2B7;
	Fri, 18 Dec 2026 23:07:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 104CF10F29C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:03 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJR7W5106603
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lBZ7+8d4oS78QbqShMi2/Fr9zCij88g6Ypx+/dWa5hg=; b=jTFx0J1p+kKhMz94
 9I2+dqNlFw/G1s3ZmhTI4QTJmxgGMYB6lpn7pABVRmCbM5TFFnAt3Lx3VTib2mcV
 +OeobmvZzD2g4GUBDFAoQuPS96mOVBRQOnrxvIueFXRwpVUSCGkQNEbkmc6DJSaE
 ZKo9a5BeO36vhjTp7+mGJ2xEJWbU4/WUM1iU+SUdKqm2JT/aVbweVtsgmEgwHBZq
 g38JpuUknzr+kg/axEL1prA+pvlqUaJl2ht/IFV/g77Q2Rl8ryoPc83sagOG7dOn
 A2MDrh6JA5glbjVfbEap2aVHq1X66boONWAZC7qMxbQvRXZyGcU+w0vBB9mxmBgf
 SApAIw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjuu9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:02 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923e8c7d8ebso30260606d6.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635222; x=1798240022;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lBZ7+8d4oS78QbqShMi2/Fr9zCij88g6Ypx+/dWa5hg=;
 b=YBZGZNQeT8QeGVXRc/hjRESNS5GfZtyzdiNa8sqo0EUbPWAvOn5cWGjRM3SsOoQhpp
 G7kSm9ciRetQxIDA5FRukvcbTplcBSpadhTKkKdhJLfnbOTPJQKnUTbvxzKbO2EpT2KO
 12vt7vzRd54HSQX0VfU0mXLqansBIpRlYu2aBIPQElLHLQ36JOwzFHhVEyaeFBPCTCm1
 xqk5HcmVDRSg8LcKqqJydpvyyw6KS11O1LupJKL1pgH1DdYpUMPUPBS+THmGXYE99X6x
 GHXZcGrzFxKNC4NbKAeEoouMGPi7zzkHvAniYEZ0hL2E4LRQMpK7YPDnoBdiY+Um9LhH
 vfow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635222; x=1798240022;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lBZ7+8d4oS78QbqShMi2/Fr9zCij88g6Ypx+/dWa5hg=;
 b=yrhxW280A7abOdrTA5O7xhunxympMiw/Lj8xSYg81g9+ytTe5mFaxnPDBoskUM5HE/
 2+fa4t557NDZDwKoMaaP9twnQhjqBEZlOsI0j9pSRgst1b5ZOlaUpdauNGvPQCxoau+g
 OUhadeJU4ddxfdeP11B26ZzP5GhsiAj4rykyz43hsstLg2laFfl1IceklQ2ePXhn3dEd
 4x91W60n3KK9+Y3Ig4vAvavINwlaw5Gb7rWfDCExibKEh10IpPp/vvn4QsusMCB6aLuL
 SPiJe6MlgL3V/QfzNgqb7y0DLtrmccoHhr7J9zw8VbFbhWW6wfgo2R4p8dUmysCO+ufo
 82Fg==
X-Forwarded-Encrypted: i=1;
 AL+hErG1aRHB6RSAqZDqH8QyqSRe76P2J9aAg1/hLFaRrBvrOh+jcylouGF/9eWm/cXWFx0X8PBUxu2F5V0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHSGzIGsmcoKvwVoHgMAz1Blg03OOK27LfZ3MtPzwmbKS8pGB1Z
 M/JkzJ1InnSEIZ+QmYbYWjLGXqkKFurFvpO/FRu/bcFrfzvNeQfaoWfU2/jD9EdJujz34we86L8
 BmXz0UgvK2VyuxBqd0AQPByjy8HIwl5/02yoaw0YgL7dgTCzcorKw8HfDbLVv/fmyA+uJVdY=
X-Gm-Gg: AZFdTZe0i3H/tjTcMx/F6yT0McPLTp2iSadA6M0VdLbT+guRMLB8KKH41sr3vRliZ+v
 wibzmngSywRkEU+PedxA+dTk/2x+29VuEyuitNOy4aUf2BzKKreHqSrboJ3FzrUKSrf9Y9BacSI
 iedIRHzQz44FO52IA97CoX4NV0h+/WG19SsJDB4mbiwAXD9p/FP5ISpXmVzyzMkxCpB6P1LqNrv
 Re+cKFpH13yR+FVESuEkc5dWe62J80TK8d0J+raJDK0pXuXmFDkS98tL1u718yAWcD9qFIFvdFU
 pUpap7v8IWRXbOeGtpf0ztMAzzkpoOjqJIKMFbyQQA6aP0nyghBghXX1a+4UB9MCnisIik7BXQU
 nvjd9hmb43XfPxSyX32toDmmO4Cd70DJUBeaBbb9zqtebiv0lRuMjoViJ0vBj2RdHyJJX0G5JiG
 1FXlq/Pi/gan+CGo9TISlEfS2XZUEJZXUQq7vGRxqI+IEr/uyZqhRyYrO2bUIAvvvkmAkP+QFV
X-Received: by 2002:a05:620a:40ce:b0:94c:945c:9a10 with SMTP id
 af79cd13be357-951dd7a27d3mr8882385a.50.1797635221697; 
 Fri, 18 Dec 2026 15:07:01 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:94c:945c:9a10 with SMTP id
 af79cd13be357-951dd7a27d3mr8870485a.50.1797635220925; 
 Fri, 18 Dec 2026 15:07:00 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:06 +0200
Subject: [PATCH v16 22/70] pmdomain: qcom: cpr-common: Add threads support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-22-1c47a84870e3@oss.qualcomm.com>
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
 Krzysztof Kozlowski <krzk@kernel.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5741;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QMwbSnPDRggi4j6B+i8OIzL44dPzPCy9SFR2UxWoy/g=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHs3rDbvvqDiFbry3l+HHZd7XkzL/Hb3Mn5bj/m7P8
 7tHCr7s6GQ0ZmFg5GKQFVNk8SlomRqzKTnsw46p9TCDWJlApjBwcQrARJ5wsv9Ta3TMnt9ZmT1d
 Vra0c237S6OL4b+kGiNTKnWXJCqtnaw2M7u/sV3YaoOxk0veik+fHmkvvv5gRSznwunMHvEaAQm
 OeV+9dYI2VkV2Vh3Z7iVWx7pn7rTesJvt74VEZNnWiLvbvXn9r3fOV8egtujGP/VtU/dy2j3+Nu
 mKdLXzlwDpFvNfSlODPwu6Pg81UZ2cldhvuLd8B/vLw21NgRe86is3bVKd4MQex1Zswx39y6zmk
 srbh/Gfbz9YZiDqfNYkbYlXj+YzrUOTn7sp/Sq+uatpQd+tKeY7rUr4NO51PvRa6bH91KSCkF28
 Bj++R0v4O3ALl4axSGgp1iZE3rdIP3DKyOlKlHGtxoqpAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: yIoAhX5qvkiy5ZOdEv0C8AWCHa8AZhOq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9jWjnRmGE8Cg
 ExvEHExdH496gwjtjEWLpHRV1omkzCv03+3hQAs+ea13XUyN06O+aF9dOFhiyoIe2S5FveShkjj
 xZFDYMTueJOPSgO/Yaq6xc5k641yDasfK7BEecH4cBUeHZ8Csxf3q13jKsHpwvXAuwlsffU1g05
 4XeKAawGBad/vucqdQNhw2sazEOZ5PtGxfJbIOc/GiqFaIPxWHMMqhNaXdg0Bd77Z29YWjkrg/o
 3V7sv18gh3xLmDrVFYVJmfnwLcYZJZ7jPaqCkdFq2h06HzxifLbRTqUTZEqOF4wQ8GnAeXfoWYG
 7yZS/20z9ijBQe5xKBq9hZ6t0wlUXBpIcgT/uuz+biCICMUKQpH4cyeuPFeBhspzE5CQ4nXh/T2
 lSnR5Vbcm/wH8429hFLOzuCkoTE5Wdzw1exfFQP5K6EtKU4gA2oxjUu8kdyuZk1uEyoBT1Yf6eG
 LnWKTYqLuLaIsIfy44g==
X-Proofpoint-ORIG-GUID: yIoAhX5qvkiy5ZOdEv0C8AWCHa8AZhOq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX66M3aTVciAQP
 DBlilp51QUddTW6chChpPeemNtekpnYNioj1zxSrQRRjLYoWvBn1Vp0XbeNGS0tE1JOB3nrS0JL
 VxWxazHwH5/rzgT/ZXsbczGht4RMs3w=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc97 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=1CSOT9yMBypedEq0jGMA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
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

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

Add support for parsing per-CPR-thread data in preparation for introducing
CPR3+ support.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 29 ++++++++++++++++++-----------
 drivers/pmdomain/qcom/cpr-common.h |  8 ++++++--
 drivers/pmdomain/qcom/cpr.c        |  4 ++--
 3 files changed, 26 insertions(+), 15 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 50c27d5e14d0..658c4ab38c51 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -73,35 +73,42 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
-const struct cpr_fuse *cpr_get_fuses(struct device *dev,
+const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
 				     unsigned int num_fuse_corners)
 {
 	struct cpr_fuse *fuses;
-	int i;
+	char cpr_name[11]; /* length of "cpr" + length of UINT_MAX (7) + \0 */
+	unsigned int i;
 
 	fuses = devm_kzalloc_objs(dev, *fuses, num_fuse_corners);
 	if (!fuses)
 		return ERR_PTR(-ENOMEM);
 
+	/* Support legacy bindings */
+	if (tid == UINT_MAX)
+		snprintf(cpr_name, sizeof(cpr_name), "cpr");
+	else
+		snprintf(cpr_name, sizeof(cpr_name), "cpr%d", tid);
+
 	for (i = 0; i < num_fuse_corners; i++) {
-		char tbuf[32];
+		char tbuf[50];
 
-		snprintf(tbuf, 32, "cpr_ring_osc%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_ring_osc%d", cpr_name, i + 1);
 		fuses[i].ring_osc = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].ring_osc)
 			return ERR_PTR(-ENOMEM);
 
-		snprintf(tbuf, 32, "cpr_init_voltage%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_init_voltage%d", cpr_name, i + 1);
 		fuses[i].init_voltage = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].init_voltage)
 			return ERR_PTR(-ENOMEM);
 
-		snprintf(tbuf, 32, "cpr_quotient%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_quotient%d", cpr_name, i + 1);
 		fuses[i].quotient = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].quotient)
 			return ERR_PTR(-ENOMEM);
 
-		snprintf(tbuf, 32, "cpr_quotient_offset%d", i + 1);
+		snprintf(tbuf, sizeof(tbuf), "%s_quotient_offset%d", cpr_name, i + 1);
 		fuses[i].quotient_offset = devm_kstrdup(dev, tbuf, GFP_KERNEL);
 		if (!fuses[i].quotient_offset)
 			return ERR_PTR(-ENOMEM);
@@ -202,15 +209,15 @@ struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 }
 EXPORT_SYMBOL_GPL(cpr_find_initial_corner);
 
-unsigned int cpr_get_fuse_corner(struct dev_pm_opp *opp)
+unsigned int cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid)
 {
 	struct device_node *np;
 	unsigned int fuse_corner = 0;
 
 	np = dev_pm_opp_get_of_node(opp);
-	if (of_property_read_u32(np, "qcom,opp-fuse-level", &fuse_corner))
-		pr_err("%s: missing 'qcom,opp-fuse-level' property\n",
-		       __func__);
+	if (of_property_read_u32_index(np, "qcom,opp-fuse-level", tid, &fuse_corner))
+		pr_err("%s: missing 'qcom,opp-fuse-level[%u]' property\n",
+		       __func__, tid);
 
 	of_node_put(np);
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index e52509e99694..6919e7802483 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,9 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int range_uV;
+	/* fuse volt: closed/open loop */
+	int volt_cloop_adjust;
 	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
@@ -55,6 +58,7 @@ struct corner {
 	u32 save_ctl;
 	u32 save_irq;
 	u64 freq;
+	bool is_open_loop;
 	struct fuse_corner *fuse_corner;
 };
 
@@ -81,7 +85,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 			      struct fuse_corner *fuse_corner,
 			      const struct cpr_fuse *cpr_fuse,
 			      int num_fuse_corners);
-const struct cpr_fuse *cpr_get_fuses(struct device *dev,
+const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
 				     unsigned int num_fuse_corners);
 int cpr_populate_fuse_common(struct device *dev,
 			     struct fuse_corner_data *fdata,
@@ -91,7 +95,7 @@ int cpr_populate_fuse_common(struct device *dev,
 			     int init_v_step);
 struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
-u32 cpr_get_fuse_corner(struct dev_pm_opp *opp);
+u32 cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid);
 u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index dae9476efc00..d92da79caee8 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -836,7 +836,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 		opp = dev_pm_opp_find_level_exact(&drv->pd.dev, level);
 		if (IS_ERR(opp))
 			return -EINVAL;
-		fc = cpr_get_fuse_corner(opp);
+		fc = cpr_get_fuse_corner(opp, 0);
 		if (!fc) {
 			dev_pm_opp_put(opp);
 			return -EINVAL;
@@ -1294,7 +1294,7 @@ static int cpr_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	drv->cpr_fuses = cpr_get_fuses(drv->dev, desc->num_fuse_corners);
+	drv->cpr_fuses = cpr_get_fuses(drv->dev, UINT_MAX, desc->num_fuse_corners);
 	if (IS_ERR(drv->cpr_fuses))
 		return PTR_ERR(drv->cpr_fuses);
 

-- 
2.47.3

