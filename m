Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84792606A33C
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSL2jJXy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJ9coOn4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8C2B10E0BF;
	Thu, 10 Dec 2026 12:58:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A5CD10E0BF
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 12:57:55 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA7JBkR3178555
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 12:57:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=VgTk1LPhgj37TFR7uTX6hr
 WD2ZPrtoUTZ7kNgerM5c0=; b=pSL2jJXyL3nuCHjmW7bEXbUaNUh9GDN5pW+0J+
 IWq/sU0i/Atau6HjThxTtInn4PPqZPmnJanRFHriQbH/gMD4ptUZHdn42RU22AJf
 mUPpkiNzC2mYyL38t2L1vv8qpbucCxljUPbTuyQmGGsrDSdROsPx/73YfIT3a5sq
 iPfW9qr38gdragWSv4To8YoVRyAC9G59xfF6MidlbxTfIMqRhmvCxoB5S336Dnt+
 F+prx9ffyDGhbBQhB8mly1ImLhaEmGGbi08aIG5doHMC5wrKYjU1rLEqjvcpZRQu
 uWukSeV36VVWLuy99aelNgyjxJke3jUsgbsZs2em8HvsRowQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8h6tc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 12:57:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d3e7ba879so43764851cf.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 04:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796907474; x=1797512274;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VgTk1LPhgj37TFR7uTX6hrWD2ZPrtoUTZ7kNgerM5c0=;
 b=RJ9coOn4ukw7oMKv9BlTC1lVhwyHDuN6TbuMe5lH+BbX+V885You8D7JLx2zU55u1F
 LpHTM50USeAqkmlBoXeWxH2LkgrXFHsu+WDnUVGAagebbniFxoVP3sqIFohng7lnq9eZ
 WDHLI/skxx1vKrZUtF6HLxMeuDelkXEr5im2HL+Hi3IWKPQS8LnR2SQEIKE2p7w6uCCd
 Qk0cbd+9YvsisrfpZqpZLGgJXPGI5NNB0xKGZVc/KCyTCVboZxXeWvcLPqnzxgzvqCJL
 HVttVxboWK3xQSBSZpiGboLLeJEChonP09W+wocDr+ui1ERkP9ZmS0zFXsFvCCnP27a+
 8/Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907474; x=1797512274;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VgTk1LPhgj37TFR7uTX6hrWD2ZPrtoUTZ7kNgerM5c0=;
 b=yXnY121dZdTgpykneN+3bVEB39ujRqNeVOrOTnP1gPHCKYqDwWSRyGMWqEmigOA5oe
 qM+63Aj0qWTcgXELo8mi1t5Z0KyMs5qMqt1CWXBfg5mf/LOlqCrQDwbt0wZjqkyzDwY+
 QkkbJYPByla5cpa1QNjx+ybt1Wy2E2FiWavoLBhD3ZsbSP8fyez+Bm36vGEkHx6KmNzN
 raQLNNdshTpbPPvvcSNRMDCBDoaScuKH6cQmO2/HW5kr3EyF4jwjfVS8hwh22vzK421e
 gTfOso0GRBEIS1NKCujSkLv4NdhBzNPMWsJn9PFIHncaA2Z0+tgNo1THFUiGH8JmgHic
 8RCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTOYochwsQwgB1/+zzhVfVHTXNaFtKGj0X+7mc+fbFfHhQ9kh8GTsOsmptIMjWL9BsqLBxrtsg5N0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9QM1ZiaAb+hnAuqCQb+ZHYw/zfxRNveKBsxYxKDUgsExuq63sC
 hmRLYML8RXik9tmFYWvuXZZHkRfvkI+wUORkC0DLWMbcovuzYsqMkO52L6HxoBa+PG9k+SPfrpB
 moJjlSD9D1F4Zt+lV9KemGX2QtG9GporbHadqpdBur1UXsJ1oxK0DEOkhZ2iNArAtVkdBIDQRfj
 8YzI0=
X-Gm-Gg: AZFdTZevm4k88eNbYD2Nzr4m37R9R9nIoFq5P2PxbyXS3FnqWJhoF8XBLr4pKwv1qSq
 3+uwqCdZwBCTFaO0ZtM5Z25j2n4Q2eQjF5oQzXShJ7E43rCcvqi/YlXOsy9GjRH0/nu4o6Urr/L
 98L0f/hEcHlkGyGBlPI01ImLoP5auPAh/lqB5jh+N+O2gUWleWwRVTkL/FHDvyrt6pSbug3u9TT
 pvKN0ZV/HyI4srT+1bjCKUWd2q8BxVUozabVVfGRL19EwAaQO1Mcza6fsP90gebuz59V0twTG8D
 vKFYR3VivUErJXaj3jHg6FwPclFZJpCmSE7ak7V4UGyFy0ULRQRQheb3UNoI/SOhgQ8kDOphRD+
 1KYwGUc+C2RjvspAtbkIMxvvkn55EO/YrZxNaDoEQxxSytzbn64TvxDi0Z+KpP/+uX/xTCCeoqo
 bSC6GEkMEB+viHOVDCpJF819bPY/CG99Ei7IZ4qJlKt44Z42Z8fcoCF50kG8yBaw==
