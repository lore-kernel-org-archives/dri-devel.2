Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7429606A688
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnSGG1S3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1052510E47F;
	Wed, 30 Dec 2026 06:16:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4D1E10E445
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:20 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNb2br3607014
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=QQOvLG26dSlEizhQ
 alz+FKGVFAFcB3Teg0eb1G3OrcrHaCkYbUhsXTCfjlp9GmDBdkPzXIvnB9LeOrei
 UrzEtezfTqK/Ee2hALHArNPTWNcEaQG+7Cw0kt6m9E9MfzT7zbsK9Q8Fbb7Ouj56
 H6AX5sPsBOnoEqXm8onADrp+vRyG243LOTP5kgRIl+M74daRd2C8E/iLku0RFPKO
 nEIDl7SuW240WM1LEx1QazIl0j/CbPDRIrG0LM7KO0AYSNhEVuU064eVkiTjLK46
 M9ddrPUhvOIjvqK+HVzf0P+aRd+5BRoXuN+AnZF+oDcNopcwhjMVeHmsbJ1v6y1T
 itEUUQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9n40-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:20 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b933ce3f96so5847536a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611380; x=1799216180;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
 b=gnSGG1S31FMdF7vS0cEl39FgCmMvhyzGU06sw2cxk25LI/0UKeSLOA1ZrvhVrUsH1o
 ykTb/Cj0EehBzM1bj7ctfjc15bs7FJKij2Xz4nrhyGQv/MQMi10rEjswYg2mPXlLZ6Qx
 R/TK31qMYOXIX/O2085L1I/tngDoRExX0t3cIfGPZDFQIoSuBxDHlt5XXwqp8F43AVoT
 9gf2o9FZvyhx3TlXWJrGHvrwvcljbzP8bKo/M7+BrDt8oaXz76E4kTSy0EIqoX4JzmhF
 q1d+1oPGfYt1IHwMw5xgC+8wMsrrc3Gdw20urjTE9SmNGbPr9G5S4WSF3Hz3eViP3bhc
 9Pkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611380; x=1799216180;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
 b=tICy7njWMUrfXmknInuPdClbpbRNgddpC5nvnDs7qLd1Ryu9ujZN9OkM8Qo0JfGQ1v
 qJDOn8S6EuE8vTQowJq8q1M+oRwcYxNOvXBLt4UQxp/9psM9WRkXRpzkoVfo6Dvnr7L3
 0WLsSdPUG8h3pGRvCGEdsGGzGK3JuubXO//rQ5gTLdcZ90GDSOXgUxpo6SGg4pYz46EF
 v/mWG5/J+pN0Q86ERVDTk8lovw8//SeGbb/NC/lkJDaWtbWpAGRffeK6mxXuNxwgnRA6
 PVoDgNaKqsdN/QRQnvAwsaqpvL2yO9vKidYY0/lWU5cT1YPqPeRKoh+Czbfaf4V0cZ75
 074w==
X-Forwarded-Encrypted: i=1;
 AL+hErG+a9zmXSp0FKinE8PK9dlp8OXlmKhUzIgKYi03X7esYTahQkPLHwzW7LAiQOOpH58XUnPz/KM+iZA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHA86aQOvN1hpAPp9ED+zU/pgeFMuXSEWiW1sPHZxno/dopKE+o
 dTdfjreeSWwsDAyPQs2FjZDtdgFPAZCKlwb3lK9grRtJARc5YgOTnqLL2QDjtkPQPYAppqUTCQU
 i5FeXuUqIjBp9meilDRC5Uh3ouDLxNMlojiV+WMYabLVBBqegI4AYu7H1m6tPeda59NfoVcs=
X-Gm-Gg: AZFdTZcnQa5ZzmT5yqWyJRf7W+rEQum7QrAq1vcbjAur+uJDvaljTx74VIqH5tbmSon
 amKCeqE2ve4NPwe0wlHYxZLRVj7U+nAiLRnGADnPfzUblTyPzfl+xiPw/qzQ1Acbk4+WpBakwEv
 OOAWFYpsWO+Jl99k4VE7DsqLZGkGSRlG+S5VBNCaIiOTJBAJwpyrjK4sRnA3S/2zLsyGFS0m8EI
 V4xhmNpGVuoFGMxldMXqk5u4zAjRkN4/9fcNDr0y1eNomp1vcySZUVn2GUy62bUtTfAkWaBD+Up
 RJigrVibGYH7s/yohLTuX/FFYd3W+UM+i9kAcbv2QaZwKbw8DwApC2uyJkTEME6ygH1YZvZb/Tk
 DQpC/XlXtKo3Hy92YBSnOkf6JOkAXYj2ndwLXXCFNJQVHXJ1/33f3VJ7DDuhi7xyNseRAfUA+rd
 sgntYsIZleLzPpkE2I5R8=
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id
 98e67ed59e1d1-3bbbadf383fmr18705412a91.0.1798611379483; 
 Tue, 29 Dec 2026 22:16:19 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id
 98e67ed59e1d1-3bbbadf383fmr18705364a91.0.1798611378970; 
 Tue, 29 Dec 2026 22:16:18 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:16:18 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:53 +0530
Subject: [PATCH v5 19/25] drm/msm: Export GPU component matching helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-19-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=SmvpaKHI2UygxltJXBJeITH5IaTHTmIJvbvLlpPpoVTAbo38fDtiZdvSmatf548zXvg4rmpRJ
 Ezw83mJnSFZBbu1/isUcH0HS/jcb1+Kd/qcEJNyuW2viSbEkfvpoSfK
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX9icfFov1M39m
 xOtuTW83rsrYlbkn3oqOZ4gooMBbRlJynQJ4w5kZMpE1KhsbGfUyzYwM4hHV+9viZGmni9aACdI
 BjdswgRt+9GEUoVQ3O4zqCuabRd7mRo=
X-Proofpoint-ORIG-GUID: HlNZBfzleeNrlRlUKCkgKi10TmnRtNsN
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a1b4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4vulXKCn4XYn
 S1D52dDaq0zeEBCPZQEm7WRAhU3TEe+Hv1+9FG+kSxhzhinw9DvSp2xoXeprv/myVtbuJn5AVT5
 ECl9gYLeOZ/j4JqXiZWYGUDvaEPK6BFY9ta/b4t9sqlQhth1ng+CpAi75w/jmB84ovV04Y6+bje
 eh6qHr3YOvNgIqGgUmWTk3v76r5nwy3VxjxCDEeMAn7VMsf4M01olaSEWQW/w/EM9IUoiC5tQlL
 p24Xk+C2ObHYghzqV/SHLg4WdCk3W6yxraAEHaPVomy4yfQRvtAeMydFw8jlAQbAdNwnRQJJJ7U
 R8a+fXpacnLXJDXEe1nIuuDHOB5Y/Vy5kkEvQsiAn7gc85rm7hJBEX0pugDetpFfsrPBqObp4tW
 FAMDfx8SsG40erzqdQGZp6+eprUqyMB8Ud2zZ2IoOmWkw2B255fFPR2Geqgjd+akgfZkbQQ8+70
 jm9QWjE9eT9X6+S0xzg==
X-Proofpoint-GUID: HlNZBfzleeNrlRlUKCkgKi10TmnRtNsN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

