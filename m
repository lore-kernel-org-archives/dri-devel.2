Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68491606A33A
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqCnieSL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GGP7skqN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5330112C39;
	Wed, 16 Dec 2026 20:54:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DCBF112C38
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:54:01 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6mhI325331
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:54:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=; b=ZqCnieSLtqB4HS+z
 ongbXUELh4YoIGlQ+J28gM1XwzB4Z3lmfISCJyLcCsNY6nI6cFuw4d0vYpOUEc+w
 Zwa6wJ1MVv32epnPN1TxiqNtwcAo7gvdcfB/Oj8ncg6L+JV/IHwTxJ1qGVYLwH4f
 +BBaoSC7kY4aMxYZKaiTgY14ZJehXBHe3CE8Vt5OVpYrH9ZBlD2XG4d8lAuTRcVm
 Tjg81zEZhuFG2nV1VE4+zDwGCQvYcswgVXSzaJqNDjcFUQmmDI8GgOOdZVQz/u7G
 lXCv1HMGcoJD3u0OhFnov0qEs/yb3IzyXI/2Peneer/d/9fhukkJEyI+peweMyxu
 PBy2Hw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9ab6ky-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:54:00 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921d44e2cebso32730506d6.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797454440; x=1798059240;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
 b=GGP7skqNCkgLPYjEPApXfgZbFjGpR7GLHfdyNTdMFEaHyFUi6GUhXP5QhbjcGUZoLQ
 6mHx6eTlcxyvZVeUgv+TTg2MCOqCFkYHf5lHy5sbq/OgBf6Ze0fZhRKVLuYRBvTlJVL6
 kJGSamPp/P3s9W5lFL3mzfAuirQC7Fb6siOGUxRhwnT8AhHGzRl/5s6lLMHQhvUNqwE1
 kdGJwla/r32dIgUia1jzwrv0x2/y1W3u/tWBXFo8UHKEeGiAQPe3syNZtPiAdqnzF+06
 XbiPiRbSxCnR46Dzi0r5bhBPEIT7ojK6E8NOF37vQgkQNK2bbNGSeGmb32mM0k2QIz1+
 u1Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454440; x=1798059240;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
 b=W8j3u8cFtcZdbRVQSxV/FamqfoPs6QiDCOp2uKqYhwf2a/aIVpCEQplcZCTxr1KuPV
 0ugbMZmz6j1cEHmbYibzSUbyJ4quGUfB3M/9/OP0+ULgnIbDX1+dpXA1VfNzdAbFh0Xb
 Q34OagzLhaBapGsH+nxYW6WlTPx6dmogxBQoLz89c5qcCOvOoNePvK5MX0ye+//4w1Du
 ow9dPaHa9ztN9N9298RIJ5lcCd0A/9nJyrT4fCF/TP/E88FtaSZYNECYmTLovRLpNESN
 YPPbntBqU7GXI/Wd/CeZVzMBzCNDVTg44QdGc4doTFjPVtETi5X4s3Xw/eVn1lkrNpPw
 I7Zg==
X-Forwarded-Encrypted: i=1;
 AL+hErEzTppSKMRgBELJe815VX7L8HlnomOVVyhQo9Gw8EMXPW/GwQ7br6YYorLVX70s0edo7JaEoPCzY2o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHB2Jrt14JfguVMGojCrivdDJSLwJULaeGrSvAP3wImv8sBSYNv
 Nna6/zi2K5YW6FOdSj8lNcxKnE8eWJmwmG2Baxc7FtgHWuDIkHZhBN/dKmKdZ2ba2JHrTFp/yDu
 OYoCrGnvfMVCaw+bd5RdbDmrIR2jJcU8G9Vm4exCfKPWtNApNnPoGPya8WvtPuJPVaz0XqEA=
X-Gm-Gg: AZFdTZfw+r/tHCN3ynu6ePa1I5FzPPgFuuIXTf4j+lI1LFi2dLBKNMC42wvo9EaCgH4
 UElOJwKAuc6GoOIY5F4NdR6iv2xv3nWGur79QGxkhI5kl1xDue+rodHawRthDFBn52os56MoUXo
 N5f8/RO9I4aNSLGVsCpcKRkPiClhwRgfU2ZM9GSKTEZA5k9cs7HGuSBqZolzJ9NvhBS7Ohed1DF
 cxaISyaW35ZnJPePebrLatGnMukSqDcNZnlvV8ogeMZMiefvs5Zl51acewGyVE+xanIG0TnF20q
 TwqN0/nRF64QJ0uhcmfdzaVLGVFVname3uVk5dFd34INaslq00qI+7HN8o8iBle3R1DM7w60yuU
 9o3oOJQCFrRsy0a8IhqxDkkLBEM+hVMpmeDmufFydF5FgWoEApG+J1F1iyZQKqq0gP2a7okyWip
 C3ykUViw25jY9nCuZnyQvoigQapZzNwk+ConemAAMgUeq85pYjMqS30rPSQ9MGT9Gmcmultx7dD
 H00mtvD5zZOMQ==
