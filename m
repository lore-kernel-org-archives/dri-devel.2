Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDF7606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJh8+xUL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/k5YOax
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FE4910F917;
	Tue,  1 Dec 2026 14:10:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDF1F10F917
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:10:10 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1D3dsW3377685
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 14:10:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=5eqwc/S1GT9gobTfFHBCYA
 e42WcEyjf6U+7BLvDyIwY=; b=pJh8+xULSGfHUAdelx/4qR1D+RgvKv6qJXPjO+
 sLdWIVXrH9G/53mwvOJz09zFYnbiar1rXNbtnvQF6MGxiqoTQbo8bD9tZp033A7B
 0MHVi5SSNNWKUNP/meA311RLcGplBv0mcBF737XK+CsJqTxvz+y/PFZw2w/DcEmm
 K6LgoW/bndemOqh4T2GPxs1okzCSbO5LUZaVOx6+NjCBXaxH3Tc1MjcvGvnMduvN
 hJ4713tAQliuBlQm+4odoDXKMK5y761p71fhj5/DgqQVOm+oK9OsxY7LfmcE/cVT
 1P28eBAI9mMOqEWcJh7mAa60sqH35Bsrfhnhei1YKFgduk7A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hg40-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 14:10:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f05c68629cso85585655ad.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796134208; x=1796739008;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5eqwc/S1GT9gobTfFHBCYAe42WcEyjf6U+7BLvDyIwY=;
 b=I/k5YOaxxELtOzkd3r4obbuRRK9uDV2KMyCl8+cqTv1Yt05uXIlEHMFWi7huBlMWe/
 mJ6/58u5Dfye3pI3fNEBoTW8XwqBvFvOI0U9ml9D3ytECVHekQlnSiAqSo6p8Mkxm62h
 yugw+5Xa70Pv+fV5A/HirkwmF/9yc4yySKdWDh/hoUScu2ZbwrJE0UHlDf65XDggvw3K
 1GCOg2XpYEJHBtvcwOUYF9OuA+ZpTsm3WVXlmytRQulUI1HmHUg8NXPCC4NPbi//Oyw3
 HvJQaBBGprDU3LINMbVi3rv0ER6GJBpNNaVMSsfuzAntVDStMEePKBnC4FeBfJS3ZwBF
 kpfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134208; x=1796739008;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5eqwc/S1GT9gobTfFHBCYAe42WcEyjf6U+7BLvDyIwY=;
 b=qpTVFvkAG/qb0WHosTv9rk4ID0oBlpWBh4T0zSF/KTjkhuo5WhkS1SCZWYizryvjFL
 RgR9uxtwEZykVr8WiLNyOfaat7ATMkbZl3lsbfFiQbrYmLa/KB5Le15FjePoyyRonsdO
 wO3iF4jIdKpDxkhHHKFNg7dJgeHhTHZX5b9L58yJ7euBWWh/eOpbPE7oFGybaM8ywVus
 PO95WMqL6q3veaYy5yJedCUnqGV0gqYP/9ghcgMkNVTuWNhAFrhpHggFppP/ymH21HHG
 v9yU9l+spr6hfVJBORNocRVbGwSVsJs7b3sV53bjapqDmX+i1aI3e9FtZcKcpde5V6YG
 jUvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEHzAeS7t34axWC/S4vVWsIW0Hlm/OF6phfqaMBFfOsdjiw8OX0t3WwPutEtdiJ7ynM/uDcBzCjFZE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9NbQYy6w865u26Z+DralHxhDyK3sg/tY5N/FuXWQWP5t5+PPRV
 NFVvtqS0Bj2VsoJuARUeHtiUn4hzWVTiqhZUjUCq/DrbrxIeTu3JOf7wF8t87Oi2g/28W1hvM7B
 eaHUOldTEwPn86/+BJehWfV41cIxPHlTTXMGFBB7aHaPae1udit1QEXHOw5PkjFE2Kj6eWqA=
