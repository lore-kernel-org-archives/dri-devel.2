Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDF0606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA/xp6lV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HMg5RnOg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E867E113032;
	Thu, 10 Dec 2026 23:42:47 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32085113013
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:34 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAKtKAo1376071
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=bnA5SqhBu5k
 okyY1IPzwKREigIbo5fXAFbHMCLhH71Y=; b=WA/xp6lVCPhkZH6PSFCK4+Ew4fm
 /ehEQZO6KDPHDih08Ht3c4fihUVslVJVZtSQAj6iXMYRkkjESs3DKvy0kLCGyfWT
 t+6pQ/V/FA5uIA2f3HMwKFk5Uu55nbqofcEchAzFTph7E1Q9bC/wb82W7Nnrg50P
 6mTJuyD8/LnLZE4+TAEkLqj1i5mcC0eTYjQoI154xlUepePjQbz6LDzHYij52SrW
 KHTmLkkPyVsHO+0IRsdTlpz19MwK2P12dSSPEU7dnnVk5JzLI5+3BYZ0FvDq75xR
 FC9eds+OAHxCBUJUJiOvDso6bnB8uenUBBYNaiXg73X65UAyrkXnY1N1QgQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0gey-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f022026e60so758465ad.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946152; x=1797550952;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
 b=HMg5RnOgBRnG9tGSxzzKSp85Z5mPo2/OFlKElNlZXspqM7wj5BJgBtjvW+g3sUVSg+
 cCNIKDdpTGCdymS/qhz9FX8cSIqeObcCDEzDkg0tlNl4/icDiJ4Wu14ty++VNiYbdE64
 vevaVo6kZCp4TDC8rS9B8KP0nBgLK/slBgwJigLhyDaxVJqLia17MQGLLak1FVYS3Ctj
 sL7R2NiYaCUuqAGZq8me5ketTGwNwiDpduczd8/tjump2fUKQRpAok+Kwfzah1HJ6ORf
 0InhIrz3SG2em8OIJjXR2mwgixM83GWnUnGlexCM43HK453kefYE3bOkyXzceay51+7O
 wo6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946152; x=1797550952;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
 b=spT0qMNjwfeZWkrZR3J6MMaJRTeRQb7mj8sJ54c+LDkPCkQJAXlVwG0rK9WvlVYurR
 K8wOkC8kFjydbm/lnBxLryULhOSPopWru8w4Q3Qk+Zk8Gl2hzXsBfSy8nRCq/HZ6FRWO
 YUYPLgSEYZeo/RtMv7BoTgombZen5VQnsRi4TNSKtxTFdmOf9Lp+jAD1ECJmrdNefFDC
 LGv9yw3YqXKsFIKtun6yd4fhamST3BqELrSMTaHOHyGjmvnmTy+nMQDysbxxfYZMcDyC
 kn3lBcCFzQutOaFPgsVSH6DjHuBfF+byB9EPF9eFQ12mQKRgGTjZ1/TSMmbmV5jwQXvu
 LPTQ==
X-Gm-Message-State: AB4q+uET7errHJWKMLmsh4kOGTT5sNYjVEuCFl+xJy62EzxjBlBGupQv
 pxEQtzRizZq34wFRdrYNBuA6/rofkM0cOeby4GVSIKygjzsN1J2iFbYgJCnD9KUkhjr9FL6vRBO
 oh9MYI7x3jKeB5RZw86Sv+hfkDEcN/lPl0WOEAGRhZBDDQ/iiNdPR3gZy338aDStXA/+TpuK7Xe
 hGpAM=
X-Gm-Gg: AZFdTZdKXMiYuU07B4qCAf2ni7W1cj1P+ouvrXqv8iyjOoazYINvhVTw6waPG/uh48v
 K2O02a6fBy9QkCE5LLiIBtDqbXgiBTs3Y37PYcPEbBf20fnl2DzMywyLIDpX5TnPDXsWpm0JBqh
 FoaLAF1qVoam2/2SI8d8jXs69+wnEyWPusxNGBeIghRrNs+f6YxC4kdmSNIunk2Fq2EvM3FiXrC
 xCyoOE0lnanfBmk8aDBX1qH2gyrnQIUsFqiAQ2lEgc+ioxCcSKgXw+PrjwvUJJLC9aXZFuJFvRw
 M2Et6ZJaF2kzhqDWKP+O4PNlT5ZGhZrDBy8YCuWUaMwFfV7NIjgdbuflUWPCWVin6mLx82/1Fkp
 SvmHwJBaMWCbLbP7sUkI5YRvR+/vvGTlppioWvCUYzTu67BbF+Iahej7WLfuMNfzN02lUgFbB21
 HIUAVyIiISFnS1j0HI13KnFktrqlqDnr7VK6FNq0t8opztyYDSs59D6qqGPWFm
X-Received: by 2002:a17:902:e850:b0:2dd:c100:2521 with SMTP id
 d9443c01a7336-2f47d3bd5e8mr4671375ad.42.1796946152263; 
 Thu, 10 Dec 2026 15:42:32 -0800 (PST)
X-Received: by 2002:a17:902:e850:b0:2dd:c100:2521 with SMTP id
 d9443c01a7336-2f47d3bd5e8mr4671165ad.42.1796946151824; 
 Thu, 10 Dec 2026 15:42:31 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d976640sm2950655ad.18.2026.12.10.15.42.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:31 -0800 (PST)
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
Subject: [PATCH v3 1/7] drm/gem: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:08 -0800
Message-ID: <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX78vkPo1KJfb6
 vTcbPLk/DwAkkHCcjVEPwUX7sC4nhSG2Tr2Ulqa/wd1KNj96dQtBYJeO92nXZ2FkqmPNMxwhPhF
 BkBRAldyw6kGm+R+auAeYu/QJ7aCsrO0FPz4OeAM3rZvNQySEZ37iNob1T7/dNsxprc3pwhn0bw
 KHjSrC61h+8s7WZmu/GKB3NiPWuUgAvqtr6ou+fR509VApSu43kyTcX3rVzGHU0/IiVDhjrSqZp
 yybpJybVSpEhW0RZS/aH7nwxTx10I0ZDghZKNOJwnriVSfT7wyRG/OmfUkGmYxnT9U0YnDEwpDd
 w7JceoZQEcNvBEisA8Sgo/ur1ewGzLELshw9nug0XCoC5TNyUe33XO6IQWifI1519LYPloUBT1a
 DY/HUaS23JAkypPEp34zKRjDnFMgGqpnE566rq0/v1jN6Fn7LuGtvVJmojnjFxsaNIpPhWXdkMS
 l7m4W5rZD1MgjQ5q61A==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b38e9 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Io5K2HDfJLuhCJPp9CsppoAMYxvvsQdx
X-Proofpoint-GUID: Io5K2HDfJLuhCJPp9CsppoAMYxvvsQdx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXw2h7X0Ztmaf4
 fg+rE4JUuwAXFl/LyFB4/8N0s/HKSe1Jm69wE4/FxV5tOccfx2HjTsrIGD/3bmIVgDNRPuHMpcB
 IlKi23dxzrJg3a71e4GhdDk/g14dv1c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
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
index ed329408acbe..3f21a81f6f7c 100644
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
 
+DEFINE_FREE(drm_gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(drm_gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

