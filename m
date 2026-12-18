Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F0A60A380C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7vwuKH8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXbwwKac
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73D7310F2D2;
	Fri, 18 Dec 2026 23:07:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA6CC10F29A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:14 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQkZp2144357
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=; b=F7vwuKH8wnVkG4l1
 0OCrSKaPlPftjDe5z1NemKbfTYf7oAKy4BzrNWKPaCxzlHhn8UW3ugJd31mL4r+C
 Jwn8WKNj53GRsHL5P7qMsYmYaeIByzLq9lqJHd8fwO9/I+zbR4KP+kxnyH6bKj5f
 8b71bsArgIjFFUPqNEM86vZpLYHFROVoAPueiQuO+3ZIcKZowHD92c5pS/Nh3O9S
 ODz0QZCGITKCtqKQCSNJA6eT3VHqwAZhivoTlRQ/1y7kLRurqk8dWvgXyqv+Os8e
 Op7n5o7fViFssQ4gR6QRX69aIgtIVJFA0krJFSwAQP4lVINesWTG7VX5taSRo3Te
 IFwKQQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1evc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94e09c4d687so432033985a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635233; x=1798240033;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
 b=CXbwwKacZtiNg7EaVLbLda/2UO3lWhLTwGszZCXQf6wUBCq5swv8AuCKOTdW4XcJ4J
 U2L6Pm/R2VCLaB6fofgn2oTvKN/MOYrU3ZNj6mG+fW+qSEw0wbbzwOHzNMsDalarFtcg
 fVrt+P5gjvcVwkIRAvvIb4NdJeEeZ4cKug+vy7jNZpPaFJrFcc8/NXo5rddr7mRUMHWN
 hbT4rYO922ZVcgdj9SaU9cbq3dl6nsaYC1B8C4++OwKWJmhoeXayz+fbZu82b5COsjog
 gp2F8YModsONYZ4OAWyTG9+2dAZo4GhD7ZcnLMMIGwh1InbQZ5d/kkcH6YYHthm2w90S
 DIqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635233; x=1798240033;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
 b=ar3CDEJQxiTGCAozi0vq/Nhn/1ykSwrNrpzukvTH56P41pnx7y92QIQL0/WBg0q7Zr
 /ELoiWgAkwetrLEB/67k7a+UnHufvXHONQ/cgvmSRkC9dzErF+0+UQy3UAyaRZp6M6ci
 y8yhr/pTfAn/+mYyNFDTWtvWWte7+xyuQ0kfyX/HPn+u7kd6husXG0O65kfh9I3Daie/
 OJGJF4diTe5IkXQ5JCauhFe1BaO/5NduGYRyykauIteoMZYmhCPKDkr4yvqoQH2gWABy
 qsl6W3h1Rzx4k88m2btV3lYkGw8pQa3P2m1e8TV5DpvbqpCSQ9dGd3Xz5o3lsflq2dCW
 7jIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFPvifSlpH7c9R5K5dH6G43BinVRdDJxB4f6Fd5T9/wM9C9RFDoR4hTGLzpiwFZmMAzjCp90Mm6/Zs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLyobZdfat+WDJzzZElcptOdyTezYI1ti5Alf4Oa3WC05Qawv1
 W8y/M2nsnfpwFIqJ0/Kc6TsuglbxxJAXjoxHLCZNfcnb/v6h1G6piGXZS6ISejg4vjydkQn8jC9
 6lbRYcKBZ2uh/AQK2OK/hwvcvtCnKYXlJooPldAaLghTx1pm0HSOpuPxPh1JtbNqP8y1HkbY=
X-Gm-Gg: AZFdTZdSFywgYR9dplurprZVLPxWkLX9lN4RUVlkwwXUsMNdmDRh3CWSRJ3Ndusp+kV
 e2J0gAwNlO8fifSUwPCJpKfCtXnvZuRo5utvLaR/2slbCedSHPq18w3yCojenrYTxLkHCOu1jnW
 krFmLrPlNkF1UW7um64kDazovi5KJAtxbkMmmwPOHLtFLYnmQwsysV/3EFxINW7C0wrHPCCkiyl
 rVazK0fVD62cSNUCae/WBpWW5Kpquea5+cUcPf5l3Xz9BeqKWUy1ywd6auuH4C4+ZcMv+tqlcXj
 rjA2uILLmYIpL0lIq1/DB6oQN+3MoI7WvMx7pJ16X4zHRahHZiB6mJeZfXghMNla5bH0Wq2RnGK
 HCybTMCYQqB6t9zQ5paxVd5TnzD/u6xvxUR9qj2PLjI6hpDIEK74GAUC6l2Is0oiCspEbO/a4un
 ZHSxRu0ylJ4r+OB829kG1KXvRQQNg5SX0904d+lLilv6OCZyc3m8zx9ZPnaxmXQH1OOghRkRwm
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id
 af79cd13be357-951dcc06a6fmr12207985a.33.1797635232591; 
 Fri, 18 Dec 2026 15:07:12 -0800 (PST)
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id
 af79cd13be357-951dcc06a6fmr12197185a.33.1797635231929; 
 Fri, 18 Dec 2026 15:07:11 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:10 +0200
