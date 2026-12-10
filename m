Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9467A606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1MJbic5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DTPV5tZs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04D4D11302D;
	Thu, 10 Dec 2026 23:42:57 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67894113053
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:40 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIN5Gv2509754
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=U2csJc+Me8v
 DoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=; b=K1MJbic5J/zguSzHv3cI9+nJ/C4
 NTNw7bL8zzZKmLBJf3XN1Y6F8V/38hOKq7rNx32/mEsPVxTDfqLfcdywfo/bE+aN
 H4hwE7eSWIp5ZwGAoATgBCDRcQe41WMSKW8B7jrLdLb4yNifSjRcsb4GAZeVIfcu
 rPlrxfxIeEk7ljmaUAn+B1JeYmpfFa7K33H8ZLKdANFBoc+JsTA0CBcuOh8vxNzb
 gwuq//HAj/bO8m6VyVeeM/cSetDqgtVbWTQEKEfP9q0+O3+w1VgalhL3k1y3OenZ
 IlOVgWyHUGeN875OfxadqMN02yJM093eeuda50bqCk2479vabMkkfJkkQwA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ejsab-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b85db0745eso24888a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946158; x=1797550958;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
 b=DTPV5tZsn33JjW1DCH9CZOOyuLEXG8vq4uyZFwWmnldzQuQ/YE8O9Rg0Q3QWjiGqce
 joEY0YbQGrQ6lqztVioOTpiqdVMbI5VZmwvB4yJBgb54AZaiCe9lqClsWQr9DEjx/dg+
 qu9rDMvcpKKVK0XlOwwZ1fW7t2mGt6r9eaBLtAU2A8hjB1YGkolmOVF+vVfNnjU/ynQG
 E7ZDVZKDRTPPYsbCfoCjcnvD/XKw0/Btpijp8crZet67kbLN2r8yvrmpbK1wT9gCAZba
 DsxduHx3X1tewsJwnxDuTNtx2YnIs6R8/W5nLOXgYiC9Q3GrwZsknklGuSM/76OQq84B
 YPQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946158; x=1797550958;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
 b=j47tefL0jno2k98Z0nCDNm0JHxTxq+TMhhaJDDE1ctZCUzzxocKERRKCDRDn7cpoFZ
 F0SlPi5aDLe5k2UlqxDPgsuuOkkjm5QOIoJqYxFoKh8qLLNALJKJChzrIfzpp+lMUYEL
 oY1Mnz7TruaLlJvjfRdKqiNuI1QIp7AilyCFAUGxr/TxFduPzBdT3E33B4EcUNQiwoH2
 c2Ry2ZPFgS7d6XGRysFzeHp/0X2vY2ys8LACK95QPtJOq/9Fbn3qN5u8oNZTSGDHurFK
 wxCg38f2eXv7eQlaM+gzveMaE51I/qjRRvPXtDVvyzJUzPjuaefkrQEfUCGb9ixBH0nr
 uldg==
X-Gm-Message-State: AB4q+uFGV5FiL/0QvBsz8kAfe7sKPXxeR93ep4vtXLAbLtPYUB+pdmRW
 BkUjWh8s6dPbgN/h0msupi22hJiUYU71OoMHdagZO2k2ZjtTPPiRey6bCSEnJa1KI57OwaCP0sw
 pZcpPp7RpBIPAvWwTU5YLAO2mkNBF6X0FM9CHZJt2Tc6Xbdl+q1f8Y9Qs8b2ZM6JYO2CdrvHfSr
 EMVPc=
