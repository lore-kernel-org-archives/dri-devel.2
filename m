Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841DE606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpVSSjL5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1CBE10FC1E;
	Tue, 22 Dec 2026 18:49:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDB0810FC28
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1D88160CB8;
 Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797965334;
 b=K7dyN+SatzYAyDlBxF1pzS3I1w5VUvuRR+tA+vHF/NqxAvL4/grlbCSBrUkzMaCwk5Xi
 2FYQ25TaT9C3xHeKJn2xf8QpyUmDHLNTmqVknKR+IRkgWtVT4iI+3qJIlUMAr07COrQPf
 gr3ILB1IndHFR4GACIY5denJ9cao8ls/Tb7oVJ8GjTkKPFfu7wfl42TuaPhhA3C8HvfbE
 WKHMnOUqeBNT40wIACnnXe++NRsxn1z+FVftwPalAxdgchRhvSLe544zvzf80dx2yfzTy
 rf4U+sWSNci9xDrK/rFEqJw/wgjOCT5tRuIUK/4CdJCj9qNMW8EkI58uA6/cTTn1QhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797965334;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=XpLSpnnGwLv3AVa1LDqnr4R74a5jVMamPrRJimYgyd4=;
 b=Z4ram8tOLx6IxXv3fo1axOFC+vH9V/MZNRVVivLdZGxuQ5x6YtrR2M3jNc4/HaTeMqjz
 WMW8X+gs5sH+7aQEmUzq+/IAOp/kXQ0kEcduvRcjgJapU24S80kevQeQBFZPfe915ZltT
 5gtNrvd3SafVc096AqpOlRdoY1AzeCt0oFNiuJ8DNWprnJySEfklzEIHXUUUuXXlWN8s6
 rPifUHEHCqSFbref8GfvEXZDcGH60oi9FdQLLMFpKDHS4htzLEiBEJGiJB61xTwOYZ1FZ
 FzsNLW1HxEIKbdTmknJldtOxPsbgGAJQ0HWGVzVDM8HcrxWoA3m9vt/M+DATy0BV0og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 51DAE1F000DA;
 Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965334;
 bh=XpLSpnnGwLv3AVa1LDqnr4R74a5jVMamPrRJimYgyd4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=UpVSSjL5p7sSIrUiCNPzKgpDHI7CitQxcnfkTKjeQ2tTsZbugMK+LN3p5dvh5GPVk
 cAePzNWu5uFYPkR1m1osVtb9QgPCyTvBRfmbnIbm5+AAPrqH8tUeY8ULmZtep2eE+r
 tyt+blIVnui7K7x4leUX8PGgt3mOtdyFOoLJsOz/kxnsbEd4qjdEbEDamgl4MpLQKq
 5rtS3hqSaH4JyamcKtiYEKXBzvru9k/KB8KcgqSindCoiwAvnj+3O7YiyJanpiMJoj
 Ta/vNNBeyaygDqLSD6J+UjfTap2TaBTG40qhDVFlAmlw0gfzfw2TtQTgPxRzYnI5Bj
 32rscVv4ni7kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D2F8956A51;
 Tue, 22 Dec 2026 18:48:53 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 22 Dec 2026 21:48:50 +0300
Subject: [PATCH 1/4] drm/dp: Reject 10-bit and out-of-range I2C-over-AUX
 addresses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-dp-i2c-10bit-v1-1-f08a46b7f6ee@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797965332; l=1985;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=XdXddmiDLanqGEum6MMRMO+f2/ynr/MivAAo3T1sl08=;
 b=k89BSyzFvqONibs3NdHyExeKnxTYb/Ve+bywpPqudIRy3qiGFB5awdjGF8YkE7iO5u7cf/sU2
 Mg1EDTkSKB/DmskF3x9cjn21Ebz8JPkQQB6XNSYt5JEneQFhxd2WUNd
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

drm_dp_i2c_xfer() copies msgs[i].addr into the I2C-over-AUX request
and ignores I2C_M_TEN, while drm_dp_i2c_functionality() reports
I2C_FUNC_10BIT_ADDR. An I2C-over-AUX request has no way to mark an
address as 10-bit, so a 10-bit access to 0x050 is sent as a plain
access to 0x50, the EDID EEPROM. An address above 0x7f is passed to
the driver's .transfer() hook unchanged. i2c-dev passes the address
and flags of I2C_RDWR messages on unchecked, so userspace can send
both through /dev/i2c-N.

Stop reporting I2C_FUNC_10BIT_ADDR and fail the transfer with -EINVAL
before anything is sent if a message has I2C_M_TEN set or an address
above 0x7f. Nothing in the tree uses such addresses on this adapter.

Fixes: 88759686c702 ("drm/dp: Allow registering AUX channels as I2C busses")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/display/drm_dp_helper.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
index e623ccb4c1d8..e7047cc6c9a1 100644
--- a/drivers/gpu/drm/display/drm_dp_helper.c
+++ b/drivers/gpu/drm/display/drm_dp_helper.c
@@ -1879,8 +1879,7 @@ static u32 drm_dp_i2c_functionality(struct i2c_adapter *adapter)
 {
 	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL |
 	       I2C_FUNC_SMBUS_READ_BLOCK_DATA |
-	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL |
-	       I2C_FUNC_10BIT_ADDR;
+	       I2C_FUNC_SMBUS_BLOCK_PROC_CALL;
 }
 
 static void drm_dp_i2c_msg_write_status_update(struct drm_dp_aux_msg *msg)
@@ -2157,6 +2156,11 @@ static int drm_dp_i2c_xfer(struct i2c_adapter *adapter, struct i2c_msg *msgs,
 	if (aux->powered_down)
 		return -EBUSY;
 
+	for (i = 0; i < num; i++) {
+		if ((msgs[i].flags & I2C_M_TEN) || msgs[i].addr > 0x7f)
+			return -EINVAL;
+	}
+
 	dp_aux_i2c_transfer_size = clamp(dp_aux_i2c_transfer_size, 1, DP_AUX_MAX_PAYLOAD_BYTES);
 
 	memset(&msg, 0, sizeof(msg));

-- 
2.56.1


