Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629C4606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGp5jaoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XeW2rXUx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4BF9112AC0;
	Thu, 10 Dec 2026 13:22:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90635112AA9
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:06 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAC0NfK4013303
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=; b=VGp5jaoMI3k0otXz
 z/+RzA3vMnKMzztFhmlaO22lc2TTIwSOTXCmV5mML/dAeDQ6CZE2775dzXuTSOlq
 cfwHk8WUSV4eFcvOv58wD+L5MwLABleJ6N4TXTf2e1WEWadLosfBuSBgqGtRVly2
 d1PKDA5bGJtDLNRHDUUEr8iKFw0BdAmJQNTAz0mvpvqsNdXcEqykTkLJgelxj9fe
 NyM4khtdOmseAp9VbfLSM6ey28lVobCvtr9csxAt19ATvyH+W2AcaTslwZV4pvWV
 vzOWLiVSXE+OWkWJvOX5SO3mIP03yuovZKgS5xtRbtDRyte9zgMIoewCw8jr8/I9
 Y9+qxg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9jka-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:06 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55b9c13273dso38849271cf.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796908925; x=1797513725;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
 b=XeW2rXUxYqI5kss8gzA+A1sUeofQgOYp6Kug4TswuEFENd56osF6sqn3BP+1QEg9iV
 qaXpvtWG8bLTuUMmbirxvIg0DbDKrv0snhlSJdKT3GeJb+rUk6VQXO82JCp97l/tKjhb
 ua+5IQs25PuQtOhbGC1O468eK8P5F/KsRpigntVoSH8OjlfoVCyj4D68Ny2+/HHrU/Na
 XWxJFyHMurS7MMqHwN62nIrUY3RmfsOAgzEKif+bGB17OAXQjv72Hx2IwWWsPhm91hP6
 j2Z+3hKdk7iAe7/U0LOTwthMByNgRK/VONxl/yrXmRTb5JOM6XxF+NB2h2+ZGqFWF9ab
 qw5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908925; x=1797513725;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
 b=wegaq5648QJ6zs7tSb/FS50KURO1lQlg13EvAJbTD+r43CFxL0BRSyqWTNMdHvQ3fu
 9GCAxKTBZTpeOzLGhsOFNl7mT6JREkt2dulADmQN6ttgO6kYXffkffLGr+ADrpOQ+Ul1
 MPKybIjOO2zV9SPiui6k265R0yXeLvCXYj0XnJD2XeeyWDlOC3xL0kmixTD94+lx/mb4
 85KmMYPr/X7czSxe86VwF21A0XRpwQQ7T9Vna5rPqSJ8f0G9Gj3xySgS+h0/gU75zk7n
 saV6Jcr1eyZMK75VkH8IqJOwVVWMnbvn0jtmtVL7FcWTwyJ7Qn7RshqaP5kdogC3jXad
 2qAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHNIbI2wHetjHNbxHLd/enVgbI/AVy5BYRPo8WPiQVA9TjTNAxt9g2KCvuNRr21AEPv23LFrYvLSFI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/t/N6bsYyIGCqxL7IuEmFGzPo+9pOMywESgVKampHE6Rvm0cFK
 c8Mh4lBrb3j/sWV4swL/eFY8FJyRlJsuaqz92GFTHIKfoiEREI5kA8ZRnSnFluBVDMSu0pdU34h
 FbZcsqudV/Viq7rNO7p/45OC1unDis2l+KwnlaLuGJFIC59sTp/bhc2KI8QCO0YrYltExmz0=
X-Gm-Gg: AZFdTZc/gO0G051Wc0La3Ku2MT9osKhSTsv0Ix8uI3fS68P3psiho/qdb0YkfvbyLdi
 OnbkVYTEWfilciVzlGC1pjYW+ZkA0cjNvbPdhQ6m4VgL9uhtKrsCHb3nT+jXewINyQO9CA5JNYu
 GZQxHy7IOwpV3fKpUF7NuLR2zwqo4vRNBwIXYVoACapAZChJaO+tt2jBpGw7KWFqs+N10B2g/yO
 ooOQGRiAPwtFOVN34IBjZ+NEsOXXqgLj8TCaX94LUFN+fHJksLiC9d5PmW+MJWXNbadv/Pd8BbU
 4nTtnRqgUI72P8oi0w2WuXJPxS0vbXGTwcOJb1MoK1zqfdXv7tciwTgl21GGE78FAFah2dLUr3e
 Z30UT5u8xCLg0/pv1yvXTQcKZHz06mTe3kLsrjqKQZpjOnxpXo94ju8UMxKyY4AHt3WHw01b/3W
 uR42Vbac49sV9EytH2huLUlQGvhbbgezvQnDJffv/oXEasFPeiwJTCKz27okLz3g==