X-Gm-Gg: AZFdTZcYBQXzY4C5Sg2td43gItVxGlxqMZea6LUjcxNFQd0LDjHfPhXMbMIjx9BTre+
 iHL+Dqz0bvn0a0dYKlzcCr9zf8iw7NI5TGk01CKFV48MD2ufL0XAgj2sBJc8hSKahFqminbTfDp
 pi/nKf6dOUCETxPjKnQYBn9HkcyL1/iUPHVFdDPqh0kF+VotvCa/zS4IyN567TajayI3AoKRzAC
 eljOZovtC2ISvsZf+Sv/XXMt2ZZ2j83YP/x7SB2vhkiHnHf3DxEswAa3YXq8voRZmPmwSpkLM/F
 lmq/T9Q49FPZ2TjyBzYW5ZJNU5gXREvz/9ZQ0OtObFcIWpikcAmCXuayWbsc4w0yEvqaHESYtof
 yTbSVlU3i6sQ1sE0aHP4tClg7Fk0hMqUdaLkn1MXGDfgwY17BXEWj179HWE9fjqAsHBfYS4NHdq
 lv+sk/hLtQQDBNeSTVJ19gf5sKoatjCzJ5bVUhCePX3Zg1n1rqBuuZcC9g6Cr5
X-Received: by 2002:a17:90a:ec8d:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b8be92e6b5mr162803a91.8.1796946157877; 
 Thu, 10 Dec 2026 15:42:37 -0800 (PST)
X-Received: by 2002:a17:90a:ec8d:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b8be92e6b5mr162795a91.8.1796946157451; 
 Thu, 10 Dec 2026 15:42:37 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf002b59sm255319a91.4.2026.12.10.15.42.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:36 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Thu, 10 Dec 2026 15:42:12 -0800
Message-ID: <20261210234218.19900-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1b38ef cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=S922ePblsMLlYkmjfDUA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX3MzbeqUORLis
 InWZAM0lEpHS0fba67bLvgBCDXrOd70Pg1s/R3xv6ANuJyREwca7WBX54nzeihGe9nMSKKAxKCr
 3aWOcqOQ+3+E1r1q3g+HJfkMDvwWM58=
X-Proofpoint-ORIG-GUID: nqoC6E4bRLmd0mbKF0RGYNkZqwIVZcsK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX7bjWfKbEUFH9
 C3RO2YJcNYRsG84RJ1JDRjFNGRqGrZtKG8FVIYndVYxNP8lQBs2CPpXtg0x4UW3WeCyk7iooZ2o
 cLcZIAzlfQTSDTQ9lJub1JSXiAMbd4VpTJpl3XboHquw6zMBheiGxXXJGqieJzQDZuHjM7gbTPZ
 t9TX+A38sdHgnEuqvvbkpZ3AHDyUc3xLNo6pK6CocebHRCONEcPFXOEJpcddHL1Vf1t2LGBQcgX
 /c7hxgUgNXBjgq0sroREnXc1IopRPBqCXJTE4FG/8L/YXZGo2XmX7OMK5S4UgLupiPvli4YxjkD
 acMosJY00J/OCBJCHkdC8lMk1TLpZrSLNYuxmyYqMEL/R0g75IQYkVY1jrjULFC69e7sugwF2HA
 K2FQFg1/UgIMz4S+qOPHXeVHz0qpsVE329/QOjQO+fG+bPb5JvsorD3FH55jBxXPNGqxvQVHIK1
 1+QilQEvQSL9vpMF31Q==
X-Proofpoint-GUID: nqoC6E4bRLmd0mbKF0RGYNkZqwIVZcsK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094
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

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..63bd62be3fa1 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,8 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
+	struct drm_file *priv __free(kfree) = NULL;
+	struct file *fil __free(kfree) = NULL;
 	int ret;
 
 	/* Add the fake offset */
@@ -782,10 +782,8 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	priv = kzalloc_obj(*priv);
 	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +791,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	ret = drm_vma_node_allow(&obj->vma_node, priv);
 	if (ret)
-		goto out;
+		return ret;
 
 	ret = obj->dev->driver->fops->mmap(fil, vma);
 
 	drm_vma_node_revoke(&obj->vma_node, priv);
-out:
-	kfree(priv);
-	kfree(fil);
 
 	return ret;
 }
-- 
2.56.1

