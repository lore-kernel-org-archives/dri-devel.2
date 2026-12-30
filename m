Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80AD606A684
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZGW5KYl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E98A310F048;
	Wed, 30 Dec 2026 21:28:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37F3910E83F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:27:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2072D447DE;
 Wed, 30 Dec 2026 21:27:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1141F000DA;
 Wed, 30 Dec 2026 21:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798666042;
 bh=mdLcybusxzmdS8yDS4oCckWCwArY5Npxj8DPFDlXtCM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=JZGW5KYlfpwRFwnNcLGKbXItfPQdAxGmD5939BgqRo3F6/+vS5sEKp2r293Tz4J7B
 U5Yzx2Z+1+IZjB4RpJi3dkX3oJf9PIdufkOwIz1grsV2+twQHlVYvGqeNwcEx2Urdv
 HJ0h3nHcdga2ytz6acZU1WtR2Eoni2ygonV5BKCxPWT7TOIi1JC6SxxxIThHATKpQt
 ABoW3Do4UZygGvduHZsrmDH1exGfC94byiLb6OEhbcesxN1LbLy6ygxriq3zqAkdzx
 FXPsPrl2Iov/VPJOnfZuc2Qwb/DdnhQiigKu2riPWpE1nH+g/sMS/nXGNgRhTPfBAN
 /yk43XUuV3nww==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:31 -0600
Subject: [PATCH v6 20/20] accel: ethosu: Support U85 OFM storage mode none
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-ethosu-fixes-v6-20-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ethos-U85 can suppress OFM writeback with activation storage mode
none. Vela uses this mode for intermediate operations that leave
results in the accumulator.

Validate the OFM precision and dimensions, but skip memory layout and
bounds checks and do not mark an output region. Keep the mode distinct
from chained storage, which uses the region to select a FIFO.

Reported-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://lore.kernel.org/all/CAPsqS2RB-Dejz+L6joynr6DmbXE9nyADOAutwWCsT2hiKedWkg@mail.gmail.com/
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v6:
 - New patch
---
 drivers/accel/ethosu/ethosu_gem.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index 955299d27270..128557f5b747 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -370,6 +370,16 @@ static bool feat_matrix_chained(struct ethosu_device *edev, struct feat_matrix *
 	return !ethosu_is_u65(edev) && storage == 2;
 }
 
+static bool ofm_storage_none(struct ethosu_device *edev, struct feat_matrix *fm)
+{
+	return !ethosu_is_u65(edev) && (fm->precision >> 14) == 3;
+}
+
+static bool ofm_writes_memory(struct ethosu_device *edev, struct feat_matrix *fm)
+{
+	return !feat_matrix_chained(edev, fm) && !ofm_storage_none(edev, fm);
+}
+
 enum feat_matrix_type {
 	FEAT_MATRIX_IFM,
 	FEAT_MATRIX_OFM,
@@ -416,12 +426,15 @@ static int feat_matrix_validate(struct ethosu_device *edev,
 			return -EINVAL;
 		break;
 	case FEAT_MATRIX_OFM:
-		if (!cmd_state_reg_is_set(st, NPU_SET_OFM_REGION) ||
-		    !cmd_state_reg_is_set(st, NPU_SET_OFM_PRECISION) ||
+		if (!cmd_state_reg_is_set(st, NPU_SET_OFM_PRECISION) ||
 		    !cmd_state_reg_is_set(st, NPU_SET_OFM_DEPTH_M1) ||
 		    !cmd_state_reg_is_set(st, NPU_SET_OFM_WIDTH_M1) ||
 		    !cmd_state_reg_is_set(st, NPU_SET_OFM_HEIGHT_M1))
 			return -EINVAL;
+		if (ofm_storage_none(edev, fm))
+			return 0;
+		if (!cmd_state_reg_is_set(st, NPU_SET_OFM_REGION))
+			return -EINVAL;
 		if (feat_matrix_chained(edev, fm))
 			return 0;
 		if (!cmd_state_reg_is_set(st, NPU_SET_OFM_WIDTH0_M1) ||
@@ -603,6 +616,9 @@ static int feat_matrix_size(struct ethosu_device *edev,
 	int ret;
 
 	*max_len = 0;
+	if (type == FEAT_MATRIX_OFM && ofm_storage_none(edev, fm))
+		return feat_matrix_validate(edev, st, fm, type);
+
 	ret = feat_matrix_permute(edev, fm, &x, &y, &c, ofm);
 	if (ret)
 		return ret;
@@ -793,7 +809,7 @@ static int calc_sizes_resize(struct drm_device *ddev,
 	if (ret)
 		return ret;
 
-	if (!feat_matrix_chained(edev, &st->ofm))
+	if (ofm_writes_memory(edev, &st->ofm))
 		info->output_region[st->ofm.region] = true;
 
 	return 0;
@@ -986,7 +1002,7 @@ static int calc_sizes(struct drm_device *ddev,
 	ret = calc_acc_input_size(ddev, info, st);
 	if (ret)
 		return ret;
-	if (!feat_matrix_chained(edev, &st->ofm))
+	if (ofm_writes_memory(edev, &st->ofm))
 		info->output_region[st->ofm.region] = true;
 
 	return 0;
@@ -1037,7 +1053,7 @@ static int calc_sizes_elemwise(struct drm_device *ddev,
 		op, st->ofm.region, st->ofm.base[0], len);
 	if (ret)
 		return ret;
-	if (!feat_matrix_chained(edev, &st->ofm))
+	if (ofm_writes_memory(edev, &st->ofm))
 		info->output_region[st->ofm.region] = true;
 
 	return 0;

-- 
2.53.0

