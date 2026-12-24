Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1434606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ebvZmiCI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2782610EC03;
	Thu, 24 Dec 2026 23:31:58 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0713510E894
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:46 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOKlmo62277887
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=; b=lgT6ulGI0N9m/VMz
 7S2R3Gp2IqwZtBCY/XDnZ+3Op2w1ZOm6SGYQawsryFN7X1RFpwSHGeqYwXVKWlAs
 cZMlw6Zc8uCEXeKqka6iScNyNkT4ubsBArnbORPctGFG4F7nIxL3ZVCGMBf6Oeen
 yC9dWB/fCdrXG4jE0z4tjC9i+yK17c2X8RIw5xwA5DJQ/MT8wwF9N9+QQQLPjYfN
 7xbdqQeRjFRRQlCuAaWboWZtAoK0MT4ok0kDakWjxoNQW7CnQDP7FuBWQQWUY0Ij
 UqlMtoluS4Tr8ZnDfpXTIcWkLGkIatLAXSQUhPCrxC249yWlvk4/eTvn7y9cxOaE
 wQkCmw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w9pyw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so623050385a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798155105; x=1798759905;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
 b=ebvZmiCIuf21XtrcYL5dzBoyFWmUQVhXrQzPKsSru+qFsSVarEDkOmOdqLGkSQLX1b
 41/9dGKytOgw7UI9u3AiTQiwbI16bru3L04/zEkmvrtTHikG5TmeWDc50DlovO3sNxQd
 VoO5xGJv9ZKynrU5w9ryqJgNnuxyVWgi8O0T0ikoewae9Cl1LlQf3fJtR4Rh3jVKBn+O
 7vuHZdnp1zRbrn34Qsm4xgX0vJDV2HVZsF3F7QIX0p2BxOSf6l4082oaBAHlOY8634U+
 eSaaueKbZ/WMksWsM1eixZL9skqavY4XORE7A37n2RovC7Whxx4s23jpapGccOqgrmey
 1JoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155105; x=1798759905;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
 b=IDcp3v+RwYliih1xmcypyx/QfuZcr6J+z/5PcnN7d8QenQF6bMg5dTJa1xWY5yDyIe
 hsFBU4Rjbxr3hX15XTltgxTM6A7sbT8o8AOoe8DwHK1iyzjUYkSy51N9ckSBgLypQOxq
 Ez9/0P2eH38sw2mwKsj1PuM05fcDRafWqufsfHM5oitNZN49dJuKxYSgW2HZ9qb1h/Rq
 UnQxfMcc9cHB9o4ZA5cFVc7pGgRQqRzmhFp8IiNqLKzrFQ5tMwXVdHV7bCisIf2n1Gk/
 NVsvdX7aZ1s71dCyc2HRFi1rfZI7b3H1J0anc+J9OAj6zHj96zUxsw+15PObAbKChp9Z
 W6aQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGoUrRP58NDwfkPysiRk4Byy85Oa4vcVJQo4JVg0ZLwOCwYaDVGFSx/g4+cx3/wsz7tLRmvLPniT8w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFj0a3Ui9Hpscfs5+UT2rQfkudXhvRZ71X7V36TyRYcMSpllMQ2
 A+20bHrVTZLEIS4r6YKWjRuOV1iTG1kkz0G1EjuhhTKKDaE0nmSlsEweJwNHpV7E0QSxNSujmqP
 zvStpNB+ezMRVZf7M6ugTGNsafub47zoNnf+xGycBs+R+58fd7lzaCCTv5MwZTJlwkOV4VGs=
X-Gm-Gg: AZFdTZd2o8NqZKQbhkfaMbsoafGqx9zrBXsWPQVm5nTE0K5w+A5d3ywQCiw9m/3kuMt
 D61ygN2PXmQskv9uqV3OqAuPsOtusOrMcWIeBMq3zDNtXs0kNnQPKivyfsLf9YcsZZPk3apbgF+
 9hYa0mUEo/01cV4ly1XSBXz9AV9ukzbR+F+3UR47UfwLx2zEfQgueQY4O3V+LN/5uhnhk6jk7aS
 XOrW5qMAigzZQkHq8VvwWdmrEhomWlHfOEV2ONQMuYz2TRX1xFgyIfiEyPyHA4Q7P+NWyVzN9d6
 N4A5eEfuWI4KOpEzEinDQcohjX5v8gywwxgGpJgAqp3G6fkjJVvzX/AebtkyX9duoVcQEsMLlyB
 pFpf2Lf/K25ug2j7ZQ5m4LfyfA4g5+5SexLKvX1Mzkfi8mdbSUTZyE2sbmrAWqqNBm7GdG9cGDM
 x2cDp+EQadBbFeXTxRRV1PUOl9Ju6rRc0Sj9EHAUmGvmYWjSt3n4dF5olrLtrDJcFBV1wc+K8h
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id
 af79cd13be357-9562b2684c1mr1881224685a.18.1798155105240; 
 Thu, 24 Dec 2026 15:31:45 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id
 af79cd13be357-9562b2684c1mr1881220285a.18.1798155104671; 
 Thu, 24 Dec 2026 15:31:44 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:31:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:09 +0200
