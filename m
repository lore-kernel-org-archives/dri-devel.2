Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BD8606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZNiIoHA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtK9OD2U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04EC810E60C;
	Sun, 13 Dec 2026 14:42:09 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B4A110E60C
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:58 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIeAOi452927
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=; b=kZNiIoHAB9dA8Q+s
 TTYZDjgbtj6kMPSEhg/5FtYUJOh2TPQ+DjJwbDRPREZ0hdjALuGAHQl7AtNYNjuv
 rqnwNTnjFEs9CoZlTbPiwOPEcgjkdtZ6H9EbHDrfP9UMIlcRt5BTA9/eqmF6lgZh
 diDmzJTHHmWnl+dIMFHz1iaeYUbgvUr1GVM0Uene/+3SeEQf5N4O4aW5cVRc4a1n
 GZ8vjioOOGZsmDy88zxruK8B/h/cpDAKwkiWFlmdPuXQTy8WIH129AH+EDNdrczm
 k9XEJ3UVFmAGaHJTkdPRUJ2WxzkNdRbK4LdIa3YWcGPH10Rc1uQ/X1sUNICdVf7S
 2B7lnQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2urc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:57 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38355b03cb8so3213706eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 06:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797172917; x=1797777717;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
 b=EtK9OD2UmutNyEizLH9iPpfFIZXTNY1KuFOd0YMTuqrmeQ3WYjGHPERYaABCfKsjgH
 NnSNLarfEpmTQb1Gr32zFZP+ePX3BwqG6GaLxfigNjW7UgSVgEug3IfGh4p83KcFelGe
 rfQHcD/bEYlQfhRgwULMUyjJDg58w8PAAflf5ULsbnOY4Qq7NPcdo4922f6XHx0UrIrD
 h5e33afWLXKf/2r105RW9NMhMsGS+gvWmT7kOOfBG3uQd3g1UYHN/29ckbqC1GRq2jgn
 yJUE2InExLBR196Du+kF/OgB6kwIztZmpcEswHr3PXSV4suRoGEFZijka1zrTTHiRIX/
 n8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797172917; x=1797777717;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
 b=xKMkjbfysDUiudolZjBFhdZ9hyUU0EP8NMnbi9V+PCh7dQEMPGy16VFz8JTvxVen78
 Y0aqxWZzAED0zU1vzigBo0avhe2BlEb9Pk9xHCfOXm6cDfkqac/8rdqS/7GuLUbg5ETW
 s3w1L/jeRmw+GAPXij0NpyJ/YTSb0Ge192+7hIEhblywB1ZnBZ9PavR+0DIc+LlL3BLg
 JjkJczn/18J0Tggz8yUs+BGxV9xHVaY8wmu1c68d+Gv5eMI/WiFVqx2lgcAjpxoEOjqM
 0eU/tMjBAv3e/3oPZS+7ts9PdKw5TfajB5Hd8JBBa/9i8DTQ1ycvJKj7bC/nknzyGsV5
 4CQw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGu9HB6F9qcv+N7Iel70f9KZTmasqYwpSBOTHFcxUsYk2owt+emaV7YZP9HyYkHbiIOlz1q5XxtnY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRE1mD1Nzc2p7d9QVolwQZlYg/IpR+OU8MibGpSua/ZsGJmQHr
 Bu60aPDxKzey9gx4T+mnS+8L9yYI/R8S8Gevwz0MvCH1j9KmcBk88EhCSFQbzyKbykOZzlkMJuZ
 leaZ4S32ggOOIjreDCOEAx0of7xSPmTSgzLszMNkfOoQvMQri+3c8YeXIL7GeA8vKrnpA7ZA=
X-Gm-Gg: AZFdTZfYHSjfnW8edrIRRA7CrGZzIL0yUmaOzhelG5LKk0ALho2QXobLffNoEaiaVyC
 K4Tf3SXsUJopLN9fbHq8gihVgya6s557xOOiBOlhTsG6pSFJxBFnr2Xs+X9bQsU3yBQkz6h4P+C
 taIjd2CLhnOK3GGPf7YQPl05wkFe5FWe0qwodhdZRBkYJYvJYI5EuRR36m5u5wg8KxhtTma/9pF
 88QffNxA/2dJ03JUqIMSuKrvQvuEsxFDwpGRocMUJCiAxfTwGASc5Q92vh0Bp0bjeVD8zs0xSrX
 4oTVM41bC1TW2/WaYmxnFjBKmWUP5t6nKjiMEH3ehZBtZpnmlRjEI3v8JjdRowT0fQmIte7EjjW
 hGpOGhW+BMYqIBIwH3c7ORC+MGtlpztaxyDxAUxVZi04es/960zOJpFkkYRdKwT7ZPzo+ooIfsQ
 /qii+jKDK99VgBm/R0/v8q8G0B+IWVsuUZltIa2FfvV50=
X-Received: by 2002:a05:693c:3942:b0:389:c27a:e550 with SMTP id
 5a478bee46e88-389fc968377mr4072187eec.25.1797172916711; 
 Sun, 13 Dec 2026 06:41:56 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:389:c27a:e550 with SMTP id
 5a478bee46e88-389fc968377mr4072147eec.25.1797172916096; 
 Sun, 13 Dec 2026 06:41:56 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 06:41:55 -0800 (PST)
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
Subject: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across channel
 removal