X-Received: by 2002:a05:622a:651:b0:533:8b99:fcd2 with SMTP id
 d75a77b69052e-55e7da5f531mr85531811cf.40.1796907473640; 
 Thu, 10 Dec 2026 04:57:53 -0800 (PST)
X-Received: by 2002:a05:622a:651:b0:533:8b99:fcd2 with SMTP id
 d75a77b69052e-55e7da5f531mr85530941cf.40.1796907473129; 
 Thu, 10 Dec 2026 04:57:53 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b045851822sm10305111fa.19.2026.12.10.04.57.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 04:57:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:57:40 +0200
Subject: [PATCH] misc: fastrpc: Sync mapped buffers around invocations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-fix-fastrpc-v1-1-66a78df488c9@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMOhGmsC/yXMQQqAIBCF4avErBNUqLCrRAvTsaZFhVMRSHfPa
 vnxeH8CxkjI0BYJIp7EtC4ZqizATXYZUZDPBi11rbSSItAlguU9bk6YYCz6phqwkpAfW8Q8f7W
 u/83HMKPb3wTc9wP7C4l7bwAAAA==
X-Change-ID: 20261210-fix-fastrpc-9f9aed75be50
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4533;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DU8fVVYMK0yPjq7ZfzuWTFkRfG/DQtK+RcClFdGF5nE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqHKVzuqI9M0wnQyhzRmBSFfziTqgN48dwQu3
 r7NNi37cPKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqhygAKCRCLPIo+Aiko
 1Z3gCACSqiftekIl63jCuivmGnqfqfB2ewcpSHXuocJAymAeBTig4QncHARrfbaKJPPrc40GoFV
 K0CmV+qERDA3tesyHJpz5+KfQbYP/TR7+0jmTKe1oXg057fPwwSUwTC7zKo7xsoiJD19D4VqZEw
 Qy6yhnoDoyNEYAmyjQO/+5R2lueO4/30nAasLxlpDADhZzo2bUyJ+3ug+p7ugWyix3icd15SxvI
 a9b4sNUCzUYjtDRsgSJtUj6nplhyR7zdf7tE7ksEEZWrdKGzPdE3Im3TabIx1zjNCcF2ijlyluA
 MlcIw02FvyQ1U4ziqNzMnoGMdu6UAGT2eZ8A5kLZs+AgG7cY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1aa1d2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=lV_6Prw79fQ_zrikOJYA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: nWsvqeopGt0HLdp1b5OZOxEKHMEltRZg
X-Proofpoint-ORIG-GUID: nWsvqeopGt0HLdp1b5OZOxEKHMEltRZg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfXxYg5aTczRpb6
 ZDT85rHBNvZX5NN/a6L3q6uGBm+51wDEJIF9NzjDkXDkgW4azr6qNtiMeRgeY2V0L5DqwX79MUh
 Yp/sKuMyn8IfrhLkp748PVyIUFh950sYX3V8jBiiRbbSLG+stGMCT0Obb6Gt2o5/SLgh6EoYXng
 Iz6I22+Utk6uak9bQK60ONGi23RZAsbpVU3W6ilRSJvWwNkU7vWkmSWKIODGBpbfrm+xwiMqCs0
 wLkkIxrDN+es9th0kOQOeidmoYNibVrlbcE0ykyJVhqtcfWfgxDUvglAIQaBCsrtmMybhUGw3VT
 85HuxazgKU8Cc4UMWS7KvUYn+WReNtofvAIetjAIp1emv1zPUpuyJA8NUrLSY72jkjo+Yva93WE
 Ysgcvugm+DZt2YVnXLbLh+2S/S/t+cinP2p3Aw2ms7MjccEdof5pfBW6u3v6SltrmRUWSwIH+7/
 4Rur5OVH50RBD9P88+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX7E1uqC5hY/y5
 zsYdrmAye29RgqWB3DIJlAxvuMGAZu5n13u0vG7af4whZU2F2c9lw2vDu1Fag6Vu4pDC+KN8nox
 +OI11W6Y4YD+jOfGma0zCL9Xzf5FHXk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100051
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

