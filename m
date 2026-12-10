Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6497606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xc+l7rxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44F89113146;
	Fri, 11 Dec 2026 08:00:20 +0000 (UTC)
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com
 [203.205.221.149])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A2FD10E927
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796929022; bh=paFp59NuO/1ref8seqCHO8aKFDqNOqYipev9bNQJEfU=;
 h=From:To:Cc:Subject:Date;
 b=Xc+l7rxva0SXIi7mt09QJkWZNB98p+U7B6ZCkW7eMGcSCpXDdeYYKGk5x7wEzZfE6
 PExGGWGIsYUfoxf+GH+Cnj7Zb6oBiZVqa67Q3BIwsdrQGiIf5Z8EJ+NBkTDxtcKlxc
 LfPAGgUNHOADwMLYD8lgYsUYAiroSOjYvLyqafzA=
Received: from aosc-gaokun3.lan ([113.200.136.234])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id E400343C; Fri, 11 Dec 2026 02:57:00 +0800
X-QQ-mid: xmsmtpt1796929020tjj1p9q1p
Message-ID: <tencent_AF3BA45807F139A0B51FF24C89542F2EC105@qq.com>
X-QQ-XMAILINFO: M07Ulnfy3VHKqqfcmn5RKoxlx1IJBl84lRdxsunyNC3AY/h8rBRdMfmAXTmreL
 YCY9jLHfG9DupAPLUVGwXjLc4UvZzrTgMatK6X7a12Ht16653dIxfWc+63FaZ4t4WzPaexMmrZCB
 /TJYqrNKRdjT0Jtrd59WEYmYJqv7oQJOAeOp1qO5HZOrtmw/11BHc8X1JQ570KZtSpQwtgPx7gcT
 yWt4HDp+yDv8xPYh9Oqy1PS8x273z8uoE1G4jrgqo6jw6xikEUCNSEIJfQQFmnM3dJU7BpZQh4Yv
 Sev14rzXmC7GGsuKArkDYTr2aYVfKdxLTMyuLFVcb0zDQHspwFDnx3yhMYGUMjLkhV4ZlWEkyFQE
 FTU6TMs2eVJR59a4oZfAy6qQbgPLQZPjC/CX9KQGu6TfwZXx3JhM5vX90jTzxyjFR0aIC3rWZ4dm
 YzoZ5S2nwH0us/akM5zi8lTSmcYlI9TMMY6cFsdQhtl3Y9nCbJSRVsqq6xArWk5v5cl80TU9llll
 pqgSgCBJYYdhjDUc13BCA0L5kUmdITimD9LHh1Iviqo7cxW1iUz/Z59Ib/M2dz1vcSySQKj+gtbi
 QBSq5aV3EYDDRpexzmgPQmEGcwMC4+bf+rrtfkmm9tgSGuwwLj/9TiCa+Gk1IloA/wywwiTlcrIx
 H67fSGC6Vf+l86B1sBB9uWasfP82t0T3mHNI1sieQs7DzvaT90GwUqv+fW8Wq6kk7wR/j2mw9H5h
 aDbfRXRkwwf+W/PNw87qc0jgr9FdCY2dUNV+SXb5Vfvwe3RvkmNACn2KwseYx3cNNpzJN4WdQakX
 8ei5hovesuDZHmEg7TztzuF1ZmdFxUA+igewFfTdbESomk/iVUSpBqzxsoZirGcOMZJKdr+fSpJR
 tlVbbzv9nUihnE3JcBXNy3BJ0z8iW/Z9c+a3Ze6yHgXVILTmu6yPWDHOXG0YNzlSL5JDFnbrAPt+
 vhg4+TW0FFEla6kJI8og2CubWMaCupGTwf4PbHwE7O6Jv10/RPQnMrFTiFNkwGt/KoB4A51rtmj4
 hQaUgiTKI8HAVwFr+5lr3dmHB/7bScn/hDQwM/Fw0Koji1NkvhBQqKW0tT9Hix9uk4SrIj+9tlFL
 GeXokEG/73Fq5fmxHO+221k2diTA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Gray David <3059305632@qq.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, Xilin Wu <sophon@radxa.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000
Date: Fri, 11 Dec 2026 02:57:00 +0800
X-OQ-MSGID: <20261210185700.56802-1-3059305632@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Qualcomm SC8280XP (Hexagon v68 CDSP, firmware
CDSP.HT.2.6-00722-MAKENA-1 on Huawei MateBook E Go), the CDSP QuRT
kernel (qurt_mapping_create) rejects 32-bit IOVAs in the top 256 MiB
window (>= 0xf0000000), returning AEE_EQURTMEMMAPCREATE (0x8000054d):

adsprpc:CDSP:fastrpc_loader.c: mapping_create failed for addr: 0x2ff800000

