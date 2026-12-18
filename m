Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E80606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TthcdL1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kI4x6n0p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4DA5113AC1;
	Fri, 18 Dec 2026 23:08:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9929410F2AD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:47 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJXSX83158830
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=; b=TthcdL1QPMLLaFEd
 K9ixzosaHQT199Y8gvzm+RkfI8tR6ijqxSby6yA+m2irKkP/uUDC0GiFoWd2RbTu
 eqErJhjd3d1Bv3SQaqsP82fQgdN0oIrFfGc1qCupTa+uUJDkHB/8evb2xhuVlxq1
 0H6GAhZ3M2hpe5XynyZ7bOucS8BJ2Q1Fx6+mQyI8QToLAvugJCN0aq9UNVzpkhBM
 mENr47HjZe2WGvmmwYspN7R+1t8C8/X/yq5/cSAaT3UZY9fD0URkOPyKaG9jzdql
 sWfh7SCQKDLHq3Gboc9vXo0MxsZno6jpZNsVx/vHZWjNzf03kV6lkvKrvvaUzUIX
 zKtQpQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8m78-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94cf0da7f56so592325985a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635266; x=1798240066;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
 b=kI4x6n0phjdlPckyvQjEbT6mSOzj8d/VS7ogCY8EZ1uR0lJMkrsDsSvg6PO5boTAhy
 QWtT94hBKUy2v0Uk5QfCuHucbXE8erc2RfU8eY6UCV4k85rMcbQZf7JYibji2rWiFRy9
 oPiuhoLpgEVkki9YmPGkf5iJWHx3bIeATS+a141JvI2EtdZFPl1Vta0T6PZ8HFWSmqWP
 oKxMKfNMEdvLR5Sj9SZn+oDgl1ngtnIEJEKJJ7rV5ETiG5AjOcWPy34PAXl0GEFHKuPO
 yhrE8qrgbQJE1Iq5B6vZY6Qhm8pmgq1t1OLPuCtsIpryXvhNeSA5hXSvz0ece8zPhzqS
 M1lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635266; x=1798240066;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
 b=i9+qSwNJnOUzD++gOZPl+waQ1eJFTRQb/IB877rHrtYI7OjkXvbYa93xv+YWtgITfI
 up3hbv+ncqVP4+YYVcGePEFUfrCGRi4HJtC6jc7OmIcnwdCyKcmi+a2x1e8+pezPeAGd
 kbOMtLtlQF8mscFYIlZHPpbkcZ1jOV70CJPEYgdkQ+3G2sZOxVrMPtN2aOTthlfheYZb
 eWBBAKLdcsGCiIpojBCRWWlVLbZf2/XUNslRzFdNVf7obcvFxFQuiiIF99U/Otwpm+s5
 jeWjptIGDeGkzr3nVQcdraQxFzLkZAHrVo3S9GyPNWpntbiyOrlVpXmpMVY/v27aZKFm
 JPmw==
X-Forwarded-Encrypted: i=1;
 AL+hErEmOMKdgAIXHH6tdsym6rZPQEudMRAVV8IURfiS3uA8omE0Myu4bxLQG694XP1Ht5jxfnR/9ufLmt0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHrQuPRq4+XK3DkdugeMskiN7lpYyDBeEdc63u/t2LCGOgtEKsh
 xhMNTHzwEOBmpSPAz3RWYagtkBclu/Q/riMl3EZWrGLKM9y5+YjCBh53ClLiRS+XMmyu8J2zlk3
 7Ce5+vkXNdYspzHIVi5JWhG2Hs7Yn3Bij0SE03cc6xKSUSrYT/zI4Q9WFKzFHWuGOs9RjNlg=
X-Gm-Gg: AZFdTZfG1nwJcNm1XQWrjZ36JR3qS0Y9TgC8DjfbxM9tIhaUV/24PAPn3DXOjQfcV0o
 IpSz0RdH3PC0BzRdNKmoduzoFGpm0VumdeH4DV9YR2jMID9IeDR0166//Me0K5JyEze76HCYU6g
 66TwBzcjpBGXZnCiVFDdYtFSz3HHIjeT2Y0EL+ImRDKuDVh52V44FM7EUOb4c3xcWKeDhHD533n
 dr4OaQed/JDVPcAYDWSa+tP4/wGwehuwO8J5djChlTd9jUBa+1OZ3+7UIUxmDbHE+YPJLQpulgh
 rsYIuZhvI0aUaupEWOsKS27HnrIQrsdoyhm5rAWx0/1pvvuz0Zq/cE3M9K4lzpGO1Y9ukZ+NqjD
 ejP0/ZYPeiqy9VR/hvMC4TOrHpgIqUA/cE10XsUbYI849BuFZOwKO/QGzUiIoWiyPanYnDu8asB
 aHTJLG62tlzVr9O+wwQ44+itI+PJYrl9ZyNuDSh7QAll56I70no7BSY2mrUSV40wzYCVk6nX8E
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id
 d75a77b69052e-5606a51c6c0mr1018801cf.42.1797635265898; 
 Fri, 18 Dec 2026 15:07:45 -0800 (PST)
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id
 d75a77b69052e-5606a51c6c0mr1018231cf.42.1797635265457; 
 Fri, 18 Dec 2026 15:07:45 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:24 +0200
