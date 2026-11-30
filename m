Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB19D606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNOuDLVu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyXZLXcA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 136A110E18D;
	Mon, 30 Nov 2026 04:52:49 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B535910E18D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 04:52:37 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU0k8TU2080258
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 04:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1
 Tc2u5bXQ=; b=pNOuDLVuhfkmW1XFhQ2xfnQsptGB0c1gvRkOrYuYjcqPatfWC/J
 vdCIyATQ8lfaC0SP7gR9siBHiuTK5TjRiIepi8LTf2zGxdnygkJ+6ioCfHL+mUZe
 Fn9ClfEKtxbQ3KQMwzFlHZ0XRpkmI/9bJLCfaUJlTrHM5h1BdN7rgVrpR7lbGVWc
 n+9NWCXpJBHrFk4OYq9U3XknDoNlwPsbPEf8Y5M5vkYHl0hcS5qT1WTln0LaSH9c
 4/EjIuXLR96S3S17SFXlK6htlQvFCHTyI1v/pApIuX8EhizQvrME293W7Rfx0x4/
 P2CYaSXghoOAhO76hyRjAEf7snkdQ8v4cow==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnemy90-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 04:52:37 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b4232374d6so13527268a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 20:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796014356; x=1796619156;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
 b=TyXZLXcALE7oOObB9frHNzMt3LpaVqIZWHEJVPSoS2HJmy4UdXPNxNkteOxKkT00UD
 jZdCduOFZYiOFgDmGnTgiA/ddpkc78uqYKVp+tvJA7jYU8njfnoJY40HS5tftXaIJBcx
 Mb/XrlvtNr8gXKD3qrcUQig5OOxM2OvJxOGfPbAgM3EmXJmlCU2YpOQyB/yGJOqAbz3d
 9ax3U0o8yNPxuYfEAeIlCthcXVEJdGwphCBYZ/mVgZdhvja75hQoGt8M5T2XHk1ZXxlh
 ytAQ0LLLOsmRPbYjCqSZMXZpRB+CwlXBtEUs3qDcwqrvDY75eoKvsVectFuCKd94LsFc
 R0Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796014356; x=1796619156;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
 b=fvhV9vi9kWAlssUODHrZ6ZECmvJerqhBhQoFgzu4jpoOL1wXTB9s3lWwg/r7cz9rzj
 a2qzicy2T1LcsclymrWHT+YUvbIVYo0ZCnXP8pHpZ1aXFfEtKkANkU2G1lGLbDziYf8n
 4vZLzH5MBh33wL+RLZu/uwBiHFRAkGAG03CWlpvGFmWcgmnzjuk5zWxJTKxYN7/oN7+6
 mYWheHEiqLobRxd+ZWHz7hYUz76tMWroqmfmjZJGMj/0ohrFyBZmepZNbX8cxxdZnHeJ
 9JFXRduyqxuuPxt4s+07hfQIYHfFSVZ/bcXZ57amSXYgO4iLosq/S/iVCzAlL8I7OMxJ
 AjDg==
X-Forwarded-Encrypted: i=1;
 AL+hErF5TXatZ3SDkAcUrygZdGu9/iMmh4Z99Wwhw7AZINK2YoulO4k0vIag0N9OLzv+T/GxUa0yLORJgR4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+qny4O9cQJOR3J80nnZM6t6bvNYgOS1wpK1+OloSG4t80sy8lH
 F2MuA1ltvMDJJIs4TzjmtHvAtXhmjnWOnTJxfwXZG+YJBfPkIx7Z+626pqhTjqaqqbnOuclmjnJ
 3TxhiQLpjAiBaHYlb9efCN8MdF5ge57oGDPRDqGdg1PZui82Q4nglW8WWc8dQ20r8Oju+yltxR4
 vx4rd7TWtD
X-Gm-Gg: AZFdTZdPv7Ea7YEMFNUn5e11rDq6cmESiu3QibOL4LXwJABmAYGB/0IGFaePvo8l22g
 hIdwPxXT4SoV8za8UFRYmj/Q3A1GNslZWltSDCB0Alnuv7rfJFTgxBHYuim85ZLv3x0Ss3qlL/2
 cRsAB1PUqeeq1YFfv/1ZfThkkjLB4UaxJpP5l/hL+HqgFxEm32+iaCLnJJOcjrp/2y3kKdtiWX+
 4bQzRZlpzuPQ5305XJuDaMPk5/gz28zCKjWMb9g8s0ySRmDX+LYt9U/9n/jFBOe2TY+4WCV53Kn
 WewkC0o5gzliMR9/8jaXgoXUBltXtK3cmS/+HZil89l3/IvxA00P9bQkCwPSj75OI3hptuJNPQF
 TDn9WhOd4rb9T/wunkOaQb6Jj1mq7L2wZoKwND617gHGT/JVnnzuchryw5EwkRxHv8fTc1K/kwK
 lnDDXxcAE5nYIAxaw1hbXAXwz62ocqOzqrRH4E
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id
 98e67ed59e1d1-3b41c7e119bmr32607384a91.1.1796014356387; 
 Sun, 29 Nov 2026 20:52:36 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id
 98e67ed59e1d1-3b41c7e119bmr32607368a91.1.1796014355894; 
 Sun, 29 Nov 2026 20:52:35 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b420e1307csm49758276a91.7.2026.11.29.20.52.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:52:35 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf
 ops
