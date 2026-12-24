Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DDC606A338
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDC6lP5C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AABA10F007;
	Thu, 24 Dec 2026 06:01:12 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6432410F0F6
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:00 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SFug3660214
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=; b=YMn8yPIPzRlB2p8I
 +33ZsnjPldUuWmse6XeWW5QveNTyKVREnAF3RHCrS3fYiMnE2HkRXRfjNlT8Ql0e
 okkFLkRdxmx5cnXEMIFZVXVJ3+fqMPxOaiZizphRaEI49XcqK+tCFRXvPkvepX8p
 gvesiUWh1/u9j3DGTYvBx68fsUa1Cv47XBcndpeVPezapjUdsr5+FBkviI94WKCy
 EKkpNyw1U/bXNz3cdIN9ddkp3KH+wBV1medqXuzLVa/r5DnOl/p+mLt/7NfmRpkC
 H4uEea9W7q4JHkYqBVP5MB2anYIEzplhtxymtlJkNNcfAS4oWenpMGw1Wt6AlRWK
 BLYzGA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbceke94-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:59 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-ce139d76d1eso1632218a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092059; x=1798696859;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
 b=hDC6lP5Cpvq6WtknuzWuRKVjKWHbcwtsS73tl+y7wDnS0XyhfmJGQeCXZwKESx6Cdx
 J3vkouPrH6uyTDYrnK9NPcTqUQPh7XT30Renc9eZ4n6jRy3zSqANFNGeaZyg4Z639nTa
 YFP3+NkLAuFk8PjU9hkRCVTn07iiDWjJMunl+viW5XSmpzPATQx6ZBDNNv4SLycUqOnK
 fSE0WL1VjcKkxLkGe168QsQc4YqYsXBbGNYRL4Gs9yFXo8Ifwh7yu+VyJaHUt1pT1ZS3
 u6pG6cItlgPNKhNo59hJUqEZFYsikTZ1DBWQ+7aQeQMc7DC4QirzlSoNNoopBBLc/fpl
 SEuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092059; x=1798696859;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
 b=opgMVXSV3VkLCW0Nt2wvdoWI+D26c1bLie9rlHdlqBLPtJ6n5dM57fCoZwF1jngMRR
 2pT8tEw34rWebMH0+k+WhmCDqNdiH6CAbZdZ+9t8XIT6vHt0CRjrMVGAC8hFPzdk92xv
 YVLOqjf4UUo7njGlQXdgBCRlu5S0Rfl7GoBzcZVTUYtg9i9k42cWbd28do0KrhSMxSPO
 WSq6RXS5jd25ci+ZY0SpbZmRRTb38ELWpIELVw1vFPY2chAOptVH3IBrT9rCW/T0uEO9
 H0wG2KKGIr9M6d6UxkSZ1fzGqdGELjcbCHeQ8nSZZnSA8m6NLvPo14xhkoWy6O2D/GXm
 zrkg==
X-Forwarded-Encrypted: i=1;
 AL+hErFeGDkOPmEYOakSHezLcvOo8vWrZ9s7eptTMGUmjfVmAN8c8CGZt0YpRVwQS59TByK5o6Cwx8EACdw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEjEdNW4IAts6B9qGyIy1ZJAkLLhNPEetLwkEi+zh/3/idpQ1dD
 Y+bm8OaE/u0UhKyyW/LMYCw2SM/vG8vY6yXeT5GBGIdEXN0Y6mNV8ekXVVV3gkBLqnmSy1NVS7o
 Lf3Eezvv/uFHvL+YcI/Xb4cLA4vYzTtLSI6h2Ngp9whzarX/RyYq5bWGO0HrQ12abWCtv2dw=
X-Gm-Gg: AZFdTZcHrbyJnVPvGgSGFSX1XqKBDszfva0AZUry/HVnVdjUVEpyQBDdGrgQs1ZSEgR
 bq2UFgY/Hlk6qkgXxXOB2UglvWZt4CXEbgb/Ce3uazAOKEn101g0/+CzEIm+KxQtYxjtTzwxiNb
 g/r22rHNYTKk97BM6f96hsOyt/sc7W2e5I+KuAevPrBJMLGl/Kswy7lNY1IhAFoZKJ9bLzhuKt2
 QBcsNXyu+yZg2QMHsRIRf23bnMHwxNJbkdRRB87v7fuGqTXW3S8sLnrTpjLbHbA505vcgP25PhI
 jk82XRrvBK+V7sYF4AM60JR9P8JCAaEORS+fFwZ13NmE7kSjlJWMBgvYHlpDtWrR0+w+ixHc35O
 gYBroowJSxRofHXzeQuCm1Uvw1lLv9Bu4QM+GaEYctMXKEMrNFu8A7sAFzmH/A5nQ7GRuPhfQRK
 aGKW/v3xJkxGl3w8f9nbc=
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id
 d2e1a72fcca58-8f274d71fbamr6420422b3a.25.1798092059003; 
 Wed, 23 Dec 2026 22:00:59 -0800 (PST)
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id
 d2e1a72fcca58-8f274d71fbamr6420354b3a.25.1798092058481; 
 Wed, 23 Dec 2026 22:00:58 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:00:58 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:20 +0530
