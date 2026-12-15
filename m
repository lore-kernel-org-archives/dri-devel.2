Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FA7606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBWehR3g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BVwHN9ut
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 487711122E8;
	Tue, 15 Dec 2026 22:38:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09FBD112389
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:54 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGs8O1462205
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=uERK016HrBY
 4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=; b=iBWehR3g2yIgkJM1czvG2G/UA8g
 g4LLNHTkM/OT5ymnA4lXFrVnE6Bi2OvLcq7Sv0LzWHbMrjw0EG/PDNkGu+D4ozS9
 tHKsk4BVDp+PkW7bcNS3sP/VjW3OyTcD0037g9y7iqdG1f15TMAaMYHN+X4LlwKT
 utGDoQbyKJIVWVX5k2Q+R1yWcFnALYSyxnYrkrywGRRzKkDrqT7idMAS7VaSKd7R
 54fj/bKA6pAxDLcHij18ABCcBNTlNwZBgDBkSdjEqmtRyYHIHmUkW8k/a5lfVbRR
 uES8U7QHZK5jA9vYD0s7A1RpaVgOF/ysP/w4nQBABWyDrMW7XVCHK/BRKsA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49e48-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:53 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f05b674e3eso14889935ad.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374273; x=1797979073;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
 b=BVwHN9utINvVHHjCiI2CXY+Onvr6CxtINPdlHokVz3iDZhso8vjHxMwwusQqVPx1Mm
 +4ITordfLdNtocIMqWzc0mQzaXB7Ti0KMYQL/tdZmsFRfZZEMAhRuNE9i3Fnw66QbTni
 Cy6jJEriXhttYAlYE4tX+xwcO0ip1kIj34HFALW0MhMZ6hiHk7qeLFlFDr33eymPhaoO
 PvNNXoxVsYUdSclA2UYLk/3w4fH7yt1Walv59RXRtThNKo5Nt6nAsMyZ4tdiYW873UB7
 /serSxBjF7uVnCeLWpeUlEq4YkKp7RX2e/x0Pa+L0DFCzGlZuRTE19AMwOTWvAgohBpD
 ViBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374273; x=1797979073;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
 b=Xgxc4W1GQgAeU4WkeBqs5AejNECdvlre49o+MPDJKY2aro8AuXTXm24kYMBuS7fRi1
 0bd+4kHcJSAzG0ERm3NpCIW4evIwi825xuUlTl2725YuDUdffdCH1aJ48Zum5OUN6Tud
 sKUsHFZG7D60B45zPjx0XPefitaCw2yQSN+f/YGsI0FjxKImxjOpv2X8yOs09Nx2n108
 59jUsy2LkSXJctfuVuB8uTrV5S40Wp3Fzf9OfHRwaGtrp9b4WHyJdOmk/YZPKVq0R2VH
 eINAiLl236QvRoSm0tqyttnHmxKe4LX8QaZJNrLxXi1I7N4AM2R2a/UcwW8T2vF2g/Bn
 4qJQ==
X-Gm-Message-State: AB4q+uHW+LAmqK2RbtbNYFvs+rRe5VrD99m/2WWhFRPTTpokrkqcDD9X
 xz8UzV3cZM2su+Rvo19zJVa8Hraz8MvSm0J4EF6GkIhP/nntLyrbx7GRxPfOYSzbdIFrZryjAid
 piSTW+aoFjZgPAsHmNzPLZ6aE2jmyBs39qoHrpwqxlEgIQccjO6Qo12Hn5i/rhNd5p2mkVcBsI+
 GUn9M=
X-Gm-Gg: AZFdTZeXLNodgfj1BK3IXnhEWjPP5XslKrH1zvjjz02BFp+CkaMkvmfGgPHqFTwVkve
 UlWLM4/Vk4Aq1sjn+VUrEwsqc3d1LH78sKMriTr+iUlJSrTIuwfgjg6NMLJb4TrIm/mthncVM74
 QYOnDYzZxbn/JQMM689aXW4V95YJpe6MELYmkcnbfIHeG2VXyPAenMX7QQ1EzD10WS5IvOyDg/t
 segv+jc9DxH6TandOHY+js2jyIAjNnV82TTYGG5HXSb5bQIAM9EYbYi+GA1m/eYxWYD+aFZSrNd
 S2ErIUUlzyR1aWwXXV6N2TVShgB8o4okNOjBuMujrSanURSjJBkOVfC9wcn1U/fuZoGnsYwCJJW
 tzAFAodz0b6+069tgrrmjYb+EuMStqbMDrbllXklgKJFIEyKEDL3J5roWlolwBB00fnNJiOBgdr
 o7v/tktpWpnZ6HIWlICSvytxpK4XxM98SPuyboy5sOd9uiCTQyxmJuYCq4xA0O
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f51ff03619mr6426555ad.54.1797374272858; 
 Tue, 15 Dec 2026 14:37:52 -0800 (PST)
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f51ff03619mr6426425ad.54.1797374272381; 
 Tue, 15 Dec 2026 14:37:52 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a28b30sm29602775ad.13.2026.12.15.14.37.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:37:51 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Tue, 15 Dec 2026 14:37:32 -0800
Message-ID: <20261215223743.233144-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXyHXRN+OltVYc
 rNlMJfWkBF8sp+MAH/W0kBbU1n5hXKFdVBjX7lN5NvHGCz/sciA7peHnHqn3/YiI3iVF8W9Izfj
 JbEQ548Pe8jU5giQycE9S3Nuigbxirs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX79YszGMdpVUW
 Ibub5SGjnrp5Spwg2Tj60E6y1fV+F99vJQtI8PW6ptljD8jmXzgyyOEno1UbVIaJJKutNcct9zv
 pCJRbFh62I0HTmLUY39wYiM2hTMJU5nbjUPTSvfv2eoziICJuA72PmrPAtVNpeI0JOfgv0UFGYQ
 Q4PPU8KJSbc8Iom2/smCt0SrPMg+KUrKojy4nzEt4OwTmVcC1BxcBVE1zbFOs8xh9dc1Wkbm9R5
 MAJ+hSZupwLoU/x5PgS11wIbNMpJ7m7MhZurAYF3ohivrD+OJh/XOXlOKWDugaclj/4Lu2M5SC6
 0iGQ5q0yuQWMg8Y5VanKZP4HuSaBT6wRRxiFB2kqwCh1ZoYZ0lghF4rXiFi2zq+Xm8gJ2ZUOwcU
 lMQpAHic4A3sanHLOyMeUBIZkZrxAWsqYpsg1RDN6BazxbZ35EqVosQAYPKXXAOEQE5aPMMcYOa
 elL9ojUZZjmtFe0veIQ==
X-Proofpoint-ORIG-GUID: qqsSV5QmUFxrHblvlZQix9irhh_U-Hfg
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21c141 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=nmAfNrW_VNmcky8pOgQA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: qqsSV5QmUFxrHblvlZQix9irhh_U-Hfg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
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

