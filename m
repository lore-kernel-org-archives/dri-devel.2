Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C457606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj82qkB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5R3DXyM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6AF910E467;
	Sun, 13 Dec 2026 14:42:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42DD610E467
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:53 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaSiJ443584
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=QCyIsVRhDlC
 4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=; b=jj82qkB45Qd9FfHAXXeJOlqJ9JN
 pSGMdbKhWaAlgxd+lKXMUlMFLJa/YqVqNJzx0gT3SY2LKOpjnCkeA0z5vAcOS01P
 YTDakctIq1sq5lidLakQ2raiPgGdVllWKchN8S3p79+tAt/RDJ1F/tlhyhwMBr7j
 mZH/HcNzt82n1xJz7+TRS9aQds79Yc2ZF6kRlI22FWYZAmWNkVWCx29+Ndtmaipr
 0yC/7FpPJb1tnDTp6hLKFZ9+rStQOpC8WvKJ5CChbfkGSNzmnjVY1blPl0FHesE9
 Np/WcnVJmr/jsTw7snkWMJM0IvkHwk5GuPUP38Fw7oFvUDtm9XzhhS1xTew==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2uqq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a0f79047so3035448eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 06:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797172912; x=1797777712;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
 b=g5R3DXyMxdBkMg16lfoaDZlm9SQWcBzf5ILv4mnImonrkzA4aNynTi25ukZk2KTmQ4
 xpmV+NBvS4QTvs2bd2YWf6suTJk6hHnENbdJWM9Q028Slix9KnM5F+EiUbscvfM+YCE9
 ONNCNtsPFkO3RIQFtJpS2+tSS7ymKEiG3UsX4YgXbo2E/IsdAoqgYNjG0mCAm6OW5nxn
 s+1wXAwZk6WZrOob5yl65lodsuI4GeWxzsC+TYfVA4KmsDKX3BZIHy/xZGtf/jTmeglz
 q6agbb4gUodl4I2mWdd4rU+rMsK1Gr4IRdZ8HuKmCDUMSt2nRIEzMlU1iMM932mTK1vR
 X0Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797172912; x=1797777712;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
 b=Pg46Fr/nf8jbOij4njxuXPa0zY8tYAtDao7Y/wuAllPlYN8rZJ+YoQhURTg5NzEFW1
 iqswStV82Tdz1DE1OrzN/AZD/UXnSuqvYNRxajzFKCYPu2D5mFAtQNH944NzohcOuJ1J
 2orPM0ylFVflE7o+Ii2GQzZ3zwYiWHTJ4HRJ/ZhSGEuZLYSZ49VPUfO9SKi+9ttLp6R1
 2LNAJ1BkkjGx4RJ35PmA9w/WKNVfjaTvazM+Xp3FCV5zfsflCvX0x0Wwxb7utVPcwmdG
 cdvHQN/ZuC5MV1PVmJs9zjMBBYVv81DfEMX1BDG70AFOW3xqysMJrsE98ttdyyf11X5f
 bSUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEBQdS3wupYqnAE2dYxF9RX+WtATvFXUor3VN0TZp12E+WsR5yRduqk2k2kjolHulA4GLBoDYvgrAs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPnr0u+XnLV/BwadHDVuG+D8LdwcJbmQMICzWqgkI+F8Y70324
 6cPPBLUYz8bykNutqgDSpumU9yghwlKRtHJyHasxnl92NlKRqRMNrGWERLuUExysmmXviRDKbIm
 ZBYmSZ3r14edP4w72ZK/pbGvqt19hChc9EUKIXcXrqJXRYyS2td9oYu+TpkzFZZzv2SFvQ58=