Subject: [PATCH v16 40/70] pmdomain: qcom: cpr3-gfx: interpolate the
 MSM8996 open-loop voltages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-40-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHpuTdWUEWSvOTssEkaLAtYdDobOrYVB/S56gkGcxQk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw0L7ZhR1odl7oBXzgL9/qt+fvS1eEyzycz4
 jdfX34pOQeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NAAKCRCLPIo+Aiko
 1aXSB/0a69KMG+Ct9vOzh5dnlv+ZED/4zQhfCdHlv1CGUq6iReZki2iWjuSSbdWakOqHzyRdiZ6
 Qoee2ji7QqyjT78fD/v9IQDIz3CkJ+1Fg1Hyt4rzesYmewu2gduq/aLqiJlwFiWwLmVIU1uezWc
 k2YpM1Dh6F2frELp9Tz/3XvxbRB0j2nvXhtzPSlfOhRG9PrNEh8sq+3HcV6zuu98OKEEC+HxuSi
 BMSWfGTMlQ60h/qUE87ukBJPGrCd/VbjhNPAX7ZFvK7+oQKs9VjxJO1XmpcauKx1RAmqS+8v/qX
 l4PFIQmz4TQ71M9tZ5noba64ivDR33fEMX7QdGRLmfsrnnMv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: N5KhDf43RtPSAtC_uLe4Y9wxrB5to1vF
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bcc3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=OPWHjpX3Lb4__j16PEoA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: N5KhDf43RtPSAtC_uLe4Y9wxrB5to1vF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3lhY1bfUeAj9
 9tiBeMNcfwpfIaGi/Zd+arFqsgrs2h+zd1ulJMbUieWwZSMUabNhX1o3trVUbCbOlVUAS7biPia
 7DTHxsvMumtFHW9fual4UvdLMMcMmJ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4HUicJdl2oKs
 BmlfTcGZn1QEDWnWYF1y2Vyi7Jt+0iFRd7QW8Xav+9PWpNQnyNwFQJzo/OLiZH/J/Zsp8KXSA71
 0jHcx5jZl5yu/kq+1J0/4679lvtT20CyfUKC4ZKENuO4O4VTADLpbHpXizLZUg5Ta6/myhOAMHs
 rl7JaA616NAyz15QCd7A4Wk6uM1d8BJfX+wWbFLmxrjxClnh1qDyMcaIOt1w5LuAJubAMD4aeK2
 d/SfWdJE7MD38T0xIvJ+vsQghzbdmINBFLMAsGkaAUo9fmWQh+MxVxlWpUK4I3ELE6zHc4j0gSV
 ohLy0TnXAuafOysx+R/l4/kXLe31D7A0rpjMvSCyuiJak4H/cNdI9MFYQtsO39xWwt7h4NL74cv
 5SF/hyQz1FgV9C7klFmkaDHbFYuaWfJtMWwMAKL8+QKCWwvBmxkGZWCTnUcc0O4aZ0F1IB9LDQK
 Vb7zNRBVwn8e/6N148Q==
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

MSM8996 and MSM8996Pro run every corner at the open-loop voltage of the
highest corner of its fuse corner, with the fuse corner limit as the
ceiling. The corners below the top of a fuse corner run too high: at
214 MHz the voltage may reach 745 mV, where the vendor kernel never
goes above 670 mV.

The vendor kernel interpolates the open-loop voltages between the fuse
corners on both, and caps each corner with its own ceiling, the same as
on MSM8998. Do the same, with the vendor ceilings.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index d0322ac87121..e45c3fed4984 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -928,6 +928,17 @@ static const int msm8996_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -70000,      0,      0,      0 },
 };
 
+/* One row per fusing revision group */
+static const int msm8996_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+};
+
+static const int msm8996pro_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000, 1065000,
+};
+
 static const int msm8996pro_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -85000, -15000, -15000, -40000 },
 };
@@ -1098,6 +1109,9 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
+	.num_corners = ARRAY_SIZE(msm8996_gfx_level_fuse_corner),
+	.ceiling = msm8996_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996_gfx_cl_desc,
 	.aging = {
 		.sensor = {
@@ -1202,6 +1216,9 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.num_corners = ARRAY_SIZE(msm8996pro_gfx_level_fuse_corner),
+	.ceiling = msm8996pro_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {

-- 
2.47.3

