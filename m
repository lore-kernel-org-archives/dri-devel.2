Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140BE606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bd676l7Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7255B10F032;
	Wed, 30 Dec 2026 21:28:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6D4910EF55
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:27:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5C19861A0D;
 Wed, 30 Dec 2026 21:27:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04131F000DC;
 Wed, 30 Dec 2026 21:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798666037;
 bh=pBTPUfRf4Y0g6l/irPfy36aEmNGZMGQbaf8LqRstOE4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=Bd676l7ZOC/tMXFi40jb1YcRpiXX1aRxgmlN87zCyIdS8/3BmA6rwfBfAgEFBckSZ
 3YsVJKs1RHxq5qaYc2aLyuV8dfbnPhJLa6R8Z61TsHWDuulcn3HglFtvB0KT8DMHwh
 jMnjYtuvDLxU0dHPwFNubmGosgz2qs+YHHUd5Z+jGWnnQGJ/M1iQdp0HvzUurf0hUU
 QPD5jjpFOvhHtDM9X/YT4g4WwbwEVVzwOjK8orTHzPiMedyna2WOpQ4s/iSkQzzZ64
 eJY8FSe+gNuBCbNCFMWnMF2Y6t3+DdWTTlPSH7h+clcasKIiOug54nLdEBkSy2Z+M1
 o5/0fG2xxGB8Q==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:29 -0600
Subject: [PATCH v6 18/20] accel: ethosu: Support IFM upscaling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-ethosu-fixes-v6-18-3251e7b58fc2@kernel.org>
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

Track the IFM upscaling mode while validating command streams and
adjust feature-map bounds for its 2x resampling modes.

Resize and elementwise operations require IFM upscaling mode to be
none. For operations that support upscaling, validate unit kernel
strides and non-chained storage when the operation reads IFM.

Also enforce the pooling-mode restrictions: max/min cannot insert zeros,
and reduce_sum and argmax do not support IFM upscaling. The coordinate
reduction used for bounds checking must not be applied to these
undefined hardware configurations.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v6:
 - Require IFM upscaling mode to be none for elementwise operations
   on U65 and U85, including operations that skip the IFM read.

v5:
 - Reject various invalid modes
 - IFM upscaling is not U85 specific, but supported on U65 too

v4:
 - New patch
---
 drivers/accel/ethosu/ethosu_device.h |  7 ++++++
 drivers/accel/ethosu/ethosu_gem.c    | 49 ++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
index f8066a9cf610..40b7f28ae61d 100644
--- a/drivers/accel/ethosu/ethosu_device.h
+++ b/drivers/accel/ethosu/ethosu_device.h
@@ -93,6 +93,12 @@ struct gen_pool;
 
 #define NPU_CMD_CTRL_CMD1		BIT(14)
 
