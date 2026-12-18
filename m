Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34682606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULw54aDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNK6N/Rd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3A2D10F28A;
	Fri, 18 Dec 2026 23:06:46 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41AFA10F284
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:30 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQZVf2144207
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=; b=ULw54aDoJCdRWaL8
 E2hNzbMj9mvKUg8iM+lgbng4bo5OpS4eMlbqjVrd/MjCD5jZtwZDxJHJnzViKn22
 lFUk/xE6aXB+Lq3z7X0/aVQsu0wXw0RbTkoR5ApZNaApk2huizhPvxOwVolhW2MZ
 Qa5oGcBuSnoBJaERzuDbwAGwY1XWjs7woygSiWWvTmkbuu4pae71+13r0Hpjf529
 GuvDEqMKE1F6B3pmYjf0hwFpUsM+390CQAx7cpd8WoB1c6ze/OTNQ7reTZAseZ+F
 AtCky2lJyncJy4+TD0CULt1DolboyZq71t+6Gs8fZq7hNz75iS2lhHausGOoVoqi
 hpvWkA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1ep4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f37c94ceeso222030085a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635189; x=1798239989;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
 b=WNK6N/RdK3KepW7dRkyMTrUjpMDl7/sLrEip5IzZVEOf9431Gd6mjvoH18u1zdzcJO
 U28Fs69z14nkfhmQiGgiTT6EL9i4kelKZLbPLrT4NycnTU5wvYwegDBy035Q28vU3VUg
 Ovg4H+FZmYZSRJQcodwujKfo/+ZF+tmKWDEGFjCgKACANBurd/udLAXQcoFG5hotiVjZ
 igt0+tkHIEsMT7EGqwCLnzep0K/rryMha9g2Px1JGQfoVQ3VcRHMOYnOApf4gfThSirU
 9KYQpht7P4EvCIbPq+X/xG7L3A+3cWU9h90S3o2dAMYjjhP4xjfmP3EcU2YwXrhPD2v5
 6C9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635189; x=1798239989;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
 b=F33ad2EMYTRzs2B0LnfPCnN7acqjg+kofqiGRPd6qGQ6SBe4N+UfDCmp8vtHc6HqZH
 bZoz/wFJ0K32TVRujebAUuco1GMnjAq2D1+3C6s2ZubNedLG50MouTSU9YwHJvBpLogr
 bM42X1aXnuA7zxBHpUrMkdvxIfBQJnGZklWaXt9F+GrUiRbYKu2O8zSDdKtDzccuxLhw
 rrS5lGQaKM543qVoBmhP3SimnCjQkzocKesgwV3p1zP8JC/UWtRg4js4ZNuGPsBBhIRM
 Dww4ed21hg53rGVqCwJe1DS0W7pOxZQJltxfTQ+PoRmJ1l9j8FqUSLlJTxrdkeWG50qi
 fNyg==
X-Forwarded-Encrypted: i=1;
 AL+hErGClE3ySJ4ocmT40XAfO4tM9YfVq0kOgGRx6o1eZMer2sIccngmKw8erLyexLoCz4ccQ6SvKgdpJRE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHFbGptgy/gKJG8tJ/e5PewZYEbHIkzzHJ+BTTDdjluSnp+gLk8
 35eI8WRbcDRE1MyX48/q1nhL1wa6DOqv/CArurqeV3fr7SM3sBXdfiYzwJbuv3N0k+xkCZW2jo4
 OPFb4UJn9Mi61SfsRYkotTMjMezDbVn/JaEvKVAlS1k2cDUwNyKLU0MKRqlznlZprKfGNHao=
X-Gm-Gg: AZFdTZdFBapmfsjm4riXbZSCROPSSV7j7xEn5xg4kmX2/2IyiqkggEA3uRVGdLsTcOZ
 RAT/RUCSHsv2W/WYwiXD6RZHpcRbT+byzu5HqshfhEHbJc4J9EQUiZ+jWsnWafdtgzOoKoYlu1n
 IHjuxy4YR8c/fR8DWtQ3KAePhN7WWYpp2442Vm1L511hxbZy5qrsZgN+LHHOLnK4fInkxSPyEzx
 qTB5oN0jRr656XLeDFGIWWhzg9lGZgGNjWMfb1QHF1p1VdeOXalY5hj/ceci6byz7JIhuljze9m
 /fr6vdfFFcGOI3vyLqfToY3jnHZBauVPQTQWPoxa+T/rQ3U2lD2ZtWCjNpZ8TUmjXDzJ5sMW82D
 onpafb1ggg53I04JfpIZL/qug8E3rAuEY6nawqsJiyj8CWPlb+6J3H1ScIXuenBgircgHCV9fFj
 ZHNQcueL1TgdQhW2lVH8m/L/BK6idB0r5jDzXWmeFgvey63FJ0toBd71NpbU+EQmVStZwkoh+I
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id
 af79cd13be357-9515ca08759mr308919285a.33.1797635188534; 
 Fri, 18 Dec 2026 15:06:28 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id
 af79cd13be357-9515ca08759mr308915085a.33.1797635187969; 
 Fri, 18 Dec 2026 15:06:27 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:55 +0200
