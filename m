Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3C960A260C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bk8iq1Sx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ttu5WzhK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9834910F2CB;
	Fri, 18 Dec 2026 23:07:44 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D3EC10E72C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:09 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQdR9665644
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=; b=bk8iq1SxKTXWOviP
 0abtZSxQUC/MB2BcMkIlVPS3y+YcxLf0dpgtLAbg9Xy3oquSgt5Pg51ZG+3cUrSb
 iH+2qXkj6s3lOris8N7HFeybhYgYhSVUy5L4ovX7kBVUjvgwXMUGQ0dP/gBK4ftN
 X3FM0ZjDaYvSHWLBHVNo3k+NunWcRISlbbmVFcMd44J/TBYYAQeWDAD5cGV4h9x0
 +Ed23c5+QfsKxFyi4AL8R4MJm0MU/wB+uDNCS2EX4EkQHplBkIq33PM51MAiJ7fD
 ay2ORr663+HaV1h1GqQcVQyiUrlN6vF0rfat/3iWXAQyO/670AkZbUwx2I3lMoyr
 ksW15g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6ua-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b0b5cdadfso327486785a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635228; x=1798240028;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
 b=Ttu5WzhK85evIkkUr4ue1S7JnG9BzYtNJEVyRCMC71LRtwEn0z+bWCxAr6+2QQjsut
 nU+/NPkfEBJXzZ58VDdJ92IN9Ovmw0bX7zK4d2hunU0purG5AOpM6NRs/vLMdH8KPoP/
 gs2oQ/gN/7mSd/0YLXkKhS7ncE8/WkOd5VNdWS8F/OqhG1UU88L979dN+mHP8clzgJhW
 /YcwZPLjkJpU5RfQeXC1voBjzNxcgA2vtaVKrhZY2lLk6WMjVKdZC5tpMePevskVPLfB
 4oW6y9XShZqEz44jfGByjLh7dBIvECkmA04JeEbd85Ze0a+M2rYtNvYF2RhHQdDm+/cv
 7pZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635228; x=1798240028;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
 b=C1wt6EJcbKm2IYSg5tDllCkI8x0Eqi7QwwfgQerVPfMuBFChe1tpSRQvTJFtUt6rO7
 rHTcJvHvgvovB8rkLB4EnkJy9knumcjTJZb3rDjwy3yvdrxlNpBx8CsVrHm0yYZARrex
 Tx3t379OBDKVwihPYH7eAhwUAcXoywnEcmRivS5U7R3QOL1aHVTOlvnRfiHeLs2mIeCg
 eiZFlSKg4iQGwm8LHX95lDHzxMPslIuxnK5l88+/vPB/uhpLrSVnaSgcpSRWk4wXrMOP
 Pv2TScUUcy3cz2w4GjSeRLX38LGZSnq2niH2Ui+6hspr9W5rTyXvuSgGqDkktigm5F4g
 629w==
X-Forwarded-Encrypted: i=1;
 AL+hErENKtXJ6MtYxBVVhAtGfRqiC65rU7LIG20MzUkhjwdIDjCMY35ompaOWEqrzodiHAWN+s+zjacrRH0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGlguK9MyRxD8nCCsGxrAculh/SdRLkx2mRdGfQ0RgxayPFtUcS
 ah3ThxRu4AsWb/XbsyGefOpNx92kfvRU+2RwGTQN4P4AQeaUahpzlGlMdg29Tsop9+o2+seJWbL
 eQVo92ky3BWXkhquGWoVOmYztMoBEwBruRtesOOzCIafnKxs/5RTRh5rKLPbBOGyKqDtFhhLUSR
 +G2HY=
X-Gm-Gg: AZFdTZccqJMfSDPt4Yf0OP51pSpMQBkwm2xrCfMNhfQGVvYtHL8JnvbtPNX0Im4xTAz
 I/6XhCpzjceE9c7Ap2AOOUiK0yNrnJBgkaLcBCzMslX+e/u1pGIBka4i8MJ7kMjHRCCP49JMDT/
 AeD7o14IcUNl1tT0ueYpmoMZ8bWHEsNnQswHSs5CKe18XfiOu2PE0f5VtekrTw0RA8Ah+j5c5jT
 pJFkqfzVtAuyGGcp4mDBHx7aqHLMjaR4rH4XYT++DsVSiU9KdRXHG1UWYgC7/47S/PalFCR/cTE
 gTb8pUHT/Eb8hmHFmps7OsexgE+rBP+xTd9ZvIk4ITgKz8CarYlaoiZaWgYTG7VHYFmGxBwzfCr
 Gy0wxsZImhh4tCgxeVeF/5SSA8S42MRd5fAK5U6VVeeblb9CejyfKfAG2Ty4G+7ercFwvqnA3H+
 45n7raVqSLldM5RV5nTfZ9aAOatI+WuCwfk9nRcqDahn4WgvKp1Hf+wLFXQD4uoW85pMxjf8sP
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id
 af79cd13be357-9515c439b63mr290261285a.18.1797635228359; 
 Fri, 18 Dec 2026 15:07:08 -0800 (PST)
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id
 af79cd13be357-9515c439b63mr290255385a.18.1797635227907; 
 Fri, 18 Dec 2026 15:07:07 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:09 +0200