X-Gm-Gg: AZFdTZcLcq0zZ1X/T+Xe6AxU1Ehi267pC8GxLYA7D1L6jd5v725w6apKPKxf9cd4hEz
 Eg5HTJ46fPBKbMVArSvPqzs/tMvx/vjex67jrT89Xa7PV0+v03VmIMSYFPVTVzTwrgv0o2KHWiO
 bxJ2TIp7Klk7LUeVb0EnHGoqBdnSdt3zCOW0pNNwXrgbls7x0OCQvXCEoAsh221WTtjl9B5qUuW
 pEKR/v6Gw2/x3iNU/DaVcPlXazKqkOQMoClJdY7EXbVEocfWPjEknoufRQepUxltxDKWqwMTqit
 tQsswjhQXD2+Am/XDOOMVG65RAt+gYt722z4F76Q2BskIJD9F7glnia4tBlWbpS1inTGRVv+9PE
 L7qVVD1AATulS9CY4oUiY+PUHkJKftPVUSBApc8jT3gGl1fVyaPgCq6w5NC0=
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id
 d9443c01a7336-2f03ef3d33amr397917235ad.4.1796134207805; 
 Tue, 01 Dec 2026 06:10:07 -0800 (PST)
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id
 d9443c01a7336-2f03ef3d33amr397916645ad.4.1796134207275; 
 Tue, 01 Dec 2026 06:10:07 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0c1430b9bsm127922835ad.0.2026.12.01.06.10.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:10:06 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 19:40:02 +0530
Subject: [PATCH v4] misc: fastrpc: map ADSP remote heap into remoteproc
 IOMMU domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADnVDmsC/22NQQ6CMBBFr2Jm7ZDSVlBX3sO4KMMgVUuxBWJCu
 LtFF25MJpO85P//ZogcLEc4bmYIPNlofZdAbzdAremujLZODFLIIpcix8bEIfSE98mh9c6NOGm
 sNCplZG0OBZW5htTuAzf29Vk+X74cx+rGNKxza6IJ3uHQBjY/g5DlP4NaL7kV1TsSSlC5P/kYs
 +doHpQiWXqwLG+DT/sSzgAAAA==
X-Change-ID: 20261201-fastrpc-kvm-iommu-v4-b4-33a2da96c714
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, quic_bkumar@quicinc.com,
 quic_chennak@quicinc.com, amahesh@qti.qualcomm.com,
 Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: XUc05VBzXkyaOuecNoLmav5igToWMnX0
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ed541 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LsPkHLYD-RLW9ZWWSBUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfXzdqvUjqr1Yxp
 HJhWSCq9p29VU97Sl2vbMbQK02eHwC0EVxXIzIm5yaKATKVZMN1+/PBkTqGO8p5Q3GIOkvHQQ0e
 z+pukjAH/2O+6rdlr2fxEwde2BQRQoc=
X-Proofpoint-GUID: XUc05VBzXkyaOuecNoLmav5igToWMnX0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX0QLaNdyPa29d
 Y3UPITXb3lRZQAYFPMOXOeJys5n3Qfq+ZpoEwPKLaxB/aRhotfjM6Q560izZkX9cZ/GKrn+H7fQ
 dDG9QScaRrJQCIeYhvQwLl4NLJRhd8vYPlZmQfrbHTpwm6o3UyzkK/GEpO+zUgg15p4BJoSiiCg
 RyPt2GPEYt3tqP+zirpmAlBx/bVzs0+aRtH1AF9bTcLFk0LRJP4jb3Z5uoQ/THabJ9+Gc9AEyJM
 G1wMVcnhZ5B/D9EBlOj36phdlSEeqdudXMr8znSisO1645NAqdb2/NydYpbDT06Gz9zmYjFsVGQ
 UFdS5mb2LPnx3sb4H3dArJXP2PG2fKwkRV/JCUL5rEXZeb6hFta1wGB1083xvK44wfhL0/kxJi2
 53mW6Bjh1KPWCpVnSRN1qH9/wbpF0vFAG2TcLrOxhN8z26KuS8/LsGHVIpR2puPLhII5iiEL/18
 Xd5ls+PxtNHdMr45pYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010056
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