X-Received: by 2002:a05:622a:1a8b:b0:55e:638e:b462 with SMTP id
 d75a77b69052e-5603fe45bb7mr58437651cf.33.1797454439601; 
 Wed, 16 Dec 2026 12:53:59 -0800 (PST)
X-Received: by 2002:a05:622a:1a8b:b0:55e:638e:b462 with SMTP id
 d75a77b69052e-5603fe45bb7mr58437301cf.33.1797454438929; 
 Wed, 16 Dec 2026 12:53:58 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr.
 [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd31e9sm164310905e9.14.2026.12.16.12.53.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:53:58 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:37 +0100
Subject: [PATCH 3/4] misc: fastrpc: Factor out returning the remote heap to
 HLOS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-3-f8c02fdbc0e1@oss.qualcomm.com>
References: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
In-Reply-To: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
 ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
 srini@kernel.org, jianping.li@oss.qualcomm.com, mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5230;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=qFQtRU7PfwLeRTe1LjEhu3w9/MbvtimWQ1p7kXFAkvY=;
 b=owEBbAKT/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpdeueKLztzC5i8e59WbBdwF2mqbjfTfk3+6
 kkxIHa1RDqJAjIEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6XQAKCRDxFAhMCGER
 Eb5UD/jWBj7QmY/eHFp+wiPl8Om1sy1wNFF1aIARNH+nHgE4BoT2Y+NabJt0i9CWl9CxDgGg3ng
 JqbLQhpP+utBr5S++6uhMCWvfx5g7gNvi75Fi/tzesL54HfF1VyEVkqkLQjyr6P7zZCgq3Vv4Fv
 mT5YPBQ4Iro+e+UqGTIq0A4zhCXweI14bMQyA5VyQVJuRw+Nx59X5ePouGRXB8lqAM/eDed3KxY
 RTlQX8jeyd7goS7XlJJtHZTRztyXTH0fi3aN6hVG9ADwUBmHPzXuWUQVZL1jkpAufMUmooEnCP0
 BNbwcLQx5ag/472PdWl+dhkHrSQm2ZQymlbW0gDVAtpSF2fklAyBK9fx/33/tZJdqQaVbBejL+o
 n+pdEar47eo3yW2syS9UPrdnkF+lEiYyoXv3sO+ncWhV481kfxxpfgyh3uMlocS5RdKrhmAOl75
 fOVektYSHG/TFAhNN1ROUki38wQIdDgvnGhdGgDZc2rRuT2ercTKR/MyY5srcFT02mo31hWfBQH
 r+Xls5hVotxmgi7g2h4NfAt8ZWBpmaaCY/t8BmzVrVCFgcDNaLVJPMY5WZ7RDCuQ2+ca/MP5ejY
 MCEd2gBbqCIOiyiJZ6q+fycBCIp1DUM+Ed74iqXHb34iLwoBplARrsTsW8doqrkyfj1uX8ayvSj
 fXye7AbjDVEod
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22fa68 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=E2Jj7a9teeFqodN3ZycA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: u_kUrGE0QiH8YVPvVz9Ghz9R1ftY9qzt
X-Proofpoint-GUID: u_kUrGE0QiH8YVPvVz9Ghz9R1ftY9qzt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX3gbZvCbRMqk1
 3DFK419wBRdW2/YKeMwBj+4BGoZmCkdP0Y5IxcYqdMg3DdGMY0JPSIbt/OWoLfp4JY6+0h9TfSZ
 7Z2VObh90ZsJV5sgbvaf8O4jNsAAvW4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXwu3Do/XLrtyn
 g/ydxsqwDtH1zthOUAcF8G4LVzlqn0U7mLAIK6bRPjP/3kMuv2V9ucx1ERuiAUYJMgLYrPxkPz1
 FL/3pxEKQPJmkyr0Zj0s8V1QQOqweV+VtBJWeT+iKs3ElnOvyWkgFgRN8xhIpc7WIa2N64mTzXN
 QEYnBNaD7CrBOE+LYRWHU5sjBzm9biX5B5rwL+lHaXyh3KH1ivI9GQ1KXUGOwRXyKi/51JXu4Xe
 3nW6yuBFKH3WMZwWpRFnK6Z9M3YdTn2DvGOi2129p19Mg963A24jNB+LLqh0RXB4xVcvhrpjfo2
 /XfNqsaVyqPsUIANQeTgF1IbjldFsedeq1rp6LCpnZjre4sYcmnFXMyk7f55Nd4bEBiiQsgfZlo
 YMtpW7J2iBstM82K5FuV6Us4eNtEXZ/pibilq4EdbTUb4MMfIZN/EbluR9wiy0+mHIWTHDzTxqW
 /xIsS7yk3EiNeGDC3Ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083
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

Returning the Audio PD remote heap to HLOS needs its channel: the
remoteproc device, whose IOMMU domain maps the heap, is looked up from
the channel device, and the messages are printed against it.

To allow returning the heap once the channel is gone, move unmapping it
from the remoteproc IOMMU domain, or assigning it back from the DSP VMs,
to fastrpc_remote_heap_return(). It takes the heap, the remoteproc device
and a name for its messages as parameters.

No functional change, other than the messages being printed with pr_*()
and the channel name instead of dev_*().

Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 106 ++++++++++++++++++++++++++++---------------------
 1 file changed, 61 insertions(+), 45 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index e55d182bd79b..f5a9d7cf865c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2743,70 +2743,86 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 	return ret;
 }
 
