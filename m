Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A50606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 22:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDQ5/p1y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C71F510E1B7;
	Sat, 28 Nov 2026 22:21:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A22E10E1B7
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 22:21:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8813860D26;
 Sat, 28 Nov 2026 22:21:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1795904465;
 b=FnPUYcv+/Qe8IXdXfrupZHlxVfnp86fSikpaLySWFq334C869zftHtPnEEH1wLMeIb0d
 jMZez0olJFQzP4U+9SC0eUqk2DeoQ5cR/q/STThUpEMkVzYdJqZ9b7gxPITbukJfJRLs7
 i3ZHfttqx7XWCxCGCyRWQlYYncwgCNUk7BrwUiyY3rwo5wIf/uG9S2emFNCHevH0z1w89
 DkbiPM1VfgcsSSLyee3UTn2SbvMXzn1bT3WxMELtr+cW935seU/2Ai7ipemhlHxWKSBgF
 qPTZ4g3Vch+jslnuTk1+QdoN2p+BbFFJrAtP34+XyK8so64X46S92EW7DQ2aUOL11NA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1795904465;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=N4qF0WAwbiS8zDFh+kAZ1e7b/GoFEzNOpgTNLBxwxqM=;
 b=webF9N7zYlCDrT+LQ3b+ARKhj/rpDvkUGa+d6d4teIMmmFnBmCmAA+5cAkb3j//DVb87
 uTQryTPzOrgUJk/iS4hc36/ekk2G9X0SUymZFhLpEV86GAz2F0UlV2WfBTbMquAhNMkQA
 bIjwfpRssWFgs5sa2dxKH8JqpsktM/ZmrEL+anafl31LDVeWXC2M1ORxP2IQFwYzU6Hg7
 rknhtJkB6h8ngwENbbEGoM0Ewr3eLpXND86hB/UuIeuDFa7Uw4vGvoIGcteeff3olpBtO
 dh2dEoT4BPmmON1tiv5HXKUFCs7beW5/qHsgsxdjv9X59adOj9DsfBY0qlSrmSOKFcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C0DCC1F000C1;
 Sat, 28 Nov 2026 22:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795904465;
 bh=N4qF0WAwbiS8zDFh+kAZ1e7b/GoFEzNOpgTNLBxwxqM=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=BDQ5/p1yIw9w+lftknqNJPUh/NtDFjtOkVWttaSiZpUjDxroTUxIKx7O98wG79x3O
 v/fXoRNheIIsEjisB+HLIh337gM7txFIx3o20HA9g5ds70Uc2kJG8uGL8f61q1IAHV
 /Pw8LIqwOdO5E95hyrKCLmOOMwleuV3jTiRAMfmWVL/H6u4yXXSMOYUtgwOUCW3jlO
 0TbedJDaQ3c9/M00KA/O4EXsrk+vAYSR+Wyj41BI88wkgackdR7Nab9AJVSSoghnDf
 N6mMcLoB1dFb8zWXpT29cvC8EzgEbipEPZVvLk2N/edaRSMbTxSAmAgy5QI+DjTJL8
 jnMTrvcCYMF0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3D4984E282;
 Sat, 28 Nov 2026 22:21:04 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 22:21:04 +0000
Subject: [PATCH] accel/habanalabs: check for NULL block_device before
 dereferencing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-b4-hldio-null-bdev-v1-1-ee65516c9f1f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAM9TC2sC/yXMTQqDMBBA4avIrDuQCeJPr1K6SMyoIyGWpJGCe
 HdTXX6L93ZIHIUTPKsdIm+SZA0F9KhgmE2YGMUVg1a6IdId2hpn72TFkL1H63jDtjfKWGrrURG
 U8BN5lN81fb1vp2wXHr7/ExzHCRoypWx2AAAA
X-Change-ID: 20261128-b4-hldio-null-bdev-79a0ab174f01
To: Konstantin Sinyuk <ksinyuk@kernel.org>, 
 Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795904463; l=2315;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=IiD7+NHKYLFqU+911O4K7zquFYR81ciRO1thDk2evXo=;
 b=+ODoMgSLxR/lEJihjAF8K2pQdJv1NkLcuYJ4aPjxGYrOKobZEbcKX512mDn5fRJsd4j8aMbGr
 9CGvu/2TiH1ALM1A6+4g/iz2rRPISo/q1Bfpq6Hkj+cpjzX9ZmEdLFD
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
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
Reply-To: takano32@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

In hl_dio_fd_register(), bd->bd_disk is dereferenced right after reading
sb->s_bdev, before bd is checked for NULL. If the file descriptor refers
to a file on a non-block-backed filesystem (such as tmpfs or NFS),
sb->s_bdev is NULL and dereferencing bd->bd_disk triggers a NULL pointer
dereference.

Check bd before dereferencing bd->bd_disk.

Fixes: 8cbacc9a2703 ("accel/habanalabs: add NVMe Direct I/O (HLDIO) infrastructure")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_DRM_ACCEL_HABANALABS=m
and CONFIG_HL_HLDIO=y (make W=1 drivers/accel/habanalabs/common/hldio.o;
0 warnings) and checked with scripts/checkpatch.pl --strict. Checked
against linux-next (next-20261127) and lore.kernel.org for duplicates.
Not runtime-tested on Habanalabs hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/accel/habanalabs/common/hldio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/habanalabs/common/hldio.c b/drivers/accel/habanalabs/common/hldio.c
index c33c817a9..aa3b38be9 100644
--- a/drivers/accel/habanalabs/common/hldio.c
+++ b/drivers/accel/habanalabs/common/hldio.c
@@ -94,8 +94,6 @@ static int hl_dio_fd_register(struct hl_ctx *ctx, int fd, struct hl_dio_fd *f)
 
 	inode = file_inode(f->filp);
 	sb = inode->i_sb;
-	bd = sb->s_bdev;
-	gd = bd->bd_disk;
 
 	if (inode->i_blocks << sb->s_blocksize_bits < i_size_read(inode)) {
 		dev_err(hdev->dev, "sparse files are not currently supported\n");
@@ -103,11 +101,13 @@ static int hl_dio_fd_register(struct hl_ctx *ctx, int fd, struct hl_dio_fd *f)
 		goto fput;
 	}
 
-	if (!bd || !gd) {
+	bd = sb->s_bdev;
+	if (!bd || !bd->bd_disk) {
 		dev_err(hdev->dev, "invalid block device\n");
 		rc = -ENODEV;
 		goto fput;
 	}
+	gd = bd->bd_disk;
 	/* Get the underlying device from the block device */
 	disk_dev = disk_to_dev(gd);
 	if (!dma_pci_p2pdma_supported(disk_dev)) {

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-hldio-null-bdev-79a0ab174f01

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


