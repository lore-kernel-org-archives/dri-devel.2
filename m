Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92FC606A32A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ0RelYu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXhss7QR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9949A10E124;
	Tue,  1 Dec 2026 08:44:56 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C9F810E124
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:44:46 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B17jYqu1044275
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 08:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=k//Ms7HNEb6Sv9RRVn+hhSMIftEtMJZDT+T
 J2k43bxc=; b=aZ0RelYupJXOkLqPz+sC0bsLAFP/8HinxKevVyPMse0GEfZhpxD
 zqtsEziyHJMo3TVms/JXmWyh8bn3Fx6/m9ojr8ymZicdAFxVepS2Sntlt+ZZwQIw
 Bqk7GH4nZSjJmBtbyZl/piK20pUd3ZzPyjFUTJb5lWKodpz/xysdptXfoIntPNPu
 VeSoz6hTqCymSweCNoFdsBGM+JOfRuFcFmORcICCLJfmaIMyIwzcE4fqekTCagnT
 4gXSd0W/e9rRfN1pgZSbeIzr0lOMQLuQJYtHxCk5wylZ9eEcbkE6qx/NXcWuAuN+
 2fIS6GODd6cmAxLx74EV7m/s/5fSbC2Jk0A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31s13-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 08:44:44 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b4139b7abcso9871973a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 00:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796114684; x=1796719484;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=k//Ms7HNEb6Sv9RRVn+hhSMIftEtMJZDT+TJ2k43bxc=;
 b=eXhss7QRXRH9uHd8ixvBIOriFUaeQvg4KR4ORpFnIFn/WSavyfG+h4byqSr0KLWmF7
 qA7b4CYpLMju+oyFt4c1mbvmsrIZG4/RjkKWE3TOvxYC0Jj59nTyhHBUJMrEyBGuqvTM
 6kNTCSdEfU1jKK8h6Q55gAj7UjQhcXKH5+g57E4IacRbDfD7cIa+BLyiJ4NBdX+OkRcX
 g5HY9b+X7je4jbX9webma7ubaZZtqlcACZj+ipQTshUARncYu2z7bBdxmMmMrrg5sDXM
 9cNF4k5qRV7Ic3fkdw/sg22SLM1G6zdTQlxqWJK0vHvHuhlmBKcqPYDlv1bHG5QYHD/M
 slwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796114684; x=1796719484;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k//Ms7HNEb6Sv9RRVn+hhSMIftEtMJZDT+TJ2k43bxc=;
 b=1dbGzCQrlchQVRYvTp9rOEz588uzRdMQkloZRKHtnHKIvawie1Q1vUzHbfnO0er4VJ
 4V1VYowx4S6f/of5nyNQ1oIS/vCqLW2T+e3CDkhZjSDLzSazUTn0PNoe1//Q1DiXwRhO
 O4Ha7RG2wxUchjj5ha9R5tTHY+srhc1L9mBD7mRRp7gJ+VJhoxB4Y/gBRTlm+V16aJb0
 PJHEbDsfL0a8T1SA3ZSxRkFhMjqbcWQPItLSsC+c4Hp9eOxiD7LaTbwZ1RQZl7lE0oxH
 envVEy/KTSlgDrISz/r5mdAQKOYxWcnX2Uea1vXzblPHwZYxruN2keCiyYK2oGM1yVU6
 kKzg==
X-Forwarded-Encrypted: i=1;
 AL+hErEEMU/nbTh0//t5lfKrPaTD6vpLodeY6cNyhKjGMgQ9/CpEvoeHeeegNB/OQIVaYnSQkH7QHSmBrXg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8wRnc7xD9MNbka75+Pk2hc6snRdkk7ZDFeMWeiI8tgAi/bobyv
 /ZnTGi14Ec9YX2HIJNcfEGOMcnLHcbaXfmQYM6bMr4Y8A8kgPbjYLq3++tEMSd4Z9UhJU0c4l5j
 clu8SNKf5ps50W1xdUb2XvyAMDn1kP8lcu5KSd/2eETyJcWRY+m90dAhlV71GDacNYxEBCD4=
X-Gm-Gg: AZFdTZf6dxSVrbzm0ETopNVboHo6KbLaL3MGUzGNmCQaOETRDmL6yNWc46AksvBdyGQ
 LlDR6ZFYRy3lu8bRwPUQPfFTw+omxutIVnHjHU822PNdJJkhEaqzlFswfEAGbKsG+l07j80h1qM
 0Be4bqsLipR0eXZmERQFzsLDosDtWnSs7mrX7hH27NU1qhWAoqXpBKK4B+qnJz0Zoicx3MYjw6z
 h1ohpt6GnuSTgebMRSDACLVJfYrQn761GuE6dNQqoI4jo4cCyzayBXtEOweo/7XIfxgS2qEPmlw
 4pIyPjVzcuhYJsLvobG/7A4aut10SIf2QHG4m5XP/xM7HVdKFYcYiTUE9yWHsHjN55cHFQ2+CZQ
 U6O1gEFeVCjquSgiDUgKPfvNt5XMQJejZjHn+8u+zBkqsFwZqfqtGnmPdw7q7xoeIRWPGbrTyXH
 8pIZk4cPAM0jOR+qpINKGV12WjuBCDDk6e
