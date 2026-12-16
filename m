Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659B7606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFUVwGSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U5+Mgomt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFF6510EA7B;
	Wed, 16 Dec 2026 23:19:27 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EAE110E43F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:15 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6oXE1411336
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=; b=HFUVwGSR6r/+imjY
 FAUUtfbnobY4zLC59dUq3vy8gxP4EVZyjfPhrB78l9zYtAOkNLJbyNpTsRx+lCxp
 WGMykSnYIWktT667U2NpT2IQxey6opl64jsApDfTmdEy3CjttntlEJsE/f8Ck1JV
 H/QgvfI3u9YAfCHhi8We7xMQb65CAwMhSCxNr5UNWZMqoA353FhEtqBDHjj979Pf
 zv1Izl9r0RMZEDFzyiPhmYbOprFmWy2RJ5pnB4IB0dLSFuujs3dmV/CvLYCAyHQq
 RAgDGpg4dEvcv5z6ZJ1gH3Gau87Srv9I46Cmum0N3qt/hbhX3REmnEXdx+7kwMI6
 QH6oNA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kaex-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b4092b645aso64206a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463153; x=1798067953;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
 b=U5+MgomtZUumH/R2FfL4hD0JXa/mH5X3C0E7+tw69VkHAfuUjl4CgXCtt5X4taE8Gh
 Nfy/h9pG7tlZJuPvd0BHikwkk0Vf6UZKtVwh2BAElTF4hLYdbiToizeDKYbBAp3bcyRQ
 YEMosHWYnb1huKFHB51LmOvGnBpNEKb/e0DNf+icKgiZYqsI0IaO+32r5QjIbdsvmPOa
 oHaIGi+XaKYQKw74bU07BXpmRHKEmo1QH6Nm+xXSD7MyXrZgLvEN3sbH4KO6HuOWi9WS
 K+rZxixSY511k4dyFU/a/AsuF+dwqfFI09+r4hKTu0ScOlT1Jt+0qLm/nc+ADfAyHNEj
 GOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463153; x=1798067953;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
 b=oNufDXy49J3rA5vTwWMx1gee0TTqKN5+7OA9fT7QRAaWiRZej6TRhCceWSwWNC03DS
 V3lz4qj8iaWL4TXAqwUD3tPmGLTi0nhGDU520eH0hNrUjdeQhZ2N2lHYoiXmZ56YECpf
 yD1/ILKiUDRxqowY0PnXLJl3pX7YSUpMy4SsmPB4xGJ3Sq/Nqp9PlYdUdqs5tNXgV5wS
 2M3NpXJirJtqecYDAqFlRp8pby/WccVI+xYj5kYPfKRDOOrEndH2dlvWNInORTpYck76
 n+AJeTxSrzpkYMqhfR+E1mnhHLOwvc1JHDXydYRqQm1Bn6+Tw9ZLj1252KpMsNYIW6fK
 3YUg==
X-Gm-Message-State: AB4q+uEG8zk1/cRZGhyaEtHy9e0PBKTsCzhvbrMajHAfn18tOpj4/aND
 AZcn/+g0F9wbvVfWg0seBBjM8vNEP4biPxpErDpNe3aAKF2vdRd67vMX+WD/exoRrqIOp2I8K2c
 Lx2grxyvuilh+Vi+2tCWbOtyaNe7IQUklpG0ca+UmcYnhmPdYorW4tb6c2bI65jovgsoHdKrmxu
 uwCrQ=
X-Gm-Gg: AZFdTZfnYxFIvzYuqA849snHQbM+JH2ChHCgHjRUvPnvHkj8MsAwIjYxVRwtaAtKsi8
 y4AQ9d8Oew8EGK4cVs37YXGNmNmflyETBllrE6b+VozWaFljDu9smJ28nNBxHkZRLs+gq3YvFZp
 7oMQi4oWTxWa1UXkPgdiSUG/mZgMNNT513H/X1DGBRfHni2K6CiQy6uh4F940ffl+DjvjIcrEpx
 hz/LhX0qEIfAfZV+KXH71928qksJ8EJh/h+MESZyHYSvpXRO/3cePhItR3p9ONnMIhFFDs4ryw6
 UBnuSKIftexwO4cmrkPXq3yFtj8GDi2xiziwpaS9brrnPv6LK9exLMudQr0BuqPUEV6N3V7gYA2
 SM0xidym9eBt2+px2gL599C+zkFs/XG3cZhT5CmniLtwe4RsECO6wDjzveelFuUi0L2BvLSEih5
 QyyHeBbRgFiQAZpdkF7l71r/k6k/TN3pswXkV3wKuT9cWbsgiz/Oat373ba7giV0tuAegRolo=
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id
 98e67ed59e1d1-3b957dcfd7cmr2334783a91.14.1797463152993; 
 Wed, 16 Dec 2026 15:19:12 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id
 98e67ed59e1d1-3b957dcfd7cmr2334759a91.14.1797463152441; 
 Wed, 16 Dec 2026 15:19:12 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9457f8b5esm4152353a91.0.2026.12.16.15.19.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:19:11 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Jiwoo Kim <arpe1618@gmail.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 2/7] dma-buf/sync-file: Allow split
 allocation/initialization
