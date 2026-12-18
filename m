Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1F2606A338
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jiOIcsKg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=US0Rv3JJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2778610F2A3;
	Fri, 18 Dec 2026 23:08:05 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CEAE10F29A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:26 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQeiM665661
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=; b=jiOIcsKgkGnJhBDQ
 lBJgu6825uWmB0BGLjEoJiKfugB9j1xZotxG4ijhCEFX4BqvfMpiFo6ePzh49OLc
 MN6kmwg7IIUcjRTKTBMQUM/UkUOyOrH2J6YqLYhS5/wkR3n+DDgOLYLVD3iBsJ4L
 RqbWgOSeHHjJSJmHoYcRJe9cjV9vDgiGrtWD/fW6C/9pSauqx8d9ArClN47IDgf0
 rLdBDtPb3bqxY/Pmqj5xfW0Q9OCFPXhbRqIJwjlAeE52A5FG7sAqvfdeq1BbtKgd
 is9GFDtNHx8lNfw4xEMwPwB9VLuA8whwGQVqNdgNLrvWf8o/g0s7kEHpF6Jc8c5t
 TVbbHw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6w8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94c91069873so517213485a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635245; x=1798240045;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
 b=US0Rv3JJqKjPgw7KtkgMA5WcLrvdIOkbwt0Qxjfi95V8WwZVm/jc/xaJugMHBT3vbo
 n6YYHA69B6gBrxWx8jkXXwYsrFSEKN9DcT1s4un972DmTqrfCV7p9X5EUOZCumMraUgx
 m0Rt8+nQnMGZyOTcgjfT45o5ZSNdqwwsEO36lIwam/wLjQjPYPfxZQT2J+S1V5yNTuvb
 U+uQyCP16uaNVVvJkx8qDjBNevVhon5mFtyTGXoDnKYzBcGWJ3dimojgWneCLeTd+ZtF
 A3Mn0O3I6Z8R5Fns/7O4i0+nzk5zJdUbKyjzvOoSqSVBlkoK7IJICm/xwhS00H40KNAD
 9ltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635245; x=1798240045;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
 b=TGzEfRKlvLotSC3bEWH5R9w2CbYFKx9OBm2LpFMDrV9X3WrpVI4Eia/OpurjChYC9n
 niYXgy1KiZyuKOJlkVcHukOqooxmOunmuxSLnZoZ1IW8prp1UxzlSqRwA0BsQOBFHsZF
 vAgiRDqKUzRVCAn19T7gK58kEbrL36GrvpMqPhDH94AXDnvIq9DrPmMEQPSYMyAgOuNz
 CSDkeEvA6RgzDiM7TKEjTgzbqtS6lW5gKYRS4uSLYk9Q+lsw40YCv/JYR4jQPvZFckmI
 T0tC+BWCtqnlsm6b1cqV/i5gQHV5R1dkV9KGYoyToXLENJcAAJdtaa+/7oFP/Vub03NN
 1V0w==
X-Forwarded-Encrypted: i=1;
 AL+hErHzsSAAsk0psvAiPovNsIQEQb5YABaswF2WAG7192/Ss6m2vDdMn2tPJLkhFXkPDqpH4hY4396FjJI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFRsRR+Y2eSAqrq1uzdjjv8m4gcFCmkzASoJtBOp1RuEefESPMR
 NFvA7YermTEOVLK19vTZIZfgIWli3y0GG6V5hnrB/liBiOOwAorvZkvlnv+Xa02q5mQgsosdP62
 hu5z0z1lMhg57Vv/gVK8nifYqXbypt/eOxC5ESzQnr5PJ0ISQMLr0wY8bu6KTg/sjFPY9Oyw=
X-Gm-Gg: AZFdTZcAWMVCCCGCAjd4JV6z3vRTFWvUUpdUGVwr1BSXAQqFXTEDhhDQZRGZizokIM3
 B0kwnKXFreNl7+NaeP9zU06lQmsWjHz3AiLUQSmD2LE3oy2BhmwQZQ+23Wl3w6G8VxzdDu3RSwo
 1izTZy4EAbaAs5QYaZn+mC4bf27T5p590uzvF8nA6SDaXGc+d/TzUhoXbhTSWZMn/2svuFCdiiH
 fuSOfPcKGShEw9m35W4TyCALp///AysIbssRwGMyHKIfZdQRw04SjLW5wDFPPn+1QceFFPazAn2
 0NFUpLyFVAO23Bgfnd0OL7JqouTZC+m8A7b7/xa7j/0aqtPKVWLFIZHuQeYfBIh8P53ji1t5oTg
 nPQB5yyhER/eX9yB+clNqfUT0Us7gGFH6XYhr3+6IitENks4EHorCM19HE9H+g/yUOuzwoZtudQ
 pI09yACP3aC8ulBBBshcLX2qSXJQ2VlS4yTPEzEItwI2S5UC96UylR9WtHoEAt+yyix8el8a+R