Subject: [PATCH v4 20/25] drm/msm: Register DRM private data through devres
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2481;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O/YTaGoGjnqGOKlJ+lEQG/zwaz5pbJ9DN2TVE3Cy1YQ=;
 b=5V4o/N22Q8wQd3sImoi7GD+HFieMUDk81wdEoQp+3Tec41Bfhrluh7lU1LgKWl2s4clAH7F5W
 cmPFi0llEx7Cb8nTvJneGZyNiOibpwpit9CynN7Qo29RIHf1uRapbHc
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cb51b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=CoXjSYQBkbJwkPef8mcA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: akT09J-szBG5-7KRijgK6TA8sitk5kFB
X-Proofpoint-GUID: akT09J-szBG5-7KRijgK6TA8sitk5kFB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX0z7ugXlP0ZX5
 n1jtINSJI634oK6Cr0fDzUu33BMTHfuvnzkynU5ZjnpX2mEwXk41lYrwngab8U24x6twl4CDo9U
 eR6fJSPOEL6s5++vZmiFjXQxeKfhW78=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzQbI3HA0Ow4P
 pHjpnbQwXcUhDxiPA/YHH043re/55NdpK2d5l53wHmFPtEGs4D3lNdfl2tLHRvYMDzOX/updxJ+
 fJtsVJVh7TAFcRVzb5Xj8UuIfJG6Mi+DSOI57pSqyxjuuvV5foNO5EZjVqyhzwBc5rOCzQhU89J
 AiHoft8IgEO+YFkhczi1SCIDIxzce7yGCS3B0Lpszl8UOTs36iFnozU8WSugyxbO/RAIx2hUHXa
 DKgBf+g6Jx2SSY0DbeGm/p8dh3gboKDZrYGx/WzpNXh/UFYjCJwm5F8jfEutQE8gprNlmBaYazP
 izvfrpvhuDiIB8Du/s9yfxLc/zTbQo9oZzJ9yTJIHDpbtepyEunMObDqGT1kP/ihm17AuzaQUYN
 B6cHJYt9HkQlLH1Jxl1ycnbdNQyMybOWPXYfgoNS5/TRUdyJuRsYYXQwrEJTiOa+1iSW0meLTU4
 zQbLQieFU+dN9HurqlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MSM now retrieves DRM private data from a devres entry identified by
msm_drm_priv_release. Factor the allocation and registration into
msm_drm_alloc_priv so it can be reused by both msm_drv_probe and DCP
before component registration.

This ensures DRM private data survives component unbind/rebind cycles,
fixing the case where msm_drm_get_priv returns NULL after component
matching completes.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 18 +++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h |  1 +
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index be00e72bc624..20bf751fb360 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -143,6 +143,20 @@ static void msm_drm_priv_release(struct device *dev, void *res)
 	/* The devres core frees the allocation after this callback. */
 }
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev)
+{
+	struct msm_drm_private *priv;
+
+	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return NULL;
+
+	/* Register before component binding so priv survives unbind/rebind. */
+	devres_add(dev, priv);
+
+	return priv;
+}
+
 struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 {
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
@@ -1156,14 +1170,12 @@ int msm_drv_probe(struct device *master_dev,
 	struct component_match *match = NULL;
 	int ret;
 
-	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	priv = msm_drm_alloc_priv(master_dev);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->kms = kms;
 	priv->kms_init = kms_init;
-	/* Register before component binding so priv survives unbind/rebind. */
-	devres_add(master_dev, priv);
 
 	/* Add mdp components if we have KMS. */
 	if (kms_init) {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 102b855129cf..eb41b3d97bf2 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -530,6 +530,7 @@ int msm_add_gpu_components(struct device *dev,
 			   struct device_node *gpu_np,
 			   struct component_match **matchptr);
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev);
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 
 int msm_kms_pm_prepare(struct device *dev);

-- 
2.43.0