Subject: [PATCH v16 25/70] pmdomain: qcom: cpr-common: read quotient
 offsets split across two cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-25-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3340;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K78PJjFo319OU6K/YZcSi4BWGkmKbS+PBk1WFibsanU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrw+/fYQTR7cQtdTWQB7qQ74j6+Q2Jqvfx+
 wwZ98KbFk2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1SrGB/4xWBaH1pX8PYjGHIBsFP2KPC3NXmWj1sy7q7AUqPJAK0ZTQ2Hah5QxoqGqrwdF17FmBsr
 M7jAgY4QARSlIR7P43E8ZC7+vqxQAdjwbETwOWGQ12ebLH0cL3pkxXs+rGBcWGnkLyqYdLVIAUj
 yXjw4iXonRWxAabetXjAUdFWQRs8hzIsJPzrxS3nsQ8D7KqabaVk3JYAlHW7aVBGye6zXKKwTBB
 6/H7csDWr+JnnTzHaCmPrSdGKgtbQ1esiuQxVvHIvi1iqC1H/IgySxxALGWiRhBikvtwimriyHh
 GULSAy+abGJ4J3wvk8h/NY+YxPtEZObcGLMxugq40o3t2mWj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc9d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=eeCay0s4678IO-sIm3IA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8tAJ5VrSQPq3
 tH/w9wml+xZPGNjgXbS2uCkKGJzsdwVzeTYBr9mYS96MPogq6De8WWf8zTrlrgGlH80pG6SwByl
 qgUDpgUvq6RPmRmxWKlwsiSIhT4lQKzRRA0jAdPMJsmGbrwmjVce9nHqnUnL3sbN77v227Ldrik
 eRel3terYKpPqeWf6b3QFWcKkEM+ifz/gc0UcNdHacyEnQ5hm1ye6hckLjnHwHU7UBf3ohe7lpJ
 zA/OrUJjHbQ6ye+/y2yFpcGLbEFo4ERf5rvraQatQ0d9pCEC6gBysRC7Au+wjewYS1rv1gRkmCn
 o/5nF7niuTVO0aEFNieG1pFMYpeNMm0eQNgscuRKAM/45TcZ0zr7Q4kvrdirSdJGa+es04Lccte
 nWTWn3c2LDPZ2pSxAi+if9JkfnkQ9HaNcaDi9Le5IpwgEMEjZxNkVRk/BAiJWlmWOXNSmci+ICE
 oGq/VTqTq2ALrA1jC1A==
X-Proofpoint-ORIG-GUID: BYRPrptVTNf-vm6ZU3TcekhA0vNkAmp9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9V9FKQFjfB4H
 hmD10nGH5kjE2MmNoYdp2eh0c3FnUn+2tCgGDyrWVRMSZmVq9HQpS5tEZrLMcj+MNgVsVHC03tU
 F4bUQ2hTaNPywi36LGGHCK+wwMjrJ4o=
X-Proofpoint-GUID: BYRPrptVTNf-vm6ZU3TcekhA0vNkAmp9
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

On MSM8998 the first quotient offset fuse of the performance cluster is
made of two bit fields of the same fuse row, bits 13-15 and 21-24, with
other fuses in between. A single nvmem cell can't describe that.

Read such offsets from a "<name>" and a "<name>_msb" cell, combined by
the number of bits the first one holds, and export the helper for
drivers that need the scaled offset itself.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 37 +++++++++++++++++++++++++++++++++----
 drivers/pmdomain/qcom/cpr-common.h |  4 ++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index af8d15355ece..59831c56abaf 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -279,6 +279,38 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 }
 EXPORT_SYMBOL_GPL(cpr_get_opp_hz_for_req);
 
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &val);
+	if (ret)
+		return ret;
+
+	if (fdata->quot_offset_lsb_bits) {
+		char *msb_name;
+		u32 msb;
+
+		msb_name = kasprintf(GFP_KERNEL, "%s_msb", quot_offset);
+		if (!msb_name)
+			return -ENOMEM;
+
+		ret = nvmem_cell_read_variable_le_u32(dev, msb_name, &msb);
+		kfree(msb_name);
+		if (ret)
+			return ret;
+
+		val |= msb << fdata->quot_offset_lsb_bits;
+	}
+
+	*offset = val * fdata->quot_offset_scale + fdata->quot_offset_adjust;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(cpr_read_quot_offset);
+
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
@@ -294,12 +326,9 @@ int cpr_calculate_scaling(struct device *dev,
 	prev_fuse = fuse - 1;
 
 	if (quot_offset) {
-		ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &quot_diff);
+		ret = cpr_read_quot_offset(dev, quot_offset, fdata, &quot_diff);
 		if (ret)
 			return ret;
-
-		quot_diff *= fdata->quot_offset_scale;
-		quot_diff += fdata->quot_offset_adjust;
 	} else {
 		quot_diff = fuse->quot - prev_fuse->quot;
 	}
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 6919e7802483..c512ec4aacee 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -35,6 +35,8 @@ struct fuse_corner_data {
 	/* fuse quot_offset */
 	int quot_offset_scale;
 	int quot_offset_adjust;
+	/* bits of a split quot_offset fuse in its cell, the rest is in "_msb" */
+	int quot_offset_lsb_bits;
 };
 
 struct fuse_corner {
@@ -97,6 +99,8 @@ struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid);
 u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,

-- 
2.47.3

