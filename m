Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02522606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6pcXx/K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEKorBqr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FF701132E8;
	Thu, 17 Dec 2026 18:00:26 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D11F811329F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:05 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8T6D891052
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=f6pcXx/KZcK1bWdP
 i+/hFBW5ukgidznbI9N/WM1a3V1y979a5knJHhQ5nHFDuV42R1L4le7zBhwiEiir
 iqzNtVknxwwxXHOBdwElWRAZvXfuEmbKLJLS/O/APKTKTrpV7TOCFsdNct4/us4Y
 I6lk1HyXJLAmraNfzB0OaTs327VbgkmypxhScDlLfCFFkzrSIuTRFdKRjXK52zkn
 cpJ0OPdFZ/EtqEldCbhN4fKdHWtHtRHfgweNDlnLsRvY69iEKU6jEuXvOaZ5TSv1
 /APot91dUkgJHtwK6iVTEMzfTLSt1G9cI0W1P6mm9oDMG45scUZHTU6PEhPoO1Xw
 oFeDPQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1rxy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b456fee3b2so1041720a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530404; x=1798135204;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
 b=BEKorBqrPSOKiksbGFopPqbiS3n924pNL8OzdDhDc447I8xTfBKTm68LLwjBQI/Teq
 TCi/RmIlO/ay949XcDI0BqJ++oOokernm/oRnJD0192LMObxhASQwteMO0qdFyk5NjVR
 BihouZ6iV6e4+mTwwpLu+Nssy4Ns+gfDTYlm9I+QWn3QuNj0OLJ383zUGcYUOd/RVSDX
 WdbErCCZw7SeioD6Gz6Gp5rMcPy1Exmt640FLnzfcTZ4ZgvLcHWr+p6SmmmPpz7+Ahom
 3D8gW+sAbSZR4Eatb/xQ+uha2zQNYi4eN5H9XVSMbh2SorrHKMOnnyMYPcfEisN8gbS6
 RzpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530404; x=1798135204;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
 b=bi3tUQcLbS9oGtmXguvPGbWwL3oVong3CWAzQhNWMKfTgPU3/xK6Wwyw+nZzMjb477
 T14wSIyRSJrcfxzS4mrXCno6m/oXNDPmBPM0nWIiCRtto8wo8ynsKMyRZL/vF6rgmNhK
 XlaFPAOerj88NVuQmMdcF36DecYOrf+2rpUySIsvNcHrJFgSnxR5Kzalxw8GmiR/HlPo
 95MATvLh1tbsGUmF0p5/L3aFQkixUYMBYVaHcGEVHoroheVN+bbgNXGvmISi2bHBQmJq
 Rdnnb4x0Wj/HXmpMwnJltS7CBnvRpSjQQSUIUi9g5s0gLEEgsgkXLtGZR3ev9c5osNk+
 Hm3Q==
X-Gm-Message-State: AB4q+uG+w1b6RFRAIp8GClkwAtzAzWrPhGJpXzdfYnuTLJVEg0ie+5DG
 XgI7Y2PKzXASOJkK/IYOcB05icaWLXe5c84MiJ/Z8i4ElTqtfO1QGwB+Y09oD3Pl3GVwoOTd/uw
 aNrohko9cgM28uReW1LODDm1pIMPJY0bgp4zOpOWRJhLObuyPwu0FKoArwOAPzQ83EMxh3huJ0t
 EaX5k=
X-Gm-Gg: AZFdTZfmTH8FF3YSgBQOqe8B4vOzM3Dzaolb8Jdo2TpxcUBictMhE5HkaME8xHpaITC
 55gwbDIbGAC3kf9tfF8pdNcB9RFoCSuc/c595JDvZuJxx/jIq8T8LMLAjYOH2yosrzp0XgxltqQ
 sns32QSHpTYYdShJjJ/OmF33V3Kw6VvqgC2LbEguLmcUJesWEgq9zTlvMk/mP4HXM7T0Mj1tHes
 CcbnE8S8mn3nCVDGkC5O8UZtVQrvo+8WvYTqKOB+HYquF4OXrIM4dvF86S2czN7rlC4tTZkUh3f
 2eRtmvNs0+YB16HVRWWjpWCo5eoFsaoym8huDi6gWbfr2mLpn5F4DT4NMr3dQ5OONB7scj9e/wZ
 HWHU5iligv2jMsyyzPjp9BkWR7qgMzRP/uJquZq/JJTtYL+gL3XkxVqRZuyj4vi/D66xZrpPQ0O
 INNHgDnWmWvBuK7Go4ftl6z/bY2J9ee3rR5z6pTAo0rJ0bZp5rRQRcfGIGzs08SVhBwthYzFFc
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id
 98e67ed59e1d1-3b96f55a254mr1874607a91.8.1797530403853; 
 Thu, 17 Dec 2026 10:00:03 -0800 (PST)
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id
 98e67ed59e1d1-3b96f55a254mr1874582a91.8.1797530403318; 
 Thu, 17 Dec 2026 10:00:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b951712b8esm11372413a91.1.2026.12.17.10.00.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:02 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v6 2/7] dma-buf: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:48 -0800
Message-ID: <20261217175957.31567-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: BGehFYIrgruiW0ispLtl5sxY8LTrLhUi
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b242324 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: BGehFYIrgruiW0ispLtl5sxY8LTrLhUi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX+Wcnyt4TOkUh
 Zablssi26gJ7w+aOjcBjEmhfHjuF9gbhsIFtl0hGM4YM8jSXqD3tnBFkctv1ZsejWPdTGYsqt9Q
 Cipc2cnlr0SvVAWE8o6iWtn8QMPp6tuplDhJnukD7fOvAzot1iYedR7HGqnRgJUqaNisqtEdjfe
 7iFXz6PyxFGJbfiCqYNSKjv5MwSYSrzDfwVcCz9PTOXG84eJHXRGxayCuXGMhFY52B6oHey3QT7
 0/5W+NL4oz0pYjpoUWgDXRxRzgrl5TLBTKiPA7eD63hWNsw63s6IV2HGlRj2Zo3thAtBEWiw+Cg
 7lLxnyNwTYPQUgC3mK8XA0nmZEw34MfWIVhwqEmPaz1d1XMd131qVW1Z7iFsyw0V+w8WuXB6hfF
 Oh9F9RHKOd8L1p05ZSLcaObWG2P04i9qMV8wc7hEkDsZ/6sjJCu5PiAAzvO3Y4NXA5Q+whM7BbH
 Cl2Vm+GLOaayr2xGmZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX818rijIUZoKM
 QY4vU6ZwNuB/nIvndFEVUTcuqH9HO8dQd5XyRuPf7s3TCIq50lvU6m8/s2+WYqayahMj6dfIJuZ
 QR/yfPlDKm2nCNAXTWxBAEnDH85b2yA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071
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

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Christian König <christian.koenig@amd.com>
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