Subject: [PATCH v16 26/70] pmdomain: qcom: cpr-common: keep the fused
 voltage before rounding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-26-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2735;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AI5rgSC1F9rlQRClmh0Fk89lsi1NeOSiPw8ECAaKWRg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrvVUPvV12kD6tAeE+413XvGKswrwTktJdu
 GeiSbpYGzqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1VolB/9vnXn9fn19OqMPBZ5FAsplkcrBWpa5wnG31p4GpVvWPKYJn463n7xoJkpmmsHZ7KXjnaY
 IXmXMr+k+7auTZ8ReGPtOuzYKgwjkDZvnLcL7wLpGsEr5Rd+Mocj1wzZ16OPfo3Fy4Q6pxJOTxR
 leraecFjnSawro5kpWnzfBfot5wfelJWSdkTtlCeGGD7H78pTe3QrzrD5uEaGB0JNZ7tp4Q9ncH
 WSSW5pdwZpZZdnBikTW4bs1+JMsiLcLNLswcL7UbNMHhP1W6JvUeHR82SpRi5mTgctl19NVAh8Z
 O02c/wmN0u6ERMS7Gb+dbRp8gh1B+Ckfzq1opphwatBANUYy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bca1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=BQIq1DfzP39NVpN6XFsA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: R-rsiRy0z97E8UYp_m-UgUNrzHGw20V-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9ehPi93zmhB8
 EOvSvd0+YtGRWqMvjOHo2R9dPa1nMptzb8z03fwK5p22SAKlMX7tqRrbHGqABqzgaG0+c1DQxWa
 mYrJ1tXmfKGNoPYtaWQa7DQQcrGeeFD917PrnpkQRQcI11ICf3bzjVSE+UYhenpYn8eqG6DOm3u
 3NVcotFkMsHD2AH6ZCaJrkKxFPl5bnf9JJeJCrQKDbhAJTBkR9oMDm8UWr5fG2j0xZnBkaDTvSm
 v0VL0Ri8BnqauFzEc3gsoFq3KedE1WC+/sOZVfOpWHwiuSIzWlm1aZCayBfy0r/LA1Yo+w8lq5+
 LccU020n9FddAEE7nCDkKpDDi33+zSivc53U0WhnnJcpVuAXZRIczwTHJqGtmBfgwgd9hjSudsj
 CamSSgTIJflZsT6bETdAMedP+KQhV/uN4H7NMitRf2xJQJDKCxRlxX9RVauYhZYt1whnA/hjnJc
 Sgr+v/Oep9+a/sJBf4w==
X-Proofpoint-ORIG-GUID: R-rsiRy0z97E8UYp_m-UgUNrzHGw20V-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2KNyoIAhhWZj
 D0IilN9x6dvObjuGkiAEq9RiFJ717wsZWiPhwajecI9tsW3r9sivQ0K+lKFivPsbOep+hsFS96H
 vzpLsSzSN7/9wcR7mjomqxNs1yvyYBM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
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

The vendor CPR drivers interpolate the open-loop voltage of each corner
between the fused voltages as read, and only round the result to a
regulator step and clamp it to the corner's limits. cpr-common rounds
and clamps the fused voltages first, so interpolated corners can end up
a step higher than the vendor driver would put them.

Keep the fused value, with its fixed adjustment, in fused_uV next to the
rounded and clamped uV, for the drivers that interpolate.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +++++-----
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 59831c56abaf..ab29aec1b1e1 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int adj, int step_volt, const char *init_v_efuse,
+			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -68,9 +68,7 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	uV = ref_uV + steps * step_size_uV;
 
 	/* Apply open-loop fixed adjustments to fused values */
-	uV += adj;
-
-	return DIV_ROUND_UP(uV, step_volt) * step_volt;
+	return uV + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
@@ -130,7 +128,7 @@ int cpr_populate_fuse_common(struct device *dev,
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
 			      fdata->ref_uV, fdata->volt_oloop_adjust,
-			      step_volt, cpr_fuse->init_voltage, dev);
+			      cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
@@ -144,6 +142,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	fuse_corner->min_uV = fdata->min_uV;
 	fuse_corner->max_uV = fdata->max_uV;
+	fuse_corner->fused_uV = uV;
+	uV = roundup(uV, step_volt);
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index c512ec4aacee..1f4268b8baf6 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -43,6 +43,8 @@ struct fuse_corner {
 	int min_uV;
 	int max_uV;
 	int uV;
+	/* fused open-loop voltage before rounding and clamping */
+	int fused_uV;
 	int quot;
 	int step_quot;
 	const struct reg_sequence *accs;

-- 
2.47.3