On Qualcomm platforms without Gunyah/QHEE, the kernel runs at EL2
without a separate hypervisor to manage inter-VM memory access
control.  In this configuration the remoteproc is assigned its own
IOMMU domain, and any memory carveout the DSP must access requires
an explicit mapping into that domain before the DSP can reach it.

The existing code calls qcom_scm_assign_mem() to transfer ownership
of the ADSP remote heap carveout from HLOS to the DSP VM.  This SCM
call is only meaningful when a separate hypervisor (e.g. Gunyah) is
present to enforce inter-VM memory access control.  On platforms
without such a hypervisor, the carveout must instead be mapped into
the remoteproc's IOMMU domain via an identity mapping (IOVA == PA)
using iommu_map().  Without this mapping the DSP triggers an SMMU
translation fault when accessing the remote heap during audio PD
static process creation.

Detect whether the remoteproc has an IOMMU by checking for the
"iommus" property on the remoteproc DT node and store the result in
a new use_iommu_map flag in fastrpc_channel_ctx.  When the flag is
set, map the carveout into the remoteproc's IOMMU domain instead of
calling qcom_scm_assign_mem().  Introduce fastrpc_remote_heap_map()
and fastrpc_remote_heap_unmap() helpers to encapsulate the IOMMU
domain lookup and map/unmap operations, and a shared
fastrpc_remote_heap_release() helper that tears the mapping (or SCM
assignment) back down, used both from fastrpc_rpmsg_remove() and
from fastrpc_rpmsg_probe()'s error path.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Changes in v4:
- Rebased.
- Link to v3: https://lore.kernel.org/r/20261027-fastrpc-kvm-iommu-v3-v3-1-f3cd5c030c78@oss.qualcomm.com
- Link to v2: https://lore.kernel.org/r/20261001-fastrpc-kvm-iommu-v2-v2-1-6c32ad6f662f@oss.qualcomm.com
- Link to v1: https://lore.kernel.org/r/20260618-audio_fix_clean_v3-v1-1-ec1ee66fe455@oss.qualcomm.com
---
 drivers/misc/fastrpc.c | 149 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 130 insertions(+), 19 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 56284a7e42ca..2a5f21d0a3a6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -8,6 +8,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/dma-resv.h>
 #include <linux/idr.h>
+#include <linux/iommu.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -324,6 +325,8 @@ struct fastrpc_channel_ctx {
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
+	/* set when remoteproc has an IOMMU; use iommu_map instead of hyp_assign */
+	bool use_iommu_map;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -2629,9 +2632,120 @@ static const struct of_device_id fastrpc_poll_supported_machines[] __maybe_unuse
 	{},
 };
 
