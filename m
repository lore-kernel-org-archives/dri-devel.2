Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E864606A684
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7R3xrOP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFqaKt/a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9190D11237E;
	Tue, 15 Dec 2026 22:38:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AA941122E8
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:56 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGPlM3683768
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=IUj68WNmdog
 FtzlWBeta5fBIQPaSo5VloDejUSy1qsE=; b=m7R3xrOPyTHD1F0sp3qj4KxDTQ2
 04XbWasJA7QMCj43s+XOPxRPXf4QcAkIx0id7GmMUWIMjO3rjIQOGBWpnhRzIwa3
 W4JaUATPwwU+5KnPGdn2Y5DBInZLJ5y2KRNjlVnKh64iRZSFqq08vCf+Q0e87JNF
 5cpr7hmSXgPLy5f6tYLa4jCSkBD2HJDt16SvnZQVgx1h5dExT6oQQL/XX1f6Z8s+
 6AJYeC4SmCeopAoVKyesb+VNo/qF+Iz3fQjxpYW76stHAe8JHMwys1tuRwy7TSuS
 C0iyjIF6n29n6XZ3GR+Q8z6hw7GCe1UAz416F6hM+zXq9FhRk6Yg4XPNKBQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58kw5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e798e36558so938472b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374275; x=1797979075;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
 b=jFqaKt/auXoxZ4mYcYbb7hBz0zADnoLtiHDBeb686+pmFBNCgCXjqX3GsPWJa25D9/
 I/fyqWtt3XxLZHJtNXNmtI/wyWNY4xaFLQtS1iXv+fjjnk4nGJpW8Z1Vyw+CJP8/2GNS
 9DBuGi766Bi4ZC4Jzg2/OH+Kp+5pzj+dTMJJSbfIoS/l5pRvsIOywPEN5L6WZ/Ei/PVh
 M0XejyRIBL1y7HYEK50ZgrFaa0jWAe+423Bp3PZ0kPYXBOi9ozSDUtWsMZDZzayFgpWa
 9xVloqKZrgU5Co3gI1uL1MzVqGU5XSuHWE7xUvVBTsQFmjqMg2TgPEeDM9oMim3B5lbN
 dYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374275; x=1797979075;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
 b=Pxh9kvIekwVGvh3FrweDAYwfg2rRCTn9yT2MPwbt0EGeww7bLPyaG4bMZta0C4cQoT
 wtowaPdE8R0pL/+hdvUxEODUuEokJh4Y/bDVgnvhHyyF8fnesIVutgONYIjaFTce5+az
 SEyiAZTvjjzkY7RTzIq5iyLflVhWw1QqwwEd6PEoo263m9ZmqltfoBcbOQThJimRa+Bc
 upaN7bjVLMVui9A/W87nnQfc+E3sXmsRfhz95FNUo7S4CROK6jt0LYmYqVtY1hR99oa4
 aMScgAkHxvA1B2PM18P3vSPYmL9VgIWcVZ4IZsYX+f2hDqwuZ7WOVP3/nBVFL4ci+XEl
 k7IA==
X-Gm-Message-State: AB4q+uHdol/TTvFAHU7qXXw5ruI2Nz/c9jCxvG7lZXRj4/R0d3R72KbN
 j+q0TovFswr7YwjDWS3PR0Caej1OmV6E1JtCnW8Cga1VToOmzGCCt5vT891yrvTtr4P7E0dQiKp
 SH9U67589V2D3vRnqO4QU1iUlVreBt0HnSbSxpkqwv9Yp+w4IFWj4u1zJf2ERK/6wXNkn3qPwlT
 Q93qY=
X-Gm-Gg: AZFdTZeyMIK8rn1GzYhO7wxgRbi6yZScZZyRwDWzgPyu0WXVeX4bmeJdPv5N981bvPa
 Q/FAHcaOUtr264XBQexDybHRixhPO9Ksl9TgwBRov/VbH8U/oNTveqBHKif8E/bS7AD+A/YuOb0
 u1Hd8RbBb95EA4ZmqHlI7v8W05Z8N+K3IO8dvRzgraqzQFId/uWEmHtuIZ2Rd7V0U/Sa9tzXmOn
 kaLBSYKzDHuh2danUeIAPT7jxDAIQweUS9ortcTeNdftNiUvjS3/v050odWOzIysNN+zot/rGb9
 42COoFcT8gCvaG71F24CtOJ2rCFBluTcahBy/eZ5mYxIk3croDk7NrTKQT2rHjZvD4ck5NBLBXG
 L3rV1uTKFopXnY6Rk5Fk0VhkGThkaFzJA5482W22dMUbJUcdBMN8wTX5+/1E5lV/Hl5AwJvGPmB
 js7ggrleW0xncfWkkHUQsUDf/m7iNiEsMxq3kTud2r/pzfO/3KSM+Ho1odIBNa
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id
 d2e1a72fcca58-8f0a287d765mr134448b3a.30.1797374274688; 
 Tue, 15 Dec 2026 14:37:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id
 d2e1a72fcca58-8f0a287d765mr134443b3a.30.1797374274199; 
 Tue, 15 Dec 2026 14:37:54 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef8885f3cfsm3065291b3a.32.2026.12.15.14.37.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:37:53 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 2/7] dma-buf/sync-file: Allow split allocation/initialization
Date: Tue, 15 Dec 2026 14:37:33 -0800
Message-ID: <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX/q41PpLdp1YA
 GSpLpBF2lSN9SJ3E5Os5hN6Hrvn+1ngVUuilluDLl38K5Z/KIWKJUP7lDRAS11xC20i1a3bUnft
 wp0J62mWFIV4EraIpVvD4tlnwjchCsI=
X-Proofpoint-GUID: STdy6uAKl5hAcE4k6AdfcGHQ-YWTX1kz
X-Proofpoint-ORIG-GUID: STdy6uAKl5hAcE4k6AdfcGHQ-YWTX1kz
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21c143 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=GxDa2rdL_yf8__fSuBgA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXzQ6/9WsvkoZW
 DtdSfshEdHTvzIiIPCHWPShbAKZ4pUvWcPsNP0OerlOrgJ5N0auFsz428dMzEGCKr5QqdMGWGVG
 rH1KUDUu2i3SbU8aczYNOnfMzesnFyY6W2c6I3cG/t3pdMONmk9fSf4muVIZ2C+g/fCOxYjbtbR
 d9GgvyYcHkdH1juouy/Iufg8q6fRy3Sz7Ghnq+OFYLUlLqn0NOv9d5gWS9CKv9McLBN1tRwzsMj
 9NTjpNWhNGOaW/35PRxHeG79WKVKgPX53PKjwnU3EfoGVOKrMgND2aJ4bHXscGiYqIwyZtdO01f
 GRuitQbVH2Xg3iKSqyiNF0csi+2NSDqTINfER1Tw6yivBoZc0YmKW3KSRIj3D3cyOGCcG4wlXMg
 oL8CrGW8MlUl+CMVmRlEQ3DZgVvECn7eB777dtePZ//s5yGrJbDU4xhVaO7VfTjBK8d27af38ct
 Be+8CdGGOMlewDx73Kg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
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

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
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