Because of_dma_configure() and fastrpc_cb_init() configure a full 32-bit
DMA mask (0xffffffff), iommu-dma allocates top-down starting at
0xff800000, causing every CDSP user PD creation
(FASTRPC_IOCTL_INIT_CREATE) to fail out of the box.

A reserved-memory iommu-addresses region cannot express this constraint
on existing SC8280XP DTBs since the fastrpc node has #size-cells = <0>.

Add an optional dma_limit_cdsp field to struct fastrpc_soc_data and
configure both streaming and coherent DMA masks via
dma_set_mask_and_coherent(dev, 0xefffffff) for SC8280XP CDSP compute
context banks when backed by a translating IOMMU DMA domain
(iommu_is_dma_domain()). Checking iommu_is_dma_domain() avoids failing
dma_direct_supported() when booting with iommu.passthrough=1.

Match SC8280XP via of_machine_is_compatible("qcom,sc8280xp") in
fastrpc_rpmsg_probe() when using default_soc_data so existing SC8280XP
DTBs work without requiring a new DT compatible.

Tested on Huawei MateBook E Go (SC8280XP) with fastrpc_test, ONNX
Runtime QNN HTP v68 inference, and 13x 256 MiB + 12x 16 MiB (3.44 GiB)
simultaneous CDSP mappings spanning IOVAs down to 0x10000000.

Analysis and patch drafting were assisted by AI; all changes were
reviewed and tested on hardware by the author.

Signed-off-by: Gray David <3059305632@qq.com>
---
Changes in v2:
- Only apply the 0xefffffff DMA mask cap when iommu_get_domain_for_dev(dev)
  is a translating DMA domain (iommu_is_dma_domain()), avoiding probe
  failure (-EIO from dma_direct_supported()) under iommu.passthrough=1.
- Correct the commit description to drop the inaccurate "< 0x80000000"
  lower-bound claim: hardware testing on SC8280XP mapped 13x 256 MiB +
  12x 16 MiB (3.44 GiB) simultaneously down to SMMU IOVA 0x10000000 and
  executed CDSP calculator_sum() cleanly on every buffer, confirming only
  the top 256 MiB (>= 0xf0000000) is rejected and reserving [0, 0x80000000)
  is unnecessary (and would waste 2 GiB of usable CDSP IOVA space).
- Link to v1: https://lore.kernel.org/all/tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com/

 drivers/misc/fastrpc.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8..c2b12d5 100644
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
@@ -306,6 +307,7 @@ struct fastrpc_session_ctx {
 };
 
 struct fastrpc_soc_data {
+	u64 dma_limit_cdsp;
 	u32 sid_pos;
 	u32 dma_addr_bits_cdsp;
 	u32 dma_addr_bits_default;
@@ -2465,6 +2467,7 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 {
 	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_session_ctx *sess;
+	struct iommu_domain *domain;
 	struct device *dev = &pdev->dev;
 	unsigned long flags;
 	u32 dma_bits;
@@ -2495,6 +2498,19 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 		dma_bits = cctx->soc_data->dma_addr_bits_cdsp;
 
 	spin_unlock_irqrestore(&cctx->lock, flags);
+	domain = iommu_get_domain_for_dev(dev);
+	if (cctx->domain_id == CDSP_DOMAIN_ID && cctx->soc_data->dma_limit_cdsp &&
+	    domain && iommu_is_dma_domain(domain)) {
+		rc = dma_set_mask_and_coherent(dev,
+					       cctx->soc_data->dma_limit_cdsp);
+		if (rc) {
+			dev_err(dev, "DMA limit %#llx setup failed\n",
+				cctx->soc_data->dma_limit_cdsp);
+			return rc;
+		}
+		return 0;
+	}
+
 	rc = dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
 	if (rc) {
 		dev_err(dev, "%u-bit DMA enable failed\n", dma_bits);
@@ -2627,6 +2643,17 @@ static const struct fastrpc_soc_data kaanapali_soc_data = {
 	.poll_mode_supported = true,
 };
 
+/*
+ * SC8280XP CDSP QuRT (qurt_mapping_create) rejects 32-bit IOVAs in the top
+ * 256 MiB window (>= 0xf0000000) with AEE_EQURTMEMMAPCREATE.
+ */
+static const struct fastrpc_soc_data sc8280xp_soc_data = {
+	.sid_pos = 32,
+	.dma_addr_bits_cdsp = 32,
+	.dma_addr_bits_default = 32,
+	.dma_limit_cdsp = 0xefffffff,
+};
+
 static const struct fastrpc_soc_data default_soc_data = {
 	.sid_pos = 32,
 	.dma_addr_bits_cdsp = 32,
@@ -2730,6 +2757,9 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	unsigned long flags;
 
 	soc_data = device_get_match_data(rdev);
+	if (soc_data == &default_soc_data &&
+	    of_machine_is_compatible("qcom,sc8280xp"))
+		soc_data = &sc8280xp_soc_data;
 
 	err = of_property_read_string(rdev->of_node, "label", &domain);
 	if (err) {
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

