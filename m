Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8239606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InIJ2VFo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14B4210E472;
	Wed, 30 Dec 2026 06:16:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD60610E445
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:31 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNbWI03608796
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=; b=MSzp5auQq/nSCDqC
 VBxFZIpFbX5CZE6MieCkiqkTfTFAE6NZ4HLufUNix85aRRtTfTvXfHsd+J5q9FzJ
 5zDvZtQ1t9UeSNZIEtv+vCd93tZS0YVh/axxAlHlzvWeROktAPfWwi+0/m3gAT2j
 Bl9Tfa4c8lfKqYO/aqjShG3/SqQ/hCPH+Ec2k8dkNo56RbJouxFI08bpDEsveLiQ
 lysSllcXcoYzYN2GZN8t5jur+vafAK5mbAIP9R3+3OLh1lfF4k11c0HdfBR38naz
 09ykUJ8hUTj+HkTC2SuD+5Jy9F8sRzKLO4T3GqjSNotE9dQ9cZ+CEI1ebYjIasS4
 mQJ/Ng==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9n5g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bce91d3800so499107a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611391; x=1799216191;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
 b=InIJ2VFogvObCs4sT7fOK2cptaFRlFBwSQVscO9Lg3kZDwDwC9lHBbs8DMh1opLxKZ
 2Shj9dbjacn1IXFt5hykdRIVkHwlajSpQPYISzlEzNw7ayfUeVW63ixZVMmo7daPFywS
 C9T41AnSBWGhExtSHYjh0zmXQwK4w2gL1gFoumuxd3aVYbcMXtYZTJH9NbEuNzHsM5jj
 Zbir3IhZ6+SuquWmJN/fcgeWiwyq2QXWb1gfM6w9UdO5Czm5U24Sm9ID4jsauH6RrDp9
 Cl03pEfSBdscqsqPxQ2H/JFS1pTVtM8HUgpGd+/xrC1TNg0QfsL5avOx547a9zw5vBnE
 W61w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611391; x=1799216191;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
 b=ZenH1jfWc4NJK7M83r57ALVHKoEdUWlEj0R2xH+s+wT9qZhO9M83v+MD1D2g88yF3z
 KgAbi3jwnPbe+NTXF9cjxNE6c9rPwuPp6iXCdD5K2ehZq/WQMhtbdkhbwnpXhOlIj+RJ
 I3zuFTjRse+Gc2uSuzSwv77JKgBwM0KG+9whuPoy736PVO4106ArA6cnixPzK3y4eFt/
 jopPnYwuwDd4Dfa0L5AzuGfyjPDhVi4wRTVbtoI2pQi9RNgvyx7S0zTtfAoKe71+UJy6
 ud4fMZfQbgfSb2bKmWS0P+FSd0A7QQFjtFd2W4pDNEk51Y4oXHsjbOr7oQnDJHv+EJIX
 Tt0g==
X-Forwarded-Encrypted: i=1;
 AL+hErFbp2Si/QVD1OF+ChZlwkCxbSuxd1CjDy2ob+L4Ai5evBH5cGACN1IcesQl1mmI2D23nYTRQY+KQjg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIBkRRUcbi+hUoGB0MvXOWRE+coIz8UeFjiwnEQj2rFvs1Ksdi
 dANvjCocNM1k0a+Y2+pwXEbIv5hwkS11GFDJVVd3zsWfpid5nnDX6RA6REEdPJ/LYzgms37jVve
 AAEwr4b684cEaeToWX7tYI8jHYItlDYaBHnesbC0KMJNkzRR9qIXXla1z/hilRDuwg1cxJYc=
X-Gm-Gg: AZFdTZexEZIMALfxXYCm7BSEyn2Zr/YroXBZTGr0DO13sMJDlKshuI1U3oH3Oo9T4ch
 3Vo4vw9xRlSzKtCpYM4LB2AWLmIDQGQ/vyFjy5MI83QOR3zOSmX4vs+eSULtT+UP3ZpFUGlA/Ax
 6U0tAbZZNcHx2rXTO/L0CYJmOFFLVvw4Xmc1mCZJs1juFvZzh7qACfYofeayfB05jxMXMdV6rjE
 5dT2EbrxnZovL7uqrVG8o+LyXtK3W5sP4QRlh3kvlUHphUsuHtLbfZyZGftAzTf0M2fMlXe1IO1
 IELQO8tMaKbPDf+zC8VDfLQITC8fv1KukUO8AUTJODwdYTaPty8DmDtq3ODQxhCOMzzdrYOIT35
 JaVLracxx9VtTUPmOMvhWHiBxX4Ft8pWVNoFqOZ4YyU3s7ZDTIQlisjOEUOFbyo0w9qvrfkKLuH
 Dh8M1XMwK+lG9u/oHQ1BE=
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id
 98e67ed59e1d1-3bbbb7daaa1mr20319118a91.46.1798611390597; 
 Tue, 29 Dec 2026 22:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id
 98e67ed59e1d1-3bbbb7daaa1mr20319073a91.46.1798611390041; 
 Tue, 29 Dec 2026 22:16:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:16:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:54 +0530
Subject: [PATCH v5 20/25] drm/msm: Factor DRM private data devres registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-20-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2370;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=0exBDwjkNFIXdd2pyxVHOxjjOsQ3T20EFLHnEwM9Rrg=;
 b=P0A6LKP6h1YKPmQ0vcLtZMqYAhHNSRyv/yWzHE8jV5YbDXo/l5G1gjy/rGkyee70Puim/WoyY
 E4P41TDqaCIDcBadUszv9VIxC9kRecRUCkPzLjFfzYwxjGM9Ie2scyH
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX2RjaxNniUX1b
 YQBXMFr4yiVQ1IncVa9DqJtPycTgg6BIkAoCOGgCXQunmkMui7bMZwKVatnWqjv9+XA6kSOnoha
 HA+hkoqL2lnRieY8zLmFA115VC233i8=
X-Proofpoint-ORIG-GUID: NegzyOMqIoAy3CgOSX5D4z_fqlOKyAh8
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a1bf cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Btq-CrBZ4dOK8GCVLg4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX/5yfdx7lwaqH
 hhJp3P1w0he8mBEkywf9vP8GJdW5ZwEfzm3l4Wl8741t6ar/sColGhySsalcR3ePp+03cOvliFF
 g3k/nqXLsbxW+QCDWujH2dnqa4zJpTZ4rwKaT/smhotQSe99w8tcrh1UwJMYde+qXxvLCZ+fdzi
 3UtSZ4n4nEenRsGa8Nw1XJAHYpgIY+6c3UE0ZxKBsVmyi5+UxlFVTsOX+ENVOLg7RsaKN0phoUH
 kmRPRDEPf3IhUvJb/D4uWk19AQyQRxm+EYYoYAr+5YWVecE6Cla/V19GWcXOMNy1yCZqjq57pRK
 /izJPzSzkUwYVihjmjtGnwlWMIWTAkJ8QMtX9SJQZh7LOuma8zCK8ftOeBGLwUokHD568DILiF1
 QZX02HzSXwYs1692p4MxwMBysvXTUNwpGSJTWaYBm8xDCcyOt4coCuxTNfZ7m8X71yIV9n2ZIQF
 pp3ibNzV3/wEMptTZKg==
X-Proofpoint-GUID: NegzyOMqIoAy3CgOSX5D4z_fqlOKyAh8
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

Move allocation and devres registration of struct msm_drm_private from
msm_drv_probe() into msm_drm_alloc_priv(). This keeps existing probe
behavior unchanged and provides a helper for DCP to register DRM private
data before component registration.

No functional change in this patch.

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