Subject: [PATCH v3 6/6] iommu/msm: enable the clocks while probe programs
 the IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-6-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Joerg Roedel <jroedel@suse.de>,
 Sricharan Ramabadhran <quic_srichara@quicinc.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bbzb92wze6mkfru6hJk4IZtpzWGmX/Qt7eAU1Okq6N0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFSddqBgd83dqfsT2iqdaPmCwkFmxdPfVQs
 OSb0+FQyieJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1ahGCACMlfiHWrjZ42LLMv/75IkSl+tXwY1XUIrJUIrPonzpq5qV1wo7B9f/UVU5tJxlXH+q95R
 kjL5L07jV6O7MiNAQRoHcEFb5rxjFmPyuR9MNJ7WmHccc6Y6HDWVpSQsbINF45uAmNAA5kGjRMX
 sgsdPgPgSkEgniCQRcdYXPmIfE9PsR7STSC0yurZckdyxKHsFNdGq+DVoyrBnURmevWZ0UABJdO
 o8Kgq7dxAiwwRhEaPpPyLPa72tKdKPvpq1MMOpc2sv5rrYOVMT5kRZu9bKqzHbYw7WiwR+yPkrz
 jNcuFQZnj+nGhInX8By7UmlF+3bKVSwKqRWvVwcNgKuwZjzZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: q0gtC9EHNk3kyNXner_s3yBtyUube5B4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX5adW0nXA5jFE
 XlKnhl6kKikiuzIyXJIKovwmJDpNy9tgsnHDgE1SJDNqD17+kgZZKpfFIJG+UUW0Z5BLtp8khk1
 pYsgLMNiuA8V9AqKKZV7m2Ng/iGfJN0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX/hxfsV7aYEER
 JutjEkuP4zV9PyVHYErnddYgOWCxjelW9OTObF7p2Y0UApyR1OIq0FGIgCO+YSFiDUqpnbn7fwm
 m/XeONsSGiXqfBBCgCk3PY2e+51bP+/LbcEJjOeeHHJGsXoWYiGv+NQEdan90v/n6amVYCHRBvp
 RTim130nT12kvztEKGRLy1Y/P3Nhzyusre+bN0fGNYLKVoYs6dx2/8lv0Pwaa5HPyroguMzm00F
 Fe2xPz/e6T67FmXao6PYDIf+/K/c8XTZtexcf/VQicsObQGhW3Slo8923eoGessIsKPOentjrMP
 qIroH/m2RTxuKCCfME+mgvVTR0SQfg1UDrHBsKidmJY61hI62dfnZwkF4tkpXRPfvoJN+QWzj2R
 Y9zd6rFWBvDalt+iPEJvEu8yqTRcFhy/Y8tTsCwnmfiK//IUflgCJk4b7eazCRN0RKF0iVWfFEo
 7J0cCS1/tQm2P/GtN3Q==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2dab61 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=cNpOhEZtgC5T2ox3zB0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: q0gtC9EHNk3kyNXner_s3yBtyUube5B4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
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

msm_iommu_probe() resets every context bank and runs a test translation
through context 0 to read back the PAR register, but by then it has only
prepared the IOMMU clocks, never enabled them. The register accesses
work only as long as the bootloader or another consumer happens to have
left the clocks running; with them gated the accesses fault or read back
garbage, and the bogus PAR value fails the probe.

The clocks used to be enabled around this sequence until the switch to
DT probing dropped the clk_prepare_enable() calls. Enable them for the
duration of the register setup, the same way the attach and map paths
do.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index dce9aa5475a6..1c7c0c3ac70e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -824,6 +824,10 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	}
 	iommu->ncb = val;
 
+	ret = __enable_clocks(iommu);
+	if (ret)
+		return dev_err_probe(iommu->dev, ret, "could not enable clocks\n");
+
 	msm_iommu_reset(iommu->base, iommu->ncb);
 	SET_M(iommu->base, 0, 1);
 	SET_PAR(iommu->base, 0, 0);
@@ -833,6 +837,8 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	SET_V2PCFG(iommu->base, 0, 0);
 	SET_M(iommu->base, 0, 0);
 
+	__disable_clocks(iommu);
+
 	if (!par) {
 		pr_err("Invalid PAR value detected\n");
 		return -ENODEV;

-- 
2.47.3