X-Received: by 2002:a17:90b:2f0e:b0:3b4:fd89:5f97 with SMTP id
 98e67ed59e1d1-3b4fd8969ffmr20555978a91.33.1796114683647; 
 Tue, 01 Dec 2026 00:44:43 -0800 (PST)
X-Received: by 2002:a17:90b:2f0e:b0:3b4:fd89:5f97 with SMTP id
 98e67ed59e1d1-3b4fd8969ffmr20555953a91.33.1796114683046; 
 Tue, 01 Dec 2026 00:44:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad48786sm56240292a91.9.2026.12.01.00.44.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 00:44:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] misc: fastrpc: Keep compute-cb devices across channel removal
Date: Tue,  1 Dec 2026 16:44:30 +0800
Message-ID: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: HKK7ASlYmhQFSfU1fRqIW5TN7iw2oAcv
X-Proofpoint-GUID: HKK7ASlYmhQFSfU1fRqIW5TN7iw2oAcv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX/EYWbuU7ARWX
 msXo2mIdPk1XCjbCDenh1oQTAUyKzwFBzvjSPjZ7tJLgYlwN0RGTAZVRA2JO+MBW6xxpIv2l8Zg
 QNgmzJYWi5bkztkq+SYofmWpf8+qKmDO8nIJFP65RiFt1XtOJNQxzHd5aowIi0eiw+MQ5gohO48
 +S11lv40j6zuXO+LrbeOYdgJNFVxeXk0mxAWCX8EK4DobXiiCG2I4UW08Lk3pmbgZBd23o+f2B6
 DnPSvuWxdByFGVNiLzy4zI2E6f0+77pAEmD0DvpnvD9r73ZnYMOKbAE3NoPVoGiBebTlUjsn1Ed
 rmGyA/QOpKY8rDVdEuOKRzYfOM0nBnmAwLh4uxfJ5hOmIM60XI73pqcSCelFcLGmVmbeq7onLVS
 z40hTodwSy/GOUpJPIDqSQ3nQY+MtuMupWkR2WIXAUChr1BQqmZPtElMpvsw67+B5w0wKgIViIE
 E3NEKDb/LGWdsY7MRvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX2s6b7UJXKR8a
 Ek8GgYVveCxSZXOW4gzEAiXQqz4Xpo87rcJHktlGr9bnR9jTIohxOk5pUGVo7cx8SnvVy4szqQi
 teHCmEYwLCkFsUgtyqY9Peon7nPCRsg=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e88fc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=inn7Eo0JEz48Whc_CUIA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034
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

The memory of an exported dma-buf, of an invoke context and of the init,
map and mmap buffers of a fastrpc_user is allocated against a compute-cb
device. Userspace may release it only after the channel has been removed,
e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
devices right away. Once a device is deleted, iommu_deinit_device()
frees its IOMMU domain and clears its dma_iommu flag, so the later
dma_free_coherent() is handed a freed device:

  Unable to handle kernel paging request at virtual address 0000d4d5dddf6748
  ...
  CPU: 7 UID: 0 PID: 735 Comm: cdsprpcd ...
  pc : dma_free_attrs+0xbc/0xfc
  lr : dma_free_attrs+0x50/0xfc
  Call trace:
   dma_free_attrs+0xbc/0xfc (P)
   fastrpc_release+0x28/0x40 [fastrpc]
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   fput_close_sync+0x40/0x100
   __arm64_sys_close+0x38/0x7c

A reference on the device would not help, as the IOMMU domain goes away
at device_del() regardless, and the buffers can't be freed at channel
removal either, as userspace may still have them mapped.

Keep the compute-cb devices for as long as the module is loaded instead.
Create them without a parent, so that they don't hang off the rpmsg
device, reuse them on a later probe of the channel, and only invalidate
the sessions on removal. Destroy them at module exit, by which time the
exported dma-bufs and open fastrpc files, which pin the module, are all
gone. A device that failed DMA/IOMMU configuration is still destroyed
straight away, as nothing can have used it.

The issue is seen on Nord Ride by crashing a CDSP while cdsprpcd holds
a fastrpc dma-buf.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 71 +++++++++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 21 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 47cbfd4ba706..d387de21fd46 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2431,9 +2431,9 @@ static const struct file_operations fastrpc_fops = {
 	.compat_ioctl = fastrpc_device_ioctl,
 };
 