X-Received: by 2002:a05:622a:4d8c:b0:530:fd73:6c22 with SMTP id
 d75a77b69052e-55e7d6f2216mr84634811cf.0.1796908924901; 
 Thu, 10 Dec 2026 05:22:04 -0800 (PST)
X-Received: by 2002:a05:622a:4d8c:b0:530:fd73:6c22 with SMTP id
 d75a77b69052e-55e7d6f2216mr84634131cf.0.1796908924157; 
 Thu, 10 Dec 2026 05:22:04 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:22:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:21:56 +0200
Subject: [PATCH 1/2] misc: fastrpc: Place SDM845 SLPI session buffers in
 their SID window
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-sdm845-slpi-v1-1-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4910;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JlZGPGAIJg1E412Sl+Ps72WPxpq5cPjdpqSrGgbmFM4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd32jYOsTIijHkr7YzeEA0yssiNC8GbUEqws
 nGvw0ss3XWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqndwAKCRCLPIo+Aiko
 1QFjB/4xr9fMxeWtKK5edX2RNfrJy6GKgWZMWqu9+CNPn9zgje8UMb+Qv+vcYZ1hQD9xZ5EuU9o
 TPZGBpZR7Zlw7mJ+pCYA4NYowiNnnmxsMn99UwnZD4V3elD7z7zJXXHLNM2etmilLi2XhF8HJg5
 Pjw0vo3QvdGf1gXnNdmxu63HbAfqBvGil2fJdpdF2xpAKzjeoLSD+RcEK3f98xDNfXR5C02eY+1
 gt7xYJCpC1wbMB4PNrud7YEes2tBzXyIhhOvmg0x2dHpx0NkdUa8JfqatUltT46MHgV5Kps5gI+
 RPLgx0G50GnhVzaUoXoEFdCLwAJWsHEEfdE80YvJJ85QlRHM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aa77e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=nGn8wzwZRQoCXGdgne0A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: WLDGnGF3i8VKeNbqR1_LktCfohKlwBdK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX3Dko4yzgW6RE
 JNhJenEFASnJCvm2oxW0utCtEn/bjpk484u4ouQRBsdXJi5crp8hzCyMFO0hPFfvaZcREcRH4wg
 F+LaWu1J1xni+GCBqEhfEJrLAEjNrELlaPVMhVOFuTq4lzQAU3Z7fmgY2ezn60RZ4uq34m5tBfZ
 jvXvBQUz7aHO9KxSmcoLeZHFW87Dxw2pX7+1vSBEoBvbGoORir1MsUnL0uk49dX41bkVmTpNHG3
 6i39P6DbaYKB0cIMcZddK4AmRcZ/RQoKAwEcSQskuTPQBsoJXUQ3JZ4+grjwT0ZIJlLs1HDDQK5
 Tm2+HytEruNkHj2nBbr0zxHr2wWi8BBMtbOiVXql6U9/Ud5avnzNhGhrgnwivUA+LkKPzO1MFPy
 FCtDWn+dpk8dgGFhITR9+KH8x8Vu+Cr+69O+Za9Cxtg4wrh6DJud71w43r8h2WTGV2BHbIJfN1U
 z3fX6kFJvHsdno9xbBg==
X-Proofpoint-GUID: WLDGnGF3i8VKeNbqR1_LktCfohKlwBdK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX7QplbF9ut+dM
 EaLiLW3ztAEkuuNJGIEe75O/ZwKqetYtvY5EdDXLALAQV1/TL8t8PZZGT6DU6tPP3y4vrmjKS1k
 OIPM99MG1mcZY9Z6fd2xO1GretZEgro=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053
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

The SDM845 SLPI selects the SMMU stream for a fastrpc session from the
session ID in address bits 32 and up (SID 0x7a0 + session), but unlike
the other DSPs it does not strip those bits before the transaction
reaches the SMMU. The driver maps buffers below 4G and adds the session
ID on top, so every access faults in a translated session. Without the
bits set the SLPI uses its default stream 0x7a0, which belongs to the
hypervisor and only reaches memory assigned to SSC_Q6; anything else
there is a fatal fault that resets the SoC.