X-Received: by 2002:a05:620a:4550:b0:94a:cf7e:3d0 with SMTP id
 af79cd13be357-951dc72b485mr11335385a.26.1797635244742; 
 Fri, 18 Dec 2026 15:07:24 -0800 (PST)
X-Received: by 2002:a05:620a:4550:b0:94a:cf7e:3d0 with SMTP id
 af79cd13be357-951dc72b485mr11323885a.26.1797635244055; 
 Fri, 18 Dec 2026 15:07:24 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:14 +0200
Subject: [PATCH v16 30/70] pmdomain: qcom: cpr-common: add the corner
 threshold restriction
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-30-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2180;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=pSq13Snovegijqn3/GbVqTnoHKkcMbRgSTb27uJFNZk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwuD2eiU0ipmVLrXsxRmsc51/pjD2Cx3VV+V
 oiW+smWJ3KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LgAKCRCLPIo+Aiko
 1ZahB/9BMeyysOVQxxvMYE5bS+5+JRZIPB9uRwDFWbjWp/4S1IEjnFjknK1rKlRdYON5EWJeuSE
 mpzqdrIfy2Hz2V1birvj7MllKw71oT2vkmSuo67yPlzZpnd+KmLo5qXpxEY9/COIXYPCGVNCTyi
 pS4kSWykrj8TgpM+eGnIMmFe0V8PE/dvSh3oFIJ5RvvpDNH0hrVjUqER9cl0pB6j0M/J+f83cA5
 rxp1o9Q168eUSX7uFB0/blJHwvzE2BfG62zihroMqOBVH+x7zy0olx5/+w3Eydb4Q36gVjFC/FX
 Z/8qDQHuQmT0aKLy41pNwLWWVDbgm0WBB1gC82J0dhbj+nNY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bcad cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=i4JxwNjBNGTLWFtv6fsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8mEVbml5Oy1c
 kxRfhFwH6smoOYOHqGwowPhQ8JFkSq0wGg/NTp1gbykX1yq9gxFp9rYE8JG9lSqCcQywqSoDM06
 yVPnFiucOg7EM3h4id8xMpojkLncW1wpurMz5uN61edAQMaF9BoFqHat8CHvk9vVBiMxZtECuaX
 hN5zY051J+5Kw7VvOSrXXVePrmazwfx/Z4TbeOcSWWy9v1TEXyRnPGA2H7mHXGd+5htWIGJ61/a
 dNyZivLw4VKsd3Fwjzz+bbKkpKbjG3ugWSp3tbbXHFaQu31DN+TIJ/WP/rtuxYxZ2rZWBuWR44S
 XbsS9IMBdX8/3WX/6dFiGtvUnDABZlkbpsm8DXWxcHOY0TTci2MAB5xXIF2buj9Uxi90UFWhw1N
 xjg4o119+8r4uaZ1FVVcjUSUwKNwJpX5SpyxzCDLcyQlooihg31Ho7OLDsYsvEfp4cDn2u8mmqH
 bn9U7OV+PR73WIAT6AQ==
X-Proofpoint-ORIG-GUID: ms-BvcklCECmX5iLbbckxDrosyBFDY1q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7eAI2JjzAD27
 5n8UNkwX6NuCDW6I03eCdSSWLdoAPEwdWF0UNytAjqqaBt9tWPsxjLSVXJ7zpkorKHP++bjyNJs
 GjmxxdY8ja+hQLlpZdebzPMi7Yy1TSk=
X-Proofpoint-GUID: ms-BvcklCECmX5iLbbckxDrosyBFDY1q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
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

The vendor drivers keep each corner's voltage range on one side of the
APM and mem-acc thresholds: a corner running at or above a threshold
gets its floor raised to it, less the hysteresis, and one below it gets
its ceiling a step under it. The CPRh and the GFX CPR3 drivers that
follow both need this.

Add the helper to cpr-common.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 17 +++++++++++++++++
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 19 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 7a44cd6ee00a..d028dadabef7 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -396,6 +396,23 @@ int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 }
 EXPORT_SYMBOL_GPL(cpr_check_vreg_constraints);
 
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step)
+{
+	if (threshold > corner->min_uV && threshold <= corner->max_uV) {
+		if (corner->uV >= threshold) {
+			corner->min_uV = max(corner->min_uV,
+					     threshold - hysteresis);
+			if (corner->min_uV > corner->uV)
+				corner->uV = corner->min_uV;
+		} else {
+			corner->max_uV = threshold;
+			corner->max_uV -= step;
+		}
+	}
+}
+EXPORT_SYMBOL_GPL(cpr_restrict_corner);
+
 static void cpr3_write(struct cpr3_loop *loop, u32 offset, u32 value)
 {
 	writel(value, loop->base + offset);
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 1e410803bcad..f01bf0dd8358 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -115,6 +115,8 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata);
 int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 			       struct fuse_corner *f);
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step);
 
 /*
  * Voltage of a fuse holding a sign-magnitude number of steps from the

-- 
2.47.3

