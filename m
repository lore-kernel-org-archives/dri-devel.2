Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BC4606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:47:12 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED48A10E64E;
	Wed, 16 Dec 2026 06:47:11 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66AC110E34D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:47:08 +0000 (UTC)
X-UUID: 7ea6f48cf91c11f19a56ed5b684f684d-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:1358910a-a00e-492f-b127-93073485c253, IP:0,
 U
 RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
 N:release,TS:-25
X-CID-META: VersionHash:7db8b62, CLOUDID:7aeee04fb6705798170062f738fa2785,
 BulkI
 D:nil,BulkQuantity:0,SF:102|136|850|865|898,TC:nil,Content:0|15|50|99,EDM:
 -3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
 SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7ea6f48cf91c11f19a56ed5b684f684d-20261216
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <yanglinlin@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
 with ESMTP id 832216796; Wed, 16 Dec 2026 14:47:00 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
 Prahlad Valluru <vvalluru@qti.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Linlin Yang <yanglinlin@kylinos.cn>, stable@vger.kernel.org
Subject: [PATCH] drm/bridge: lontium-lt8713sx: fix firmware update error
 handling
Date: Wed, 16 Dec 2026 14:46:45 +0800
Message-Id: <20261216064645.412657-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The size of the firmware file is only checked against the 256K upper
limit. A file smaller than 64K wraps fw->size - SZ_64K around in the
second memcpy() of lt8713sx_prepare_firmware_data(), which copies a
huge amount of data and crashes the kernel. The first memcpy() also
reads out of bounds.

The error paths of lt8713sx_prepare_firmware_data() release the
firmware without clearing lt8713sx->fw, so the error path of
lt8713sx_firmware_update() calls release_firmware() on the dangling
pointer, a use-after-free.

Reject firmware files smaller than 64K and clear lt8713sx->fw when
releasing it on the error path.

Fixes: 4037c6adc1f9 ("drm/bridge: add support for lontium lt8713sx bridge driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/bridge/lontium-lt8713sx.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt8713sx.c b/drivers/gpu/drm/bridge/lontium-lt8713sx.c
index 18696b75bec1..6037bb4b34fe 100644
--- a/drivers/gpu/drm/bridge/lontium-lt8713sx.c
+++ b/drivers/gpu/drm/bridge/lontium-lt8713sx.c
@@ -110,16 +110,22 @@ static int lt8713sx_prepare_firmware_data(struct lt8713sx *lt8713sx)
 
 	dev_dbg(lt8713sx->dev, "Firmware size: %zu bytes\n", lt8713sx->fw->size);
 
+	if (lt8713sx->fw->size < SZ_64K) {
+		dev_err(lt8713sx->dev, "Firmware size too small\n");
+		ret = -EINVAL;
+		goto err_release;
+	}
+
 	if (lt8713sx->fw->size > SZ_256K - 1) {
 		dev_err(lt8713sx->dev, "Firmware size exceeds 256KB limit\n");
-		release_firmware(lt8713sx->fw);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_release;
 	}
 
 	lt8713sx->fw_buffer = kvmalloc(SZ_256K, GFP_KERNEL);
 	if (!lt8713sx->fw_buffer) {
-		release_firmware(lt8713sx->fw);
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto err_release;
 	}
 
 	memset(lt8713sx->fw_buffer, 0xff, SZ_256K);
@@ -149,6 +155,11 @@ static int lt8713sx_prepare_firmware_data(struct lt8713sx *lt8713sx)
 			i, lt8713sx->bank_crc_value[i]);
 	}
 	return 0;
+
+err_release:
+	release_firmware(lt8713sx->fw);
+	lt8713sx->fw = NULL;
+	return ret;
 }
 
 static void lt8713sx_config_parameters(struct lt8713sx *lt8713sx)
-- 
2.25.1