For the SDSP on SDM845 set each session's DMA mask to the top of its
window, (sid << 32) | 0xffffffff, so the IOVAs already carry the
session ID, and stop adding it on top. Each compute bank has its own
stream and domain, so the session keeps a full 4G of IOVA space.

This relies on the IOMMU DMA allocator handing out addresses top-down
from the mask; the DMA API has no lower bound. A reserved-memory
iommu-addresses region can't express it either, since the compute
banks' parent has #size-cells = <0>. Check every buffer and mapping
against the window and fail it instead, so an address outside the
window can never reach the SLPI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 49 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..ba56b7d507da 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -340,6 +340,8 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	/* The DSP emits the session ID bits as part of the address */
+	bool sid_in_iova;
 };
 
 struct fastrpc_device {
@@ -377,6 +379,8 @@ static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cct
 {
 	if (!cctx->soc_data->sid_pos)
 		return 0;
+	if (cctx->sid_in_iova)
+		return iova;
 	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
 }
 
@@ -387,9 +391,23 @@ static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cct
 static inline u64 fastrpc_sid_offset(struct fastrpc_channel_ctx *cctx,
 				     struct fastrpc_session_ctx *sctx)
 {
+	if (cctx->sid_in_iova)
+		return 0;
 	return (u64)sctx->sid << cctx->soc_data->sid_pos;
 }
 
+static bool fastrpc_in_sid_window(struct fastrpc_channel_ctx *cctx,
+				  struct fastrpc_session_ctx *sctx,
+				  dma_addr_t addr, u64 size)
+{
+	u32 pos = cctx->soc_data->sid_pos;
+
+	if (!cctx->sid_in_iova)
+		return true;
+
+	return addr >> pos == sctx->sid && (addr + size - 1) >> pos == sctx->sid;
+}
+
 static void fastrpc_free_map(struct kref *ref)
 {
 	struct fastrpc_map *map;
@@ -533,6 +551,14 @@ static int fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 
 	buf = *obuf;
 
+	if (fl->sctx && fl->sctx->sid &&
+	    !fastrpc_in_sid_window(fl->cctx, fl->sctx, buf->dma_addr, buf->size)) {
+		dev_err(dev, "buffer %pad outside session %d window\n",
+			&buf->dma_addr, fl->sctx->sid);
+		fastrpc_buf_free(buf);
+		return -ENOMEM;
+	}
+
 	if (fl->sctx && fl->sctx->sid)
 		buf->dma_addr += fastrpc_sid_offset(fl->cctx, fl->sctx);
 
@@ -1007,6 +1033,13 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 		err = -EINVAL;
 		goto get_err;
 	}
+	if (!(attr & FASTRPC_ATTR_SECUREMAP) &&
+	    !fastrpc_in_sid_window(fl->cctx, sess, map->dma_addr, map->size)) {
+		dev_err(sess->dev, "dma-buf fd %d mapped outside session %d window\n",
+			fd, sess->sid);
+		err = -ENOMEM;
+		goto get_err;
+	}
 	map->va = sg_virt(map->table->sgl);
 	map->len = len;
 
@@ -2495,6 +2528,16 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 		dma_bits = cctx->soc_data->dma_addr_bits_cdsp;
 
 	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (cctx->sid_in_iova && sid) {
+		u32 pos = cctx->soc_data->sid_pos;
+
+		rc = dma_set_mask_and_coherent(dev, ((u64)sid << pos) | DMA_BIT_MASK(pos));
+		if (rc)
+			dev_err(dev, "session %u DMA window setup failed\n", sid);
+		return rc;
+	}
+
 	rc = dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
 	if (rc) {
 		dev_err(dev, "%u-bit DMA enable failed\n", dma_bits);
@@ -2773,6 +2816,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	secure_dsp = !(of_property_read_bool(rdev->of_node, "qcom,non-secure-domain"));
 	data->secure = secure_dsp;
 	data->soc_data = soc_data;
+	/*
+	 * The SDM845 SLPI picks its stream from the session ID bits but does
+	 * not strip them, so the SMMU sees them as part of the IOVA.
+	 */
+	data->sid_in_iova = domain_id == SDSP_DOMAIN_ID &&
+			    of_machine_is_compatible("qcom,sdm845");
 	data->poll_mode_supported = soc_data->poll_mode_supported ||
 		of_machine_get_match(fastrpc_poll_supported_machines);
 

-- 
2.47.3