+enum ethosu_ifm_upscale_mode {
+	NPU_IFM_UPSCALE_NONE,
+	NPU_IFM_UPSCALE_NEAREST,
+	NPU_IFM_UPSCALE_ZEROS,
+};
+
 enum ethosu_cmds {
 	NPU_OP_STOP = 0x0,
 	NPU_OP_CONV = 0x2,
@@ -109,6 +115,7 @@ enum ethosu_cmds {
 	NPU_SET_IFM_PAD_BOTTOM = 0x103,
 	NPU_SET_IFM_DEPTH_M1 = 0x104,
 	NPU_SET_IFM_PRECISION = 0x105,
+	NPU_SET_IFM_UPSCALE = 0x107,
 	NPU_SET_IFM_BROADCAST = 0x108,
 	NPU_SET_IFM_WIDTH0_M1 = 0x10a,
 	NPU_SET_IFM_HEIGHT0_M1 = 0x10b,
diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index 720517aade32..a09480214b7b 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -167,6 +167,7 @@ struct cmd_state {
 	u8 acc_input_precision;
 	bool fast_weights;
 	u8 parallel_mode;
+	u8 ifm_upscale;
 	struct dma_state dma;
 	struct buffer scale[2];
 	struct buffer weight[4];
@@ -401,6 +402,11 @@ static int feat_matrix_validate(struct ethosu_device *edev,
 		if (!cmd_state_reg_is_set(st, NPU_SET_IFM_REGION) ||
 		    !cmd_state_reg_is_set(st, NPU_SET_IFM_PRECISION))
 			return -EINVAL;
+		if (st->ifm_upscale &&
+		    (!cmd_state_reg_is_set(st, NPU_SET_KERNEL_STRIDE) ||
+		     feat_matrix_chained(edev, fm) ||
+		     (st->ifm.stride_kernel & (BIT(0) | BIT(1) | BIT(6) | BIT(9)))))
+			return -EINVAL;
 		if (feat_matrix_chained(edev, fm))
 			return 0;
 		if (!cmd_state_reg_is_set(st, NPU_SET_IFM_WIDTH0_M1) ||
@@ -744,6 +750,11 @@ static int calc_sizes_resize(struct drm_device *ddev,
 	u64 len;
 	int ret;
 
+	if (st->ifm_upscale != NPU_IFM_UPSCALE_NONE ||
+	    feat_matrix_chained(edev, &st->ofm) ||
+	    FIELD_GET(NPU_OFM_TRANSPOSE_MASK, st->ofm.precision))
+		return -EINVAL;
+
 	if (!cmd_state_reg_is_set(st, NPU_SET_OFM_DEPTH_M1) ||
 	    !cmd_state_reg_is_set(st, NPU_SET_KERNEL_WIDTH_M1) ||
 	    !cmd_state_reg_is_set(st, NPU_SET_KERNEL_HEIGHT_M1) ||
@@ -812,6 +823,19 @@ static int weight_streams(struct ethosu_device *edev, struct cmd_state *st,
 	return 0;
 }
 
+static u32 ifm_upscale_coord(u32 coord, u8 mode)
+{
+	switch (mode) {
+	case NPU_IFM_UPSCALE_NONE:
+		return coord;
+	case NPU_IFM_UPSCALE_NEAREST:
+	case NPU_IFM_UPSCALE_ZEROS:
+		return coord / 2;
+	}
+
+	return 0;
+}
+
 static int buffer_size(struct ethosu_validated_cmdstream_info *info,
 		       struct cmd_state *st, struct buffer *buf, s8 region,
 		       u16 region_cmd, u16 base_cmd, u16 length_cmd, bool inactive)
@@ -879,6 +903,8 @@ static int calc_sizes(struct drm_device *ddev,
 
 		if (ifm_height < 0 || ifm_width < 0)
 			return -EINVAL;
+		ifm_height = ifm_upscale_coord(ifm_height, st->ifm_upscale);
+		ifm_width = ifm_upscale_coord(ifm_width, st->ifm_upscale);
 
 		ret = feat_matrix_size(edev, info, st, &st->ifm, FEAT_MATRIX_IFM,
 			       ifm_width, ifm_height, ifm_depth, false,
@@ -980,6 +1006,8 @@ static int calc_sizes_elemwise(struct drm_device *ddev,
 		height = st->ifm.broadcast & 0x1 ? 0 : st->ofm.height[2];
 		width = st->ifm.broadcast & 0x2 ? 0 : st->ofm.width;
 		depth = st->ifm.broadcast & 0x4 ? 0 : st->ofm.depth;
+		height = ifm_upscale_coord(height, st->ifm_upscale);
+		width = ifm_upscale_coord(width, st->ifm_upscale);
 
 		ret = feat_matrix_size(edev, info, st, &st->ifm, FEAT_MATRIX_IFM,
 				       width, height, depth, false, &len);
@@ -1110,6 +1138,19 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 		case NPU_OP_POOL:
 			if (param > (ethosu_is_u65(edev) ? 2 : 7))
 				return -EINVAL;
+			if (st.ifm_upscale) {
+				switch (param) {
+				case 0: /* max */
+				case 5: /* min */
+					if (st.ifm_upscale == NPU_IFM_UPSCALE_ZEROS)
+						return -EINVAL;
+					break;
+				case 2: /* reduce_sum */
+				case 6: /* argmax_x */
+				case 7: /* argmax_y */
+					return -EINVAL;
+				}
+			}
 			use_ifm = param != 0x4;  // pooling mode
 			if (!cmd_state_reg_is_set(&st, NPU_SET_OFM_PRECISION))
 				return -EINVAL;
@@ -1120,6 +1161,9 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 				return ret;
 			break;
 		case NPU_OP_ELEMENTWISE:
+			if (st.ifm_upscale != NPU_IFM_UPSCALE_NONE)
+				return -EINVAL;
+
 			switch (param) {
 			case 0 ... 9:
 				break;
@@ -1216,6 +1260,11 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 				return -EINVAL;
 			st.ifm.precision = param;
 			break;
+		case NPU_SET_IFM_UPSCALE:
+			if (param > NPU_IFM_UPSCALE_ZEROS)
+				return -EINVAL;
+			st.ifm_upscale = param;
+			break;
 		case NPU_SET_IFM_BROADCAST:
 			st.ifm.broadcast = param;
 			break;

-- 
2.53.0