X-Gm-Gg: AZFdTZfl0n7PdAgNN5byo258OTYsTTObl1dQ//GKdNfdx1X9ArImSRntrIk1d8Z5vsD
 vNx8wdFo7vLPWjcuRTiFKACnH8E8+JfGD1qYNjXxKlWWBEbq21sToDzmTlK7BOpOxWj5o7qLL5/
 Za+uhPSoDNuCTzEebcTI7Sgz8qbiTOokvpjA4a+kxbTFmm+GcRU7AD/HmpFGZPigtazP8vh1mg2
 TUb7h7NTVMS2vXGhu3fWXOWIEXsojclu02N9VoCuJhwnel5Z2Ry8c3k8wDm+pj1yLK+4MLvTYn+
 vWvaGfmU5jbPyi440U5TrUvWXmLF4T50lO+Wz714GrCOGQIJ1tShXdDIhDyvXBBXcvzKJo/zz1V
 QTq2n1vpnRlrjB5SXfoUdCZpELlTFBwuqiC2UQrE+lFpc6gADsEd+k0UzqeprNjllTAb5roQ2Mf
 oCElWOhWdDfE1MmbjYt9pVKJ1n0f8YlKJUfdPE/GcoV90=
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id
 5a478bee46e88-389f63fdf08mr5949069eec.27.1797172911988; 
 Sun, 13 Dec 2026 06:41:51 -0800 (PST)
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id
 5a478bee46e88-389f63fdf08mr5949026eec.27.1797172911401; 
 Sun, 13 Dec 2026 06:41:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 06:41:51 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
 Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma-buf ops
Date: Sun, 13 Dec 2026 22:41:37 +0800
Message-ID: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1eaeb0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=dZbOZ2KzAAAA:8 a=18y8kf0zGk2ujNoxRt4A:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfXzz9dFQbPJ+AC
 dIwcCF0wyhnFckvQjcvP9zngktVLFx5LKbglpp9ISHVCdaeRApCVmt0Qy9/L0Fe8RFB1PotSDSW
 3uDVQCdXGf8kEKf9zfgSlFHEjmIjwfNzC0uZjthk6rlI7JRDkZmmtW0x6MkPR9IfN74jVfTJgRx
 NGseb1ZKCHmk7u0NJP+sMZqroKYgRq2Up/YxTOgWQKeUzBpeCEO4WmIrNLb0hWVB7sEY7+HzKL4
 fG5RB+I/0vGzbsCd1dBDebCjVDupLpsEy93PdW6E0pGKXzl8mSt0s9mqiJu3qjO7shw9GZCXyps
 rqKpflmiUsxAF1ZgWTl7Ws05/sFqOFsvI5Lj4t5pNQdP+HJtKiiaeisxkOlzfEYEap/b9VvmZu3
 yS7uQn39iQM0GrRDaUPG1RgenwvGbYrr18m59F9KXi/s/h3JBQ3Icwuq7BqXp19S7MVUoKxrcB4
 YBMz1SvLBF9YfZp3MQA==
X-Proofpoint-GUID: z4iXqBVlNwkZai76ZjTb-XcsacBeex5k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX9F+MrBkuTDyS
 iZQzQtHL8/TsJ2mgCC2mEHAHkkHQv3TegKfUEWSa/7Y1Bf4JfVBtdxTaMPyOiw4qv5y+g4VkM5R
 JQIF9yVPTg1qVOZ0JCxsKnaO3dclGrc=
X-Proofpoint-ORIG-GUID: z4iXqBVlNwkZai76ZjTb-XcsacBeex5k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130057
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
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
Tested-by: Gray David <3059305632@qq.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..0833dec76799 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -231,7 +231,10 @@ struct fastrpc_buf {
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* DSP-visible IOVA, may include SID bits */
 	dma_addr_t dma_addr;
+	/* Handle from dma_alloc_coherent(), without the SID bits */
+	dma_addr_t dma_handle;
 	u64 size;
 	/* Lock for dma buf attachments */
 	struct mutex lock;
@@ -372,14 +375,6 @@ struct fastrpc_user {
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
@@ -483,8 +478,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -516,6 +510,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_handle = buf->dma_addr;
 	*obuf = buf;
 
 	return 0;
@@ -887,8 +882,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -936,8 +930,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
+				 size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
-- 
2.43.0