+static struct device_node *fastrpc_get_rproc_node(struct device_node *node)
+{
+	struct device_node *parent, *rproc_node;
+
+	parent = of_get_parent(node);
+	if (!parent)
+		return NULL;
+
+	rproc_node = of_get_parent(parent);
+	of_node_put(parent);
+
+	return rproc_node;
+}
+
+static int fastrpc_remote_heap_map(struct device *rdev,
+				   struct device_node *rproc_node,
+				   phys_addr_t addr, u64 size)
+{
+	struct platform_device *rproc_pdev;
+	struct iommu_domain *domain;
+	int ret;
+
+	rproc_pdev = of_find_device_by_node(rproc_node);
+	if (!rproc_pdev) {
+		dev_err(rdev, "failed to find remoteproc platform device\n");
+		return -ENODEV;
+	}
+
+	domain = iommu_get_domain_for_dev(&rproc_pdev->dev);
+	if (!domain) {
+		put_device(&rproc_pdev->dev);
+		dev_err(rdev, "no IOMMU domain for remoteproc\n");
+		return -ENODEV;
+	}
+
+	ret = iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
+	if (ret)
+		dev_err(rdev, "failed to map remote heap phys=0x%llx size=0x%llx err=%d\n",
+			(u64)addr, size, ret);
+
+	put_device(&rproc_pdev->dev);
+	return ret;
+}
+
+static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
+				      phys_addr_t addr, u64 size)
+{
+	struct device_node *rproc_node;
+	struct platform_device *rproc_pdev;
+	struct iommu_domain *domain;
+	size_t unmapped;
+
+	rproc_node = fastrpc_get_rproc_node(rpdev->dev.of_node);
+	if (!rproc_node) {
+		dev_warn(&rpdev->dev, "failed to find remoteproc node for heap unmap\n");
+		return;
+	}
+
+	rproc_pdev = of_find_device_by_node(rproc_node);
+	of_node_put(rproc_node);
+	if (!rproc_pdev) {
+		dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
+		return;
+	}
+
+	domain = iommu_get_domain_for_dev(&rproc_pdev->dev);
+	if (!domain) {
+		dev_warn(&rpdev->dev, "no IOMMU domain for remoteproc during heap unmap\n");
+		put_device(&rproc_pdev->dev);
+		return;
+	}
+
+	unmapped = iommu_unmap(domain, addr, size);
+	if (unmapped != size)
+		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
+			 size, unmapped);
+
+	put_device(&rproc_pdev->dev);
+}
+
+static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
+					 struct rpmsg_device *rpdev)
+{
+	if (!cctx->remote_heap_size)
+		return;
+
+	if (cctx->use_iommu_map) {
+		fastrpc_remote_heap_unmap(rpdev, cctx->remote_heap_addr,
+					  cctx->remote_heap_size);
+	} else if (cctx->vmcount) {
+		u64 src_perms = 0;
+		int err, i;
+		struct qcom_scm_vmperm dst_perms;
+
+		for (i = 0; i < cctx->vmcount; i++)
+			src_perms |= BIT(cctx->vmperms[i].vmid);
+
+		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
+		dst_perms.perm = QCOM_SCM_PERM_RWX;
+
+		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
+					  cctx->remote_heap_size, &src_perms,
+					  &dst_perms, 1);
+		if (err)
+			dev_err(&rpdev->dev,
+				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
+	}
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
+	struct device_node *rproc_node;
 	struct resource res;
 	u64 src_perms;
 	int err;
@@ -2658,6 +2772,19 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 	if (domain_id == ADSP_DOMAIN_ID) {
 		cctx->remote_heap_addr = res.start;
 		cctx->remote_heap_size = resource_size(&res);
+
+		rproc_node = fastrpc_get_rproc_node(rdev->of_node);
+		if (rproc_node)
+			cctx->use_iommu_map = of_property_present(rproc_node, "iommus");
+
+		if (cctx->use_iommu_map) {
+			err = fastrpc_remote_heap_map(rdev, rproc_node, res.start,
+						      resource_size(&res));
+			of_node_put(rproc_node);
+			return err;
+		}
+
+		of_node_put(rproc_node);
 	}
 
 	if (!cctx->vmcount)
@@ -2813,10 +2940,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_unlock_irqrestore(&data->lock, flags);
 
 	of_platform_depopulate(rdev);
+	fastrpc_remote_heap_release(data, rpdev);
 	fastrpc_channel_ctx_put(data);
 	return err;
 
 err_free_data:
+	fastrpc_remote_heap_release(data, rpdev);
 	kfree(data);
 	return err;
 }
@@ -2840,25 +2969,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	if (cctx->remote_heap_size && cctx->vmcount) {
-		u64 src_perms = 0;
-		int err, i;
-		struct qcom_scm_vmperm dst_perms;
-
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
-
-		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
-		dst_perms.perm = QCOM_SCM_PERM_RWX;
-
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
-		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
-	}
+	fastrpc_remote_heap_release(cctx, rpdev);
 
 	of_platform_depopulate(&rpdev->dev);
 

---
base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
change-id: 20261201-fastrpc-kvm-iommu-v4-b4-33a2da96c714

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

