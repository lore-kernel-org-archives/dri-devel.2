Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A61A606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2J1ctlv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YnZLs1d0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 904D5112A9A;
	Wed, 16 Dec 2026 23:19:33 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DB6210E42B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:13 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK70932040120
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=; b=Q2J1ctlvyD6JanjF
 iyV71D9H0Wx8OScILh3s+KmBoDu7UqBM5nCHe4Hyle3zwPgz1xsK//O2yR9biiZg
 f0EhMVbZSDnRSPZQT+1QJkq6FMZCKmhk5GxjVEadNb1fSH1ET8CkprNDe5IZC2l4
 xnXqFvSt65aghlFk2tf66m0SmxyHNFyYi9uqo1YYWEITA6g/cUsUWeyk+d1kqmy1
 16kIshvpzR6az+U/JlQXbkjZocvvNuXZSYR7JEJzzT5RWnrXAeIe6LP60NQ229wA
 IyIDR8b0Ja6aP8uor7JpaJtLI5jOL28vhJdWcNJ84ju1684orF/RvJgHl5OJ/UGj
 kN8D5A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c926c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:12 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f398eed127so1956245ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463151; x=1798067951;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
 b=YnZLs1d0/VVY3IfwCTVYqeQQei0h+CR7nZg6jxkbSbVzWm1kaQVLVB0LujbHo/8RXl
 IMikT2LWV3Bw0T60nMSVzzIYkF7CuH/yyflp9vor/FRmw3MHg01FoukFz6rOot1PHB2l
 +iSKKIy8oI0o6I+OTGMnM7oFeYpMClDolSXOoVoqX0zbUgFMx6Pu07b3OSX6LnZM6KSH
 n9vCBJfyuTxoREnUiv3V5kA+Sb2vpVWlas2w6n9CZxt32lJod6mY1WYUkHT6BPQ6cq2w
 QZPcqX9aGcG1EbpdAjOD8BBx/8jnSI8sMarnZJMSJP4p38+cP3W4Qf4kGeSymVkXa9ed
 yZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463151; x=1798067951;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
 b=uEIs0LYJmUlFnnpghtm0lpUfMH6W4KxgYUvAfH0vM5QgAn2XB3SJ2Ex9ul/gF5T6hK
 loRt9MIsfG37k5+rGMtNJBAvYn4O/7csPnBbW+9R3UiyBA/9TK/upyw3KtloTIfCJTBt
 PDUey0vvAHJaLHLemZ/xKoE0uXqWCG3zETJGS9EDrP5SAeBH3k6WW5wlfvECgA6uD11t
 oyPrkm19c0HFtH7dWY0Gv64arG0LAMzFU/W+n5Z1YhUHLdP91qwmiucFmIpUKNsOI7v9
 21TxeeRKfpuIZPgtonh23fyFiQmta+DzFxBKj8s7gX78kxqVvXVQAtAzS4QbbezYlwoZ
 aK1w==
X-Gm-Message-State: AB4q+uH+PfNBlQXiONebnUySGXPiFN1G9r4rqsdstnWUr1GsbSJB2srV
 nqNCER1jncX7K9+cjGfvHMbLkJo+hlvOIBOVtEtbjhTUNEeEG1v+pZ0XTBTttu5Dfl5Os4sRGwq
 3os5AH8urmWlFbOsSmoImNSCVlIOZpPQkaUik0WRyAWZZHB2PufOd9BcQQOWkSar+1awBfPvY6H
 kwPkM=
X-Gm-Gg: AZFdTZd/S0wkBOYWvKJipBpe71herGV+yg8EgQos92MQQIwlXMnFM9OkJIvPh92tepx
 6T1pvlsZRj6/3cGTvvu/yi4Z05et3O1kNoTWYa6meOTeCfA+QAd5wyOPAnpz3Q+sbRGaHJEFctB
 egY/gMGVJ0gswpmZ4a5JrZGntcIEcT5kIZVUY785+XOq8xctPPwDLklC/kIXdixOi6ddmotXiak
 lODJVE4TPPctCPI/ZV8JNJG2xp3UPs4rYsaOuMCG8AuW1mlXEJjvevncVDQldeirYsbv7j3vohl
 EbMyzh2Km93KmdR3x42J9jqm7VB8fdkD1yF7D8Z+DPJrdOH8WpqLJggKR7ehiW0/TIkPehulY9t
 MN3efbf3dRFEVcNHY1rJkk1NXi2rOF2u1kN6GfJPTOjmDwnyznLnG0lvF1NBTXBfFCO8CcRZtIC
 MhtShFiV5uQ2cDmFLD8PgfhFLX2M6t46V/V2cHd80FD5W1eoQ9Ab4N/L3njJvFrVB+w+GLJJU=
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id
 d9443c01a7336-2f5488e072dmr544385ad.7.1797463150768; 
 Wed, 16 Dec 2026 15:19:10 -0800 (PST)
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id
 d9443c01a7336-2f5488e072dmr543315ad.7.1797463150244; 
 Wed, 16 Dec 2026 15:19:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f540212798sm4300915ad.8.2026.12.16.15.19.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:19:09 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Jiwoo Kim <arpe1618@gmail.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Wed, 16 Dec 2026 15:18:46 -0800
Message-ID: <20261216231856.42175-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: uhhC-xSIq6xaTlDrQeNw64m2D1bjC96i
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b231c70 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=nmAfNrW_VNmcky8pOgQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXytM16CaFjOHN
 6MQXMnFq51lBUV9p+iTfCNjd/1MjH/MO3ufJ2Em1nZ67r6xAh+256RmeDq/UoGXx6Fk7t75GS+F
 uEJ+7ZeM0t46x7L9/G5RfqAa6h7Ux9c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwR58nrZHoeOy
 C7cdp7+ejtMaT/q8RqVJU/n1EURZ8lQoagoxipdKi+LvKlZV2oJtdfAiT3a8YtW/S/+5YiDND2H
 q3rS8FkJ20A9R8C4FUOJ8WCRomDYupL65dEzrVJKTzBIf3GO2bf7xgtgduPQY3+QqOTgp4BXier
 GvhnpaQl8VP0IYIcTef+NDXOGAciMk+DBfgs/DE/q1YIcd3fOzFbOA/FpuHzv8LBLjm6M8OBv2N
 T7OrmL+576fqxhQycEuAg0Goalq8dUw6uCVfknpP5C6oPclP9fIsviZwmvOLj5rLPoFmmTElAHY
 vhLKCl9O8vPpV0Hkqef4uD2XBa+rAROtKCByBgP9g8dOmsUDeR3HutTVqkhtsTqPI3/B/T0IsFk
 W1B8eZZ6kpW4lfFiDs/2wHLJ2a31hitQzkpDdntN9aTnzjWlOCGYDaXG8fVwE12GnLrbVvpafnS
 qorfhNUIN9obttUVbog==
X-Proofpoint-ORIG-GUID: uhhC-xSIq6xaTlDrQeNw64m2D1bjC96i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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

Make error handling vs refcnting paths easier by allowing a dma_fence to
be annotated with __free(dma_fence).

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-fence.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
index dd07d128adc3..93c04555495c 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *fence)
 		kref_put(&fence->refcount, dma_fence_release);
 }
 
+DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dma_fence_put(_T))
+
 /**
  * dma_fence_get - increases refcount of the fence
  * @fence: fence to increase refcount of
-- 
2.56.1