Date: Sun, 13 Dec 2026 22:41:38 +0800
Message-ID: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1eaeb5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=Xfhmjqaibvg-2en31TYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX29r+1cK4nQ0r
 km1YAFVxBP6Jft2/bKHyoWpy/ROj2MDeN21Xomdj6KlBo/5zZo+a+smT9nzwqhzfuSAo2Fqun9A
 7KhOdYG1DanXhEYzTmU2inofdOJ8g5lHJpU5VSNTjJ65MzSEiNVNQj4MwmAUSmAikvDJQVaBqgr
 2smYjYzUUmJEiJS736WDJQN59x+l0aZq+JFQBTCG0grJ3XbKKiGouSl6L+/vcnIt5v0Wkjp08D+
 Q1AedZ2ff44LqebelmmpfWwWGhlPeht7vGyE/5mQ81jUAq1X/aolpFFtbrigwUCBG8KaEqe9R4e
 G4gJOVRDiJk2dcp9iGY9B4JRGMQILJer9pu79D7BXtzDM1nCZE4uwKIlyW67UH0JHX+5hUNWh5Z
 M7dvaX4oPs2vkoc6ucvhhDtv6wLPUsauYydsN/2nRzubIpuAe+CiAzUM0zZsZbAs19BVhCFPZc3
 O3OTQ46G3AuQ9MDhbQg==
X-Proofpoint-GUID: c9A0rgRBipHeojMLTsEGSTb2ZrNAhKYF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX9f+dP4RkSHCD
 2Uq+ekdJDNC7F4XwGkfK5HScoycGWMyMdnZ5B4Lu6Rd2/VQY3NjmkGKifqEcFVL1qwuZpQu2S0O
 2+S44JG3/7x0za0NTSvOwo0xsmbjTPE=
X-Proofpoint-ORIG-GUID: c9A0rgRBipHeojMLTsEGSTb2ZrNAhKYF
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

Loïc Minier found that it also fixes SoC resets on ADSP recovery on the
Glymur CRD with v7.4-rc6. fastrpc_rpmsg_remove() runs before the remote
processor is stopped, so destroying the compute-cb devices tears down
their IOMMU domains while the DSP may still be accessing them.

The change builds on the driver creating the compute-cb devices itself,
so it depends on "misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver", both queued for v7.5.

Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Cc: stable@vger.kernel.org
Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210
Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 77 ++++++++++++++++++++++++++++--------------
 1 file changed, 52 insertions(+), 25 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 0833dec76799..d7f069d7d42f 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2455,9 +2455,9 @@ static const struct file_operations fastrpc_fops = {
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
@@ -2465,10 +2465,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	u32 sid = 0;
 	int rc;
 
-	cctx = dev_get_drvdata(dev->parent);
-	if (!cctx)
-		return -EINVAL;
-
 	if (of_property_read_u32(dev->of_node, "reg", &sid))
 		dev_info(dev, "FastRPC Session ID not specified in DT\n");
 
@@ -2498,10 +2494,8 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	return 0;
 }
 
-static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
+static void fastrpc_cb_sessions_invalidate(struct fastrpc_channel_ctx *cctx)
 {
-	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
-	struct device *rdev = &rpdev->dev;
 	unsigned long flags;
 	int i;
 
@@ -2509,12 +2503,21 @@ static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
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
@@ -2524,10 +2527,16 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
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
 
@@ -2545,22 +2554,20 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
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
@@ -2568,6 +2575,14 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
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
@@ -2794,7 +2809,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		data->unsigned_support = false;
 		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
 		if (err)
-			goto err_depopulate;
+			goto err_notify;
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
@@ -2802,7 +2817,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, data, true, domain);
 		if (err)
-			goto err_depopulate;
+			goto err_notify;
 
 		err = fastrpc_device_register(rdev, data, false, domain);
 		if (err)
@@ -2810,7 +2825,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		break;
 	default:
 		err = -EINVAL;
-		goto err_depopulate;
+		goto err_notify;
 	}
 
 	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
@@ -2837,7 +2852,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (data->secure_fdevice)
 		misc_deregister(&data->secure_fdevice->miscdev);
 
-err_depopulate:
+err_notify:
 	/*
 	 * A registered device node may already have been opened, so a user
 	 * can hold a cctx reference. Drop only our reference instead of
@@ -2849,7 +2864,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&data->lock, flags);
 
-	of_platform_depopulate(rdev);
+	fastrpc_cb_sessions_invalidate(data);
 	fastrpc_channel_ctx_put(data);
 	return err;
 
@@ -2897,7 +2912,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
 	}
 
-	fastrpc_cb_devices_destroy(rpdev);
+	fastrpc_cb_sessions_invalidate(cctx);
 
 	fastrpc_channel_ctx_put(cctx);
 }
@@ -2984,7 +2999,19 @@ static struct rpmsg_driver fastrpc_driver = {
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

