Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D3F606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1sN4f/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ehFRqcQ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E64E111302C;
	Thu, 10 Dec 2026 23:42:48 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8B0511302D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:35 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAKtT1D1376164
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=9bT5TcLeHXV
 EtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=; b=H1sN4f/JKVBjztjkQ6DioWDYNeY
 TlRmxZ5HN3YXz7LvLzhltbwtXY0amehzcV8EBD65PWrLJVXKFFu9Ql8QGwE3Eohx
 yBl39gnhgHmDHvBE6LvGN/lGcu/tdzsrtQ484ahigHx9APgKJ+IffDPqapPpZlcI
 f7C0vPG4fUsCFNXUD10P5T9G09U6SKXqudsr8CS9msLPYO5F3XEjdHhWAprisgDn
 ++Z1BvhIbE2ZG8Nj2hbxPuD27/9eQHodI6mRMHrioxIpqR9cJWaEToMMozemozud
 vi83h/1Gg39hftxOHoH6FmRW+uqDdM0FMtSI2xIS3i0nh+FK2OyvcHna69A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0gf4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f08491d837so483305ad.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946154; x=1797550954;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
 b=ehFRqcQ3KV0uL5NX03YhO+nOvkR2Zj0Jh0btWXK1flbK6C4ZxmJ5EA9iMJSqDpazOx
 PUelmDKiT1ZlO0j0zQWuXzwtWFul0YGGEQUp76jCYaMS83IGc+d25ZbyjNnb4FDKJL1j
 TiGCJbxkPHslONmBxVdXcljoqBitXXkwNwNN0dk8LFnJbAn/eUrgciwuEnfdxU4lG99w
 Z6djZSP7WOW1nEaa2kyB7QDQOtwM+yNL0WYr5HHJfE2I+8cI3EYdGCzIkhajZclY43M4
 c4czT90De5D94yGEMSTIJcRWiz5fTebYcf2s6jYZQoV/WX9dqcUiIrdhxcrYaGegJkT0
 HL5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946154; x=1797550954;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
 b=qprq7upidPIwXxttZJzQzEJT7pGZc4GwuFRUDWcIMLsdJYBjjnUYCaFhvPXcegw74x
 WtpQSK/NodzNHIQ4fcLo22jbFBSPBVA7h+U6dughmhhxN4C/okbq+fkKGdl5I7bua5gK
 IA95ScuMae+qkTXiiO4mqUa+2qB7Dcd6/mycLZvrMgwFyubuzcdVKpEUnDB2uhmHl3ZT
 BSPoorh4lsH7g5lGItS5QJqBTjLKVC5C51Y7DyvBQirnqiyIUoDrwy696hj8TEMAQU/f
 zlbudC3Mrx+xIGzhkPLDMx6nXP8J1VJoQAa+Vb0sIa/6XscEUY1P7igEbmjjQa/xRtPq
 dCKQ==
X-Gm-Message-State: AB4q+uEEqsFMC4nT0XOswle7N+DEUHHC8ir3LvtMCtdKsSfl99MtNzql
 o0hmsH66s6o4eWLc/6KAH6o2BkEqfwEZOjDgleeIPuqoolrN9qzy6wPghM+l+IF5mQbMSbbwp/O
 1SAMPrRChi5WpDXSvs43x3VZDXK3uLqQmW6iApzQJG/Nu8Ly2tO6o0DnXxl7VaCfnAb6JzOOPO3
 U3qVM=
X-Gm-Gg: AZFdTZcjED73/yBequF3+bJLL8R3GUGs+lK9YDxhl0N5YsL3UCstWwsY5zPb9N3xCsx
 Ms1WIeuJtcekErnBDXxpFvoWLxp4gZDLTv/z5yf+IwBWcRDACurSIJfR6/c9mCTNLSzpJ7IqP9k
 h6n7kg+V3Y8tQ53bE1MvXAKFsSPWq9V8kFnvxhMbbaFdNuG+Ri9n5RuhWL/Lb39EmhG6ymkyotB
 1g3PKo0+apQ/kmKttN8knMBeP+8dCsgVQ70/XVX1arO7WS1dRf3ApUQA9+R23w8qvr4K00bV7ku
 Nnc+gtIg3OckYD2tmDxydnCnRJ86d9w3euLX0s/SLHMkvVTNYP47YAkzoddBO1wEpZb9fkbJWJt
 UnyTFahjJoTBDu7Cn7riG9UvakjP/50weUW2iLaAR9yw2q1FPJrIpfChBO7e3JSo8gKBXOQdQ6S
 4HE1Fx3n+GvgkFWdoev226XIPhrk2j7pIBzSit3i3/vFgs780OdAqW22BFfB+T
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id
 d9443c01a7336-2f47ba082cdmr8298635ad.44.1796946153659; 
 Thu, 10 Dec 2026 15:42:33 -0800 (PST)
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id
 d9443c01a7336-2f47ba082cdmr8298445ad.44.1796946153182; 
 Thu, 10 Dec 2026 15:42:33 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d8d513csm3155155ad.10.2026.12.10.15.42.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:32 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 2/7] dma-buf: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:09 -0800
Message-ID: <20261210234218.19900-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXz+XQeHNqZXam
 kR0tZc7LkwLqmef0OCW8dxDbAdCgKfuSF91R21W2gK0TJhtMDjDFAdpMLhAcwKQ6zESXaaYKxKw
 Xotjiuo3B8PTJK5D4BT6cb7wKqGmnyQZcS9ak5l3SMy4oc1sUS42l6bifD473t6AuwdkEp3UBZs
 FhWxoO+u/tUDpHH8mcSDBkPZ3xyCbi1OhJ/Mm8wPWeDG79F5bP4eynllDNEZkY//PKyS+6yjelX
 kLoNaOMJgqRiIUZxtU/Ktvxusy1BhNboAgTMRKzbNzmpETgviCbYD1lRn3sJAw8fSmx0SzkPQn9
 xuIwzVlbC4nAUCGnh9K7T0cRdJI4whkyJSpfFO7DNULxsb+JX7wOwvmLgoyvjC5dWfgsl9/Mer+
 0WgrFFhtuPguZKB9L3A+uvaJDCLoABXbpjUvKJjD3cg1VkMSrMDsSKLql4RDHVgVNDZXB9Sw6E8
 LV2ED2LzBEnHfh0S4PA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b38ea cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VOolQKjqcHa52rGnd3QA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: BQwtugCPfqJ0ZyDprrUpSQDG5G375jtV
X-Proofpoint-GUID: BQwtugCPfqJ0ZyDprrUpSQDG5G375jtV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX8CriYMvbIK4I
 scjXVZmmK5sC0SJ0mcLoHqPcKpfJo4IKkvMTr3QlmK0AXFG/2pxFtl8JDQ9rx7Zwm9Z1vdl0DFN
 SxRvWq/zZo9LaWkGO+fbkwNgGRnUS2Q=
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

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