Date: Mon, 30 Nov 2026 12:52:27 +0800
Message-ID: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: a17C13_NOFnefARDAjsMOM0ginwbtPbo
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d0115 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kF0whcv5XOhB4-z-mFgA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfXwlOjzIjEXDtW
 NRAAWKgA27knr1gtXd31ojEr1dazWjdm96RgFkef/UcNzG4iONkxxbu0Q8iMA9pfp70ytKG+YUl
 sb7cF1Or7az97ashkb1MA66Nebxpkmue70mvxpQueBiOMWkbqm53Vx7AMEj+2Ug78z8REJ2ne5H
 xeXsleQkLPxLBbyis3CJw5CuDx9Rt4PuM+CwjGVZ99h0rDhCK8lzPQrPdTIymhqPj4SAL7MYmch
 5ZtYy/gPuIOQ7JVGmHgr6wknoJxcKk12/TrN/18UJqYqXZmn4ACGyEr4IuEYV5C/t+9XkpieYfA
 kQlCCntOt+hGOmwBGBTigLRxyQjIKmD2A8lfxYOa07BoOP6V1D71eLToNd67ursoCf4g9T3xkR+
 xJLK8uZGkQ42s0lzk63309EtwIyKbkMXrUfDR0R5ceo507MfmM0a0eMTSdwKksRm8qKcsvZFHDc
 2w7sL4nWfQBix6VGUzQ==
X-Proofpoint-GUID: a17C13_NOFnefARDAjsMOM0ginwbtPbo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfXw4B/J8CwR3bL
 MiKfqNpCmtgmWTpJ5hGBk0dpFM5sMvAvjaC8/ATj+T5MnnbvKS5c7DRP2oWGhc1GidSlZDHnAJn
 9C4r4Z5W3as8uGLUkCtfzH93E26CptI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300019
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
dma-buf that can outlive the fastrpc file it was allocated from, but
it holds no reference on that file's fastrpc_user. The dma-buf
release, attach and mmap ops nevertheless dereference buf->fl->cctx
to strip the SID bits from the DSP address. If the fastrpc fd is
closed first, e.g. when the remoteproc is stopped, the dma-buf release
reads freed memory:

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
  ...
  Workqueue: events delayed_fput
  pc : fastrpc_release+0x34/0x70 [fastrpc]
  lr : dma_buf_release+0x40/0xa0
  Call trace:
   fastrpc_release+0x34/0x70 [fastrpc] (P)
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   delayed_fput+0x4c/0x68

Taking a reference on fastrpc_user from the dma-buf would create a
cycle, as fl->maps can hold the same dma-buf and is only released when
fastrpc_user is freed. Instead, save the handle returned by
dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
that the dma-buf ops no longer need fastrpc_user. Remove
fastrpc_ipa_to_dma_addr(), which has no users left.

The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
among many test cycles. Whether it happens depends on the dma-buf being
released after the fastrpc fd and on the freed fastrpc_user having been
reused.

Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index be183e55faa1..67a16b2368ba 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -230,6 +230,8 @@ struct fastrpc_buf {
 	struct device *dev;
 	void *virt;
 	dma_addr_t dma_addr;
+	/* Handle from dma_alloc_coherent(), without the SID bits */
+	dma_addr_t dma_handle;
 	u64 size;
 	/* Lock for dma buf attachments */
 	struct mutex lock;
@@ -371,14 +373,6 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
-/* Extract SMMU PA from consolidated IOVA */
-static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
-{
-	if (!cctx->soc_data->sid_pos)
-		return 0;
-	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
-}
-
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -482,8 +476,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -515,6 +508,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_handle = buf->dma_addr;
 	*obuf = buf;
 
 	return 0;
@@ -896,8 +890,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -945,8 +938,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
+				 size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
-- 
2.43.0

