Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9343E606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+CZ2wX/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF55010E2FB;
	Wed, 16 Dec 2026 22:58:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9440B10EA15
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:58:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D24D46A50;
 Wed, 16 Dec 2026 22:58:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797461894;
 b=PecSVIsF55wU+t8mzSUccvg86mmz0t9U3lNHChGR+RUmafWgcqc9vCHnRDoemS0G+0i9
 XE+66Y3NeNufB4ZO1sXfCIG7KujVes4FzbD1h0wix/oKhwEcNtb8Cdf66tMg8zxM4Ci3G
 SmRcUf71N7ist8LQ5xfwgATV/JExWY5D4xBO0ug/Fjv1ZYbJbfSrNrvJknSr28gyWC4Ol
 rPUVwxjM1RPiZgFQgXKXMHo+Gb5Z5RAZW+X8tD49NDBlUKQXaOIRne0Wn8gIZnAAonKvW
 p/VPqJoJuHxqesOo/FBtmhXAXIvmz00VaWviGsXdcKkUTPKwXwr8htwQXywufXryeqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797461894;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=mvYHRWPwgBIFsBCV1bk+TjCsdfdf9jGsDmnAMdiQmh8=;
 b=h196LWvXWJWqCmbf3DmGPRfRGvkGJoEKjj2lrLIbRcO54PW4hg3fkQDcBH4NIO2+B2ft
 4BrgayaPHz4c6/aXwWrh3dfbfjsMclRfEm+IZ77T6g283oMg10VygcVjzeQAU9Fdp6BWG
 bEJ/Vqi3AR6L7Td6BwzC8FcFc5YSI+x+YR6jS+N01/e1Si15kHly6aJMyn4FUtoAaknlM
 hWzU3bOLSX7kV1HQAao6IJBtzWeIJ9dBem+x2bQI84lRdIUiRUITlMUMQZyxkcb1KOpT1
 lD4xU8ROlSZE25+8rp2sx41dwayYjMD07k3KGRO767OOo2ZArcVJftsUWdHaLBmOoAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B0BA21F00936;
 Wed, 16 Dec 2026 22:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461894;
 bh=mvYHRWPwgBIFsBCV1bk+TjCsdfdf9jGsDmnAMdiQmh8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=A+CZ2wX/eOzXsY0udQ0h1T/q/+qmfZyQvExmtWo8ryZQQybP/hr65WvPTwQhE1WHv
 8xtrF3THkUjNrwzs8CuoibJGODXK5ExxBCjR5dDvd50cg35KffQLsj1B4Y4sl1eFZz
 q+kFEa/JrSXxCFmF4yZC+AFW6y7Xx7HdpXJG4CpMPz1L66IPgouKS+Otb0fEcpha4w
 nb6UZOqzF8myn9l4chViCcFWMHAWaoKBhIiq7ShBj/5ek2+Bg6kKrArEgX78yrhnn1
 6RkCGx8Wb74sKtbo9KCHMdc4AK5ZpMMttLFUp8CUDVw50W53UTAQaFL/y8OIiJRo7c
 7XfgLK1jaIzxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 15E9054962;
 Wed, 16 Dec 2026 22:58:13 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:58:13 -0600
Subject: [PATCH] accel/habanalabs/gaudi: fix ECC indication register
 offsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-kbug-l3165-v1-1-dc6d3506ed93@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIQXI2sC/yXMwQ5EMBCA4VeROW8TU0zCq4hDW4NBkHZtJOLdl
 T1+h/8/IbAXDlAlJ3j+SZB1icBPAm4wS89K2mjQqSbUSGqye6/mDKlQLRpbknFZzgQx2Dx3cry
 zuvk77HZk930OcF03ps76im4AAAA=
X-Change-ID: 20261216-kbug-l3165-d1ab96ac34e6
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Ofir Bitton <obitton@habana.ai>, 
 Dan Carpenter <error27@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797461892; l=1596;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=Ywg2UzmM/vYLRzzaGUC3bn3vW/uuNTMHKTcA50rkC+0=;
 b=Y6CPrYQwbH1puatz9k2zhyMNdjkF+a5iHVCJGTWd2zjyQCDYK813/xNaHAnHhxv49U/hCOjDI
 Q/zAcO88+MdBNKxcJHAzhM8kTwfroHHQVREN+xMIoofVpRbe4AjcfDo
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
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
Reply-To: zzjas98@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

gaudi_extract_ecc_info() adds i * 4 to an address that already includes
the previous offsets, so it reads the indication registers at 0x0, 0x4,
0xc and 0x18 instead of 0x0, 0x4, 0x8 and 0xc. As a result, ECC error
details are lost or attributed to the wrong memory wrapper.

Compute each register address from the unmodified base.

Found by a static analysis tool.

Fixes: fcc6a4e60678 ("habanalabs: Extract ECC information from FW")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Compile-tested only (x86_64 allmodconfig, W=1); not run on hardware.
---
 drivers/accel/habanalabs/gaudi/gaudi.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/accel/habanalabs/gaudi/gaudi.c b/drivers/accel/habanalabs/gaudi/gaudi.c
index 17c69e0a1dad..dbcb139e17aa 100644
--- a/drivers/accel/habanalabs/gaudi/gaudi.c
+++ b/drivers/accel/habanalabs/gaudi/gaudi.c
@@ -6747,8 +6747,7 @@ static int gaudi_extract_ecc_info(struct hl_device *hdev,
 
 	/* Iterate through memory wrappers, a single bit must be set */
 	for (i = 0 ; i < num_mem_regs ; i++) {
-		err_addr += i * 4;
-		err_word = RREG32(err_addr);
+		err_word = RREG32(err_addr + i * 4);
 		if (err_word) {
 			err_bit = __ffs(err_word);
 			*memory_wrapper_idx = err_bit + (32 * i);

---
base-commit: 770ad12e9ec033b4e586f89805bdbc5f934dfc3d
change-id: 20261216-kbug-l3165-d1ab96ac34e6

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


