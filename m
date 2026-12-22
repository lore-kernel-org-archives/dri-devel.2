Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75084606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCA58vX6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96D0310FC28;
	Tue, 22 Dec 2026 18:49:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C9ED10FC1D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3493B45199;
 Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797965335;
 b=NRe3V8ZCYyOOMlJ/ZaEJcWLhnPlfMD1XvOzs2mFPB48PGQRd32FI7vQ3sRHtbZRscsNk
 fRNLAx6QvWgYv95ZQZsq6Uk2A18zTds4du/RGGL3DXDHXMBxdvjihZ0fcx1pmWG40uo7k
 nvioc5/FrSStPj5HHabT91sKk27vE+NlUcduJKH/LCXxoYK/ayH5rGMAI55PRqKJwOiBW
 uICCkkuncxfBpX12192NqbZwl8oJGVXZ1laFE+tg5Moog4dHZXcuNZ6txqEDPk44ZedBr
 83xgDLsU8chQL5xwBK+ioLdGBfkEJ0pYhzX6EjX1h4bWZijTJRh2A+SplkIwzX+N2WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797965335;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=KC2LZo6K91WfNBsAMoX9nKIrdf6mPsf7aHjAGlRgSs8=;
 b=O37GR+QLrFb7Uu8bAZncaWaX1Ep3N3aVF04Lg7OWS3WEw6PEnsHjUh0YgJGrTrpX9tA8
 GOf/xw+IypxlpbRelLe6WVjSgU4Xu4D36aabK4vHIlVVXyJUNfkdA576qXOPAixevBPYt
 OISJhII5AqKp9WlyJMVElTZ8mCHvN3OuwZIur70SftzrGBnBqaYWWk1C0/x34Rqbc+0iY
 FqvyFSBNIkbj1ZdngcqA14fHquQgBVCUT118y5CFD7oB4HT+4uMPH+ZsllepNTwPp1zim
 js7OglKlIWO/eO+ghKLNuRJysp63r7OA4tB3aDpact+4HEK8aU9BqOkpDXoxLdNTfhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8BFFA1F000DB;
 Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965335;
 bh=KC2LZo6K91WfNBsAMoX9nKIrdf6mPsf7aHjAGlRgSs8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FCA58vX6MCa12uW7lfg7jBUVpBw9ubngIgBcEa7ZFz0RwJDSEdh/1Jbp56lH0DiAD
 xDV5Ay+dWfo1a10I6q3bMuKcyHuxKYN8SDSC04R5b24+pYRe5IdECoGYp1w9ZJamqe
 P+UBINmgSQ4m2uPc0w8q9I84smiCrJ8QRIu7opPQt/YqvI6Xze5ZAN52cnzUU8m1lL
 Tq5aoVIP2T1WR5bw9X50s+RiJIKMVTTRc2K26D6ypeM7annjCR0W99rGoPkqBBfC2I
 pu5j3FuuIupyk6eGCl4uZzOwuYl0GBHSYjD4fspjGNWzdgvQZRHIEwOEJfxPApCF+X
 GF17wGT+2aD1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 18F9856A6C;
 Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 22 Dec 2026 21:48:51 +0300
Subject: [PATCH 2/4] drm/dp_mst: Reject 10-bit and out-of-range I2C addresses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-dp-i2c-10bit-v1-2-f08a46b7f6ee@protonmail.com>
References: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
In-Reply-To: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Thierry Reding <treding@nvidia.com>, 
 Alex Deucher <alexander.deucher@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797965332; l=1781;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=Qo/nvS5UYTZl2JJWeQPCDpKXjdMk3F+kJIMmgep01r4=;
 b=rI3Mz/rHTCglne/fOTibkmuQiD0Eu2ryN5IAIOjfiZLy3snZJ0mtdiypiE6+kfZ+7z6868nKO
 K1GUf2iCqVJC8/V08ez/SYMnDEwroGXmodhGSzMNeZBkbw8LzQZJckh
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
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
Reply-To: erenozen@protonmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eren Özen <erenozen@protonmail.com>

drm_dp_mst_i2c_functionality() reports I2C_FUNC_10BIT_ADDR, but
drm_dp_mst_i2c_xfer() ignores I2C_M_TEN and the sideband message
encoder keeps only the low 7 bits of the address. A 10-bit access to
0x050 and an access to 0x150 both end up at 0x50 on the remote I2C bus.

Stop reporting I2C_FUNC_10BIT_ADDR and fail the transfer with -EINVAL
before anything is sent if a message has I2C_M_TEN set or an address
above 0x7f.

Fixes: ad7f8a1f9ced ("drm/helper: add Displayport multi-stream helper (v0.6)")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/display/drm_dp_mst_topology.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_dp_mst_topology.c b/drivers/gpu/drm/display/drm_dp_mst_topology.c
index 7ce9e212770a..9f5bfbf749a7 100644
--- a/drivers/gpu/drm/display/drm_dp_mst_topology.c
+++ b/drivers/gpu/drm/display/drm_dp_mst_topology.c
@@ -5941,7 +5941,12 @@ static int drm_dp_mst_i2c_xfer(struct i2c_adapter *adapter,
 		container_of(aux, struct drm_dp_mst_port, aux);
 	struct drm_dp_mst_branch *mstb;
 	struct drm_dp_mst_topology_mgr *mgr = port->mgr;
-	int ret;
+	int i, ret;
+
+	for (i = 0; i < num; i++) {
+		if ((msgs[i].flags & I2C_M_TEN) || msgs[i].addr > 0x7f)
+			return -EINVAL;
+	}
 
 	mstb = drm_dp_mst_topology_get_mstb_validated(mgr, port->parent);
 	if (!mstb)
@@ -5964,8 +5969,7 @@ static u32 drm_dp_mst_i2c_functionality(struct i2c_adapter *adapter)
 {
 	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL |
 	       I2C_FUNC_SMBUS_READ_BLOCK_DATA |
-	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL |
-	       I2C_FUNC_10BIT_ADDR;
+	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL;
 }
 
 static const struct i2c_algorithm drm_dp_mst_i2c_algo = {

-- 
2.56.1