-static int fastrpc_cb_init(struct platform_device *pdev)
+static int fastrpc_cb_init(struct fastrpc_channel_ctx *cctx,
+			   struct platform_device *pdev)
 {
-	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_session_ctx *sess;
 	struct device *dev = &pdev->dev;
 	unsigned long flags;
@@ -2441,10 +2441,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	u32 sid = 0;
 	int rc;
 
-	cctx = dev_get_drvdata(dev->parent);
-	if (!cctx)
-		return -EINVAL;
-
 	if (of_property_read_u32(dev->of_node, "reg", &sid))
 		dev_info(dev, "FastRPC Session ID not specified in DT\n");
 
@@ -2474,10 +2470,8 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	return 0;
 }
 
-static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
+static void fastrpc_cb_sessions_invalidate(struct fastrpc_channel_ctx *cctx)
 {
-	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
-	struct device *rdev = &rpdev->dev;
 	unsigned long flags;
 	int i;
 
@@ -2485,12 +2479,21 @@ static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
 	for (i = 0; i < cctx->sesscount; i++)
 		cctx->session[i].valid = false;
 	spin_unlock_irqrestore(&cctx->lock, flags);
-
-	device_for_each_child_reverse(rdev, NULL, of_platform_device_destroy);
 }
 
+/*
+ * Buffers allocated against a CB device, e.g. an exported dma-buf or the
+ * init memory of a fastrpc_user, can outlive the channel that created the
+ * device: userspace may keep them across a remoteproc restart and only
+ * release them afterwards. Freeing them takes the device's IOMMU domain,
+ * which is torn down once the device is deleted, so a CB device is never
+ * destroyed along with its channel. It is created by the first probe of
+ * the channel, without a parent so that it doesn't hang off the rpmsg
+ * device, reused by every later probe and destroyed at module exit only.
+ */
 static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 {
+	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
 	struct device *rdev = &rpdev->dev;
 	struct platform_device *pdev;
 	struct device_node *np;
@@ -2500,10 +2503,16 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		if (!of_device_is_compatible(np, "qcom,fastrpc-compute-cb"))
 			continue;
 
-		pdev = of_platform_device_create(np, NULL, rdev);
+		pdev = of_find_device_by_node(np);
+		if (pdev) {
+			/* Still registered, so the reference isn't needed */
+			put_device(&pdev->dev);
+			goto init;
+		}
+
+		pdev = of_platform_device_create(np, NULL, NULL);
 		if (!pdev) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return -ENODEV;
 		}
 
@@ -2521,22 +2530,20 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		    !device_iommu_mapped(&pdev->dev))
 			err = -ENODEV;
 		if (err) {
+			of_platform_device_destroy(&pdev->dev, NULL);
 			if (err == -EPROBE_DEFER) {
 				of_node_put(np);
-				fastrpc_cb_devices_destroy(rpdev);
 				return err;
 			}
 
 			dev_err(rdev, "skipping %pOF: failed to configure DMA/IOMMU: %d\n",
 				np, err);
-			of_platform_device_destroy(&pdev->dev, NULL);
 			continue;
 		}
-
-		err = fastrpc_cb_init(pdev);
+init:
+		err = fastrpc_cb_init(cctx, pdev);
 		if (err) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return err;
 		}
 	}
@@ -2544,6 +2551,14 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 	return 0;
 }
 
+static int fastrpc_cb_device_destroy(struct device *dev, void *data)
+{
+	if (of_device_is_compatible(dev->of_node, "qcom,fastrpc-compute-cb"))
+		of_platform_device_destroy(dev, NULL);
+
+	return 0;
+}
+
 static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ctx *cctx,
 				   bool is_secured, const char *domain)
 {
@@ -2911,7 +2926,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 
 	err = fastrpc_cb_devices_create(rpdev);
 	if (err)
-		goto err_deregister_fdev;
+		goto err_invalidate_sessions;
 
 	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
 		struct fastrpc_session_ctx *last_sess;
@@ -2930,6 +2945,8 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 
 	return 0;
 
+err_invalidate_sessions:
+	fastrpc_cb_sessions_invalidate(data);
 err_deregister_fdev:
 	if (data->fdevice)
 		misc_deregister(&data->fdevice->miscdev);
@@ -2978,7 +2995,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 
 	fastrpc_remote_heap_release(cctx, rpdev);
 
-	fastrpc_cb_devices_destroy(rpdev);
+	fastrpc_cb_sessions_invalidate(cctx);
 
 	fastrpc_channel_ctx_put(cctx);
 }
@@ -3065,7 +3082,19 @@ static struct rpmsg_driver fastrpc_driver = {
 	},
 };
 
-module_rpmsg_driver(fastrpc_driver);
+static int __init fastrpc_init(void)
+{
+	return register_rpmsg_driver(&fastrpc_driver);
+}
+module_init(fastrpc_init);
+
+static void __exit fastrpc_exit(void)
+{
+	unregister_rpmsg_driver(&fastrpc_driver);
+	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
+	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
+}
+module_exit(fastrpc_exit);
 
 MODULE_DESCRIPTION("Qualcomm FastRPC");
 MODULE_LICENSE("GPL v2");
-- 
2.43.0