Buffers passed to the DSP as dma-buf fds are mapped once and the mapping
is cached in fl->maps for later invocations, but nothing ever performs
cache maintenance on them again. On SoCs where the context banks are not
cache-coherent (e.g. QRB4210) the DSP reads stale memory for input
buffers and the CPU reads stale cache lines for output buffers. With
cached system heap buffers this corrupts the reverse-RPC traffic of the
default listener: requests arrive with garbage lengths and file
descriptors, and the sensors PD fails to load its configuration.

Marking the context banks dma-coherent is not an option there, as the
DSP does not snoop CPU caches: with it set the ADSP stops answering
process attach requests.

Clean the range covered by each mapped argument before sending the
invocation and invalidate the output ranges once the DSP has replied.
Secure mappings are owned by the DSP and are left alone. On coherent
devices the syncs are no-ops.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 74 ++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 65 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..b97d09259b5c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1157,6 +1157,56 @@ static struct fastrpc_phy_page *fastrpc_phy_page_start(struct fastrpc_invoke_buf
 	return (struct fastrpc_phy_page *)(&buf[len]);
 }
 
+static u64 fastrpc_map_offset(u64 ptr)
+{
+	struct vm_area_struct *vma;
+	u64 off = 0;
+
+	mmap_read_lock(current->mm);
+	vma = vma_lookup(current->mm, ptr);
+	if (vma)
+		off = (ptr & PAGE_MASK) - vma->vm_start;
+	mmap_read_unlock(current->mm);
+
+	return off;
+}
+
+static void fastrpc_map_sync(struct fastrpc_map *map, u64 start, u64 len,
+			     enum dma_data_direction dir, bool for_device)
+{
+	struct device *dev = map->attach->dev;
+	struct scatterlist *sg;
+	u64 end, pos = 0;
+	unsigned int i;
+
+	if (map->attr & FASTRPC_ATTR_SECUREMAP)
+		return;
+
+	if (start >= map->size)
+		return;
+	end = min(start + len, map->size);
+
+	for_each_sgtable_dma_sg(map->table, sg, i) {
+		u64 seg_start = pos, seg_end = pos + sg_dma_len(sg);
+		u64 a, b;
+
+		pos = seg_end;
+		if (seg_end <= start)
+			continue;
+		if (seg_start >= end)
+			break;
+
+		a = max(seg_start, start);
+		b = min(seg_end, end);
+		if (for_device)
+			dma_sync_single_range_for_device(dev, sg_dma_address(sg),
+							 a - seg_start, b - a, dir);
+		else
+			dma_sync_single_range_for_cpu(dev, sg_dma_address(sg),
+						      a - seg_start, b - a, dir);
+	}
+}
+
 static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 {
 	struct device *dev = ctx->fl->sctx->dev;
@@ -1213,17 +1263,15 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 			continue;
 
 		if (ctx->maps[i]) {
-			struct vm_area_struct *vma = NULL;
+			u64 off = fastrpc_map_offset(ctx->args[i].ptr);
 
 			rpra[i].buf.pv = (u64) ctx->args[i].ptr;
-			pages[i].addr = ctx->maps[i]->dma_addr;
+			pages[i].addr = ctx->maps[i]->dma_addr + off;
 
-			mmap_read_lock(current->mm);
-			vma = vma_lookup(current->mm, ctx->args[i].ptr);
-			if (vma)
-				pages[i].addr += (ctx->args[i].ptr & PAGE_MASK) -
-						 vma->vm_start;
-			mmap_read_unlock(current->mm);
+			fastrpc_map_sync(ctx->maps[i],
+					 off + (ctx->args[i].ptr & ~PAGE_MASK), len,
+					 i < inbufs ? DMA_TO_DEVICE : DMA_FROM_DEVICE,
+					 true);
 
 			pg_start = (ctx->args[i].ptr & PAGE_MASK) >> PAGE_SHIFT;
 			pg_end = ((ctx->args[i].ptr + len - 1) & PAGE_MASK) >>
@@ -1313,7 +1361,15 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 	inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
 
 	for (i = inbufs; i < ctx->nbufs; ++i) {
-		if (!ctx->maps[i]) {
+		if (ctx->maps[i]) {
+			u64 ptr = ctx->args[i].ptr;
+
+			if (ctx->args[i].length)
+				fastrpc_map_sync(ctx->maps[i],
+						 fastrpc_map_offset(ptr) + (ptr & ~PAGE_MASK),
+						 ctx->args[i].length,
+						 DMA_FROM_DEVICE, false);
+		} else {
 			void *src = (void *)(uintptr_t)rpra[i].buf.pv;
 			void *dst = (void *)(uintptr_t)ctx->args[i].ptr;
 			u64 len = rpra[i].buf.len;

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-fix-fastrpc-9f9aed75be50

Best regards,
--  
With best wishes
Dmitry

