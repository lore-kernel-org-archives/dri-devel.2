Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27AA606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcWS0SvX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F92E10E550;
	Wed, 30 Dec 2026 14:49:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 085A110E550;
 Wed, 30 Dec 2026 14:48:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E54D543A8F;
 Wed, 30 Dec 2026 14:48:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798642137;
 b=X1GattYbJuNJoRem+/lIMpgt9vZdw4XpyUaoxXiH7UUysIUp9WHpxVggFNfC5pCyVp/R
 Dr3Z8PiK8k1IDu5YGPXJvWaRB8D7Jy17qrAlmkzB343SspmiycVIRsE75OmfINb3+MXNd
 PizDgeSDb4+nKr7tKHLgAjKgMX5yRpcYNStY07iqu05uAkc0iVjkiZscPoFmhSOl/xynF
 YNSttEsQ9iVIgSIFnJPUZE/E3pkjzKljAxfTbrNk1a7VHDSce49cYH3yUNoyH2yJoKsQ5
 eW7t7ZqdPo+fs03/MnmbnI4ftFOY+0SIDCjehA0VxOrUGprkix6UvyLOIz2ICWKVpxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798642137;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=/al9N2hq+OyR7JOn13gl+DNhSCuUn6ybXubrJ5MxGMA=;
 b=PCpiTwEiQFZi9OrRFKiKs7fUHvySVK6vtYGctuRssmamydeH2zgZVxLttNKAWTjcJTDp
 gD5EWLfdKgGfyfpjeSdz/WdRc6eqNtwy1v+DkU9yCLvpiq+dYPO5twwYIEHqpYpqjyJkX
 nRVvjsxf56t6VsInSmwVLl8DA/+j+vYCrHnGrBP1a71MpxCCGQ3GqAN1pdaYzuf3Bizc4
 CCYVW/wi6e4VDw/v+/1yUZ9mHoZqB9cBxGf+UHSnIden3VWMdNq8OeJUI5zOdI3TNhL+r
 3umch5DepSPqY0sSUGP8Inxh8Yh+caq3L/rFVpaxuO69KFiPAg4G9De+gq7hDjku2Xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5A4441F000D9;
 Wed, 30 Dec 2026 14:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798642137;
 bh=/al9N2hq+OyR7JOn13gl+DNhSCuUn6ybXubrJ5MxGMA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=mcWS0SvXdmKarnBRGZoDJDYONXgApAUJhnhm9MSGb4zj/6CxYIick1SEHRuN7HVEk
 8kcl3hDVMcUtv9q8N8eWldCp2tDckS6aWU5FfAQC/GuX1KxH2aJut+iPway1loY/Mm
 6/wjs22FCWYKnCE7D6xgh2YgglR74Iv52GSCchztwau1TcU9AUtVSOp0oHyvkHu1ux
 B+NUI0uDqFx+g8lpQxij1KhcE/z0ZEXF5UQRqkg2tJWH42+4usiClEXkgJi9QjXpko
 UZPjwSDwQ0Yy2bRuYB/1zPQUsZNLA78Aqfw25JfKMhUmSaGQ3DCBMGe398ovzvvmfx
 1HjJI883OcIvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DB58A58B5D;
 Wed, 30 Dec 2026 14:48:56 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:48:56 +0200
Subject: [PATCH v2] drm/nouveau: check push buffer range before writing the
 return jump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-p-16-v2-1-f6941c3e053c@akamai.com>
X-B4-Tracking: v=1; b=H4sIANcZNWsC/zWNyw6CMBBFf4XM2hpaoK2s/A/Doi2jjIZHWiQa0
 n+3QFye5NxzVwjoCQPU2QoeFwo0DgnEKQPXmeGBjNrEIHIhuRCaTYxLxl2JhSmrvNIFJHXyeKf
 Pnrk1B4e3faKbt+1mdBTm0X/3n4Vv3j95OZILZ5xZoaVqldJWuqt5md7Q2Y09NDHGH9dTU6irA
 AAA
X-Change-ID: 20261228-p-16-1c4e3a450583
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Francisco Jerez <currojerez@riseup.net>, Ben Skeggs <bskeggs@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798642136; l=2755;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=9iRH2p6bSTRL79GbpHCWi15nxMAum7MuqLHIlv9+aps=;
 b=RkAHfjPImV73jmZxNmdahaTUrfyftSX/fN6Mef1ml4u1zibcEms9vLhmhE41PrKXrLegeRQT9
 7l+VVUphMEjDA56wqwm8thni3eSgwCbM0LE+pNLrJKsdAgVAolEKiu7
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: smorag@akamai.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shahak Morag <smorag@akamai.com>

On chipsets below 0x25 without a GPFIFO channel,
nouveau_gem_ioctl_pushbuf() writes the return jump into the user's push
buffer with nouveau_bo_wr32() at (push[i].offset + push[i].length - 8) / 4.
Offset and length are u64 values from userspace and are never checked
against the size of the buffer object, and nouveau_bo_wr32() does no
bounds check, so the write can land outside the kernel mapping of the
buffer object.

Commit 2fc87d37be1b ("drm/nouveau: fix u32 overflow in pushbuf reloc
bounds check") fixed the bounds check of the relocations in the same
ioctl, but the offset and length of the push entries are still not
checked.

Before emitting anything on this path, reject push entries that are
shorter than the 8 bytes of the return jump, whose offset + length
overflows, or that end beyond the end of the buffer object.

Found with an AI-assisted code review (Claude Code), not reproduced.
The fix and this message were written with AI assistance.
Compile-tested only; not tested on pre-NV25 hardware.

Fixes: a1606a9596e5 ("drm/nouveau: new gem pushbuf interface, bump to 0.0.16")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Changes in v2:
- check that the push itself has room for the return jump, not only the
  buffer object (Sashiko)
- Link to v1: https://patch.msgid.link/20261229-p-16-v1-1-b2867d778b6c@akamai.com
---
 drivers/gpu/drm/nouveau/nouveau_gem.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouveau/nouveau_gem.c
index 51188be57221..4110e7f94e7e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_gem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
@@ -895,6 +895,22 @@ nouveau_gem_ioctl_pushbuf(struct drm_device *dev, void *data,
 			PUSH_DATA(&chan->chan.push, 0);
 		}
 	} else {
+		/* The return jump is written to the last 8 bytes of each push. */
+		for (i = 0; i < req->nr_push; i++) {
+			struct nouveau_bo *nvbo = (void *)(unsigned long)
+				bo[push[i].bo_index].user_priv;
+			u64 end;
+
+			if (unlikely(push[i].length < 8 ||
+				     check_add_overflow(push[i].offset,
+							push[i].length, &end) ||
+				     end > nvbo->bo.base.size)) {
+				NV_PRINTK(err, cli, "push %d outside of bo\n", i);
+				ret = -EINVAL;
+				goto out;
+			}
+		}
+
 		ret = PUSH_WAIT(&chan->chan.push, req->nr_push * (2 + NOUVEAU_DMA_SKIPS));
 		if (ret) {
 			NV_PRINTK(err, cli, "jmp_space: %d\n", ret);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-16-1c4e3a450583

Best regards,
--  
Shahak Morag <smorag@akamai.com>


