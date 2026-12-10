Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA7F606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo6JNLsR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xv5zYiZI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 338C110E7F8;
	Thu, 10 Dec 2026 02:16:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD3C810E7F8
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:16:12 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA28cIY513198
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:16:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phx
 Hu+HJg9o=; b=Lo6JNLsRIU3s2U4RhF4kW2vR1qFora8UveEJocJwHu4h29vhjiu
 PuNcvFSFXncfvCHr7/VMQFeDbNHIwhOH5ZIk0Lrll3+SLZJn+Jkp4NDlOZ2TG3Ok
 x3W2d81cjUcYre/dVeqHhf2dEF7UPl0vvG5Wzh+T3+E7AAAZscAK94Lohe9ETHBr
 GySstFwUytJV5y49cWkiIjHfzfHIzFSJBBUUOVfGWOCDd1o4EOmtcjKKhbIev9tm
 ch/V+wndYkGjTGjpj7E/nPT4YJ4g3MtrXFyXB9p5FAmUikmvGHpefJqj/P0n1LKm
 2mm9NVlXxpGHrPAqUjja+KU9906S49zXQSg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k1jry-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:16:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f04004edf1so11446635ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 18:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796868970; x=1797473770;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
 b=Xv5zYiZIeHkyvASqqxWeT2yL/xZRZbXN9ogqD/FA/LoXaBWEsC07RYDTUlP8JBOTLg
 lKOIHvRQeNpscF0aK1/5QgpIB63mrZu2MwRHtTOhVAk6LOw6Gtl3lMxPWVZ/906HZTqD
 reC4W2gBWUDdDRy8pqRkg+esOEVs6pABRNiLz4YWEn+R6CrlkYz7lmpmZPYHfkmztdJL
 3BO6B64ADO4UzoHWa7eB6LyTqtj14u+PTyW7VMXi7izsX7RwWO3yLaeGs3BlnM+F8pf3
 HjfNbBGu39mM0fYpBggRYEwkZks5t3es/2Lvlder3iNczueENgDYXNTECb8ufcOfMYHa
 Kq1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796868970; x=1797473770;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
 b=GxCB2o0RsPjkpv9s6lGsqyL8A5thq71YHdVCIHC1uXfvgm+eUOmZ68jQXZJlw/G29W
 6sUQndGl3uL/+3/ypdCEzTQy3sPECn834BwmsGz9ObkgYemCCSWHe91ekl8ylNOb85nE
 7pOuKvO9AhwDUeQUf1k2g6wWt8uI83ApW9B4OmGs9ib9lJFtBAmwnQIyrMUsUdLlDiS5
 O1+t9cU9GhUh9DGMfyGfU2eYmLk7lGlz0T3WVZk2WklI6vEJr57MKY4WQ8jg2jM1+Ip2
 17FsBc+94k+L+Kxe8x7ltKH5YGxvCLf8ZE6b6dMBXwmwVmDef4ilYfmUmb7tKJQuCNMJ
 JELw==
X-Gm-Message-State: AB4q+uGvYZJ44Cwap0SyoVdJa0xFOPLWLiqjblKzSMANukh31qu7YwBH
 BhzCAb3CpL3jnx/LBk+wtamNeY6nG8kdhHyFf4F9/niLOpohQnHRILK6g9o7vqdjLJsnrjw4jDA
 1ZAWN/aTJPO5Z625Yr+3+0XbsmrSF9Mqj2gcrihEWMfyHNzgjfkV+2VA0pimHOFWmx3Kwkqq4Qu
 x4mxQ=
X-Gm-Gg: AZFdTZcjH0QZ4sXZ8s93sR+I+Iak4Dit0u+/qB6+t2XyT8q0R6bGLWn+VWhEaHccyhU
 JvHRfThFCwdaXBnPu+DBMMhP3JMCx7ttvkk8X0pfu5XI0p+zCwNx8nSdKyulms9ckod1CqVn7tG
 x8C+2Ep0p6m+OkIWynnnyIBOpT/iMYNL0KTnmjtXL1YYMQACumUpDL8n8XoqUZf8QyPy30kcAPq
 oEyLLdfdCNxTjZsW+Qc+DkizUvC97u13iru6hrcsa7zkcCliMEdNfmfXUeXd0l2dqR9lD1Psclu
 Be8Wv2hn92H+1BNcZeHs+UQhYQuBvqR/Mhr7b6gXOeB7ZwFHiQzcYCgbxee78OHbIPx/NOLI9lc
 hAVIYm0yFYAJidDcb/u5eNB0GQnfc/GchEd8cO3DKoAUchJEFcu4jVgHj+lmXBV5BG5H0tSCkXx
 mT/E2Ua6RY1A1bd0LKdKMtiQSKaD4C7rCNcy1AW4JWQB+YbCPCyM2BPhS6vyT/
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id
 d9443c01a7336-2f42c5586a1mr41526935ad.65.1796868970178; 
 Wed, 09 Dec 2026 18:16:10 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id
 d9443c01a7336-2f42c5586a1mr41526715ad.65.1796868969713; 
 Wed, 09 Dec 2026 18:16:09 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3e0a30sm27636365ad.53.2026.12.09.18.16.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:16:09 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2] drm/gem: Add some cleanup
Date: Wed,  9 Dec 2026 18:16:04 -0800
Message-ID: <20261210021604.1586988-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: yS5ayO0isq_n7PqBninH7Tq1BlW5OV3U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX7eWIjoGhQ/PA
 36R060moaPtAtRcvZoZCF7CnrzH6lCQJi0u0UCEEu17A7v1LHw6DIsndWCNqp1oOVSLkTsOtTqO
 +P41yvr697chlu1tYX52RzkV0/2nYU0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX5LhwBiCY0RRh
 Qd6JZG90vGRP0L8MJVbvO04haV/iAaIpEkccuzOW+MbCSX37255CSBLvdkNdSMuDDl2kyC2wjPq
 H4M731V0d/P8iID1Ypx+pXzLLMfg1sOPVQ00RGoBFvQpG9vvjVMQjk0R1mo3Jnc0zZo8+P1UIoi
 rFo4hQLZf9pC1qMTSDlKAfXjxTSXMFkKv9Khf2B9CDDZI+3HOYPhJITZD4f+RDlZQBVID00Jqof
 2kUpGV9IcQvrbL3/JFqzMq1aEd/5OcnQ45bJJyvA6Qrr33ZZ/nP63Xffeu0fymcL+NbRrA+7aw6
 tMD3iu43bUU871LSd/BlDDesS4AdgNin12k/7wCi3n3FUmYPDaN9XcALExOtFqEmsT7vsVCuOpD
 wRM4zJAGGf80yjrJKOZzjxYvcZvjztGYG94/HugpJwP040EiCyC6/fQ3n3VALFhgMNmKMYKqYFj
 4BbZQXYWE1qwh5ZgEyA==
X-Proofpoint-ORIG-GUID: yS5ayO0isq_n7PqBninH7Tq1BlW5OV3U
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a0b6b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100008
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

This lets you do things like:

	struct drm_gem_object *obj __free(gem_put) =
		drm_gem_object_lookup(file, handle);

or:

	guard(gem_ref)(obj);

And get automagic drm_gem_object_put()s, to simplify error unwinding,
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/drm/drm_gem.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..f10a39c1b32b 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