Subject: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-11-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1998;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jd8Lb37q9OnsShQq78U+mn6GW96V4daOP09QZnIGV7E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwjasgfsm/3fhy2MbKTi+RGz7Y3gmC+ojVGf
 RGAsLRHn4uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1SsJB/0YrC29T05/jwqsYEGh1IM3cxIfP1oL7gUnob3UQnKbHhnftKYcLrdlpI3/YTlLDb4Pj0S
 pBAZgLbimz5KobR3JFMvJiwMzdH4xVEVJLf7qwPilYaoBy9sZ0N+IEDGSxx/sBjUdUTvnfqHPGO
 qMfUfX9+qLiRst+W+2uqxvlGPlISQN86cL8oExxKb44stDqZlpflxeGy+ZkuiF29qbP/cBtNZgE
 iGEZfbLqd7JHE3dpB6GSsjEFcBAOSt+YGmeKfT5cuiqd9vGcRiKcC2GE3xui+98lSp6Ru97Vxzx
 z6OwRDa2cHk5eYKx6qTA00gkTzqz80DA82VdIsvMHw78Gjdz
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc75 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yFs_bUkeSZloGyPmVYIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: MQHZXz1k5GdW1Jf0CmEMs2AOFyfts5dW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXx840O7djnnDC
 NEh/qh6sh9VWtJNs3q1mEUJNBwCNwyH8qk9AMBQD/awlE+FsA62mwXUpOfAFI0POAdtYtvju69r
 pj9CtaoFZX8sy/oLse1C9JMVJqJxcsFdXHi/6ynQEikwdKf9f25418gAKH8MzqPaxmxUS15bUo+
 P3d69ClwxgBgbz0szVEciHPO0+dsTVgzvWIcZLT2bIphzoWj6adx/UfRd6+TE9dahQS3+FHJmbe
 0EX6u1hcW5LHe2mtG9VXs/d6zWPDhqmwd0ir19MD1iYSmm0TwFAru32kOpbtBlffQZUoCkA+7eO
 jgkPf2AhNAcAYxvWL7KOFkMIVh8LY8v1x2JUnui2tgskDAdye1j9hFAtdyZZWfh/cXL22FTYxTn
 d458dwl4J/6I8Me180yWl5rD1N0Cx0S/Zxz4squ56eDoX2iPTcYskfb9UXeNaOkM15+jVHZS3rb
 NJ7ohZKleDdTtDouP2Q==
X-Proofpoint-ORIG-GUID: MQHZXz1k5GdW1Jf0CmEMs2AOFyfts5dW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXy8OglF49FffI
 7Rk/ckH+dvQxv5h7LA5IMAvFpjpiJiG6xc4vkoqF9efEj4U6WhU/H7LSBksxFRD9Kptfl0+bH5L
 9my7p88pPxQ/U8BTwUPkF3SKuS84m5I=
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

Drivers can read the SoC ID from SMEM, but not its version, even though
some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
do for the GPU rail.

Add qcom_smem_get_soc_version() next to qcom_smem_get_soc_id().

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c       | 23 +++++++++++++++++++++++
 include/linux/soc/qcom/smem.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 78b9d8b9229b..a5129cd6ba6d 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -879,6 +879,29 @@ int qcom_smem_get_soc_id(u32 *id)
 }
 EXPORT_SYMBOL_GPL(qcom_smem_get_soc_id);
 
+/**
+ * qcom_smem_get_soc_version() - return the SoC version
+ * @version: On success, return the SoC version here, with the major number
+ *	     in the upper and the minor number in the lower 16 bits.
+ *
+ * Look up the SoC version from SMEM and return it.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int qcom_smem_get_soc_version(u32 *version)
+{
+	struct socinfo *info;
+
+	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
+	if (IS_ERR(info))
+		return PTR_ERR(info);
+
+	*version = __le32_to_cpu(info->ver);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_smem_get_soc_version);
+
 /**
  * qcom_smem_get_feature_code() - return the feature code
  * @code: On success, return the feature code here.
diff --git a/include/linux/soc/qcom/smem.h b/include/linux/soc/qcom/smem.h
index 3249cbd2016b..98908e426e2f 100644
--- a/include/linux/soc/qcom/smem.h
+++ b/include/linux/soc/qcom/smem.h
@@ -13,6 +13,7 @@ int qcom_smem_get_free_space(unsigned host);
 phys_addr_t qcom_smem_virt_to_phys(void *p);
 
 int qcom_smem_get_soc_id(u32 *id);
+int qcom_smem_get_soc_version(u32 *version);
 int qcom_smem_get_feature_code(u32 *code);
 
 int qcom_smem_bust_hwspin_lock_by_host(unsigned int host);

-- 
2.47.3