-static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
-				      phys_addr_t addr, u64 size)
+/* The remoteproc device of a channel, with a reference */
+static struct device *fastrpc_get_rproc_dev(struct device *dev)
 {
-	struct device_node *rproc_node;
 	struct platform_device *rproc_pdev;
-	struct iommu_domain *domain;
-	size_t unmapped;
+	struct device_node *rproc_node;
 
-	rproc_node = fastrpc_get_rproc_node(rpdev->dev.of_node);
-	if (!rproc_node) {
-		dev_warn(&rpdev->dev, "failed to find remoteproc node for heap unmap\n");
-		return;
-	}
+	rproc_node = fastrpc_get_rproc_node(dev->of_node);
+	if (!rproc_node)
+		return NULL;
 
 	rproc_pdev = of_find_device_by_node(rproc_node);
 	of_node_put(rproc_node);
-	if (!rproc_pdev) {
-		dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
-		return;
-	}
 
-	domain = iommu_get_domain_for_dev(&rproc_pdev->dev);
-	if (!domain) {
-		dev_warn(&rpdev->dev, "no IOMMU domain for remoteproc during heap unmap\n");
-		put_device(&rproc_pdev->dev);
-		return;
-	}
-
-	unmapped = iommu_unmap(domain, addr, size);
-	if (unmapped != size)
-		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
-			 size, unmapped);
-
-	put_device(&rproc_pdev->dev);
+	return rproc_pdev ? &rproc_pdev->dev : NULL;
 }
 
-static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
-					 struct rpmsg_device *rpdev)
-{
-	if (!cctx->remote_heap_size)
-		return;
+/*
+ * Return the remote heap to HLOS: unmap it from the IOMMU domain of
+ * @rproc_dev when @use_iommu_map, or assign it back from the @vmperms VMs.
+ */
+static void fastrpc_remote_heap_return(const char *name, bool use_iommu_map,
+				       struct device *rproc_dev,
+				       phys_addr_t addr, u64 size,
+				       const struct qcom_scm_vmperm *vmperms,
+				       int vmcount)
+{
+	if (use_iommu_map) {
+		struct iommu_domain *domain;
+		size_t unmapped;
+
+		domain = rproc_dev ? iommu_get_domain_for_dev(rproc_dev) : NULL;
+		if (!domain) {
+			pr_warn("%s: no IOMMU domain for remoteproc during heap unmap\n",
+				name);
+			return;
+		}
 
-	if (cctx->use_iommu_map) {
-		fastrpc_remote_heap_unmap(rpdev, cctx->remote_heap_addr,
-					  cctx->remote_heap_size);
-	} else if (cctx->vmcount) {
+		unmapped = iommu_unmap(domain, addr, size);
+		if (unmapped != size)
+			pr_warn("%s: partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
+				name, size, unmapped);
+	} else if (vmcount) {
+		struct qcom_scm_vmperm dst_perms;
 		u64 src_perms = 0;
 		int err, i;
-		struct qcom_scm_vmperm dst_perms;
 
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
+		for (i = 0; i < vmcount; i++)
+			src_perms |= BIT(vmperms[i].vmid);
 
 		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
 		dst_perms.perm = QCOM_SCM_PERM_RWX;
 
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
+		err = qcom_scm_assign_mem(addr, size, &src_perms, &dst_perms, 1);
 		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
+			pr_err("%s: Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+			       name, &addr, size, err);
+	}
+}
+
+static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
+					 struct rpmsg_device *rpdev)
+{
+	struct device *rproc_dev = NULL;
+
+	if (!cctx->remote_heap_size)
+		return;
+
+	if (cctx->use_iommu_map) {
+		rproc_dev = fastrpc_get_rproc_dev(&rpdev->dev);
+		if (!rproc_dev) {
+			dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
+			return;
+		}
 	}
+
+	fastrpc_remote_heap_return(dev_name(&rpdev->dev), cctx->use_iommu_map,
+				   rproc_dev, cctx->remote_heap_addr,
+				   cctx->remote_heap_size, cctx->vmperms,
+				   cctx->vmcount);
+	put_device(rproc_dev);
 }
 
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,

-- 
2.53.0