Date: Wed, 16 Dec 2026 15:18:47 -0800
Message-ID: <20261216231856.42175-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: zkQ1sWBHOgolVi7o9dV0eJJMD-u_leBu
X-Proofpoint-GUID: zkQ1sWBHOgolVi7o9dV0eJJMD-u_leBu
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b231c72 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=GxDa2rdL_yf8__fSuBgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8j70aWtrS/5H
 Wddd8sBUgqEzmQyIHeiH8tOCziCENK3uvA+OcwUySaUXassFyeKrTn4RiUu56AjPs9ZGhlCU/H3
 mPdFhOrwVG27EBt/UqzgBxbiRzdN2ks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3pRVdyHo7DiE
 jUQzW0+6ul0V5vK3imQwjL4DQwcRIdApKXCqywVvdpeOWksMvU7/2Xw0JCayAXtyliBSZbbq2hr
 xJmb0+v9hN11DsvugxTNCuoAGTqtc2Fvoqpk8/HdrMpziRJxf5DJrHPtjTh6Oxbwdz7Cg0dmNhn
 r9yau02aEOnfvlpsgVF9YxgJ3pzAKPGWMe34Kt7xki6ZAznJuAEO+3EuKyC2Sxas1Fb/WHK1OGl
 f1/XJU7no7O6ZBlvWXyOWivmt93Uvs5HRHywOKikQVwHYS6Ux2uBGZeiMVN/OlkqPqNiR1bO1/1
 4A0d+qkSjxF+Zhr4MiN+wO85AYMchFBT4jgdpvaBLRIs1j6EB5meLp4mgkljk35tlZSWlk4uJrT
 PlkrIP6oEMZl9V+epxLqKp13VIhmnwsGR7Noc8LNZciFQMNnNWpAWZE621vgFd3mlMdbOPFdfWc
 zN9nTwvKZ1T+tK5ewIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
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

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
 include/linux/sync_file.h   |  2 ++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e4a..18244bb68914 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -20,7 +20,17 @@
 
 static const struct file_operations sync_file_fops;
 
-static struct sync_file *sync_file_alloc(void)
+/**
+ * sync_file_alloc() - create an uninitialized sync_file
+ *
+ * Creates an uninitialized sync_file.  The sync_file must be initialized
+ * with sync_file_init() before it is exposed to userspace.
+ *
+ * This is useful for drivers that need to move potential failure points
+ * to prior to arming a fence, as the allocation step can fail, but
+ * sync_file_init() will not.
+ */
+struct sync_file *sync_file_alloc(void)
 {
 	struct sync_file *sync_file;
 
@@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
 	kfree(sync_file);
 	return NULL;
 }
+EXPORT_SYMBOL(sync_file_alloc);
+
+/**
+ * sync_file_init() - initialize a previous allocated sync_file
+ * @sync_file:	previously allocated, but unintialized sync_file
+ * @fence:	fence to add to the sync_fence
+ *
+ * An unitialized sync_file created with sync_file_alloc() must be initialized
+ * with sync_file_init().
+ */
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence)
+{
+	WARN_ON(sync_file->fence);
+	sync_file->fence = dma_fence_get(fence);
+}
+EXPORT_SYMBOL(sync_file_init);
 
 static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_cb *cb)
 {
@@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *fence)
 	if (!sync_file)
 		return NULL;
 
-	sync_file->fence = dma_fence_get(fence);
+	sync_file_init(sync_file, fence);
 
 	return sync_file;
 }
diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
index 790ca021203a..da0ab3dc1d1b 100644
--- a/include/linux/sync_file.h
+++ b/include/linux/sync_file.h
@@ -55,6 +55,8 @@ struct sync_file {
 
 #define POLL_ENABLED 0
 
+struct sync_file *sync_file_alloc(void);
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence);
 struct sync_file *sync_file_create(struct dma_fence *fence);
 struct dma_fence *sync_file_get_fence(int fd);
 char *sync_file_get_name(struct sync_file *sync_file, char *buf, int len);
-- 
2.56.1

