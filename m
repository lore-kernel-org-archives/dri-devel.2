Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45539606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9GCCmcO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7977D10EA44;
	Sat,  2 Jan 2027 10:48:09 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D331D10E913
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:19:18 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so71835865e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762757; x=1799367557; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
 b=V9GCCmcOc4K7gGIQMVf/QKUT6FHpYCDcumgA3UL/kBYBcCbmJFZn2hf0VIiqE4lYPU
 tyf/qdbhcWGryX+P7EcQ7P+N9M1mxROcZ4s5nwjVbrQ0wmIIuZdrCf/vQY3+AFIsPBq9
 /SPSkcdeh/eP+V8zcjO6jhK0nXTPgUJUNkITKssSDs4lBd3EqZghkqPnwBlwLc3uFk7k
 BNFa7CgWhAs8dznG43s1nQhUlP0XLyksk8NdyyOc9q0hGDoq6+h335rCIqvOPD7xaQVR
 n6g/iz0GLKFeo0x3viTafP1+wmbTNltF53kUXqByCK9PHOPNkEcP/gOkyZoNGl+YiwXu
 FuXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762757; x=1799367557;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
 b=uUrfz1onY1gGeHcRkGH9TVP9gUjuLEvDtg87sHk5gto4Fkk59x7okgH+9Qowr3hiT5
 vB+67BzwkywNLcJuUc729Sw1JBfayH13euT8fsi07WCCtkffArfR2TVsH8S9hKTWtfz5
 EaffFyroPBnz0Ont5gq0/ipk00vGxGJgaA7LS4rLcf0X8ZGBWrBKKVSDeNKOOgoxdvUf
 G5fXgRPeOGvOa6y82OWTmOK0nu+ndlyO/pRDRVSKIIGHnakai8LujUdKxUqJONzpzRIc
 JzT7pCOycO5rdP+YVFoRC/3vmR5uYLPmbQLPWM8sOpTxKKiVOiHz3E2b+SM16ay1wdoD
 E/0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFCnMDlNAptMSZETIgfzq1TzwVMJmLBfGWrl17MueiX0NDN5VaZMwspH5oXXv2u9GzfPsdepKbrxDg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFDBEeo1Pcd+jZCol8ppCx+/AsTdcEkDX12iz8Mb//Oo91q/8Pb
 YdzWgoeeZIi3tH3+HVTz+NO0IklEHo2q3TJe8H1kXyUvCACja2PwftVa
X-Gm-Gg: AZFdTZdrZqaKmrvmZAA/iTgqxlbKRV8USAu5ZobNSufMC6EuFlpABjuvFWBcQid8sWn
 p8UfiVRfpsWmFUZnpo1LMuytokb5YxhMcJNeMi479UfLzvx2U9OdUU598182F5CqBus71ErP6+Y
 OV1E1Vun8mLIokTXRrz8KTVn2N6DrX1xrv4796ladqXrC2ewsmezrz8OvDjqj9WXz53ClvQjTl8
 G1SNeILt3yyVz3eNLUBihcJK+M2kBy3lrsaYD4UFj53YIumVvZkf+eV2XHIRpIL//Ctj58dtrAM
 t3BQOQlMF8m03icbsbk5RoQ5AgpokPCiAIHBmEtT/4wXGkkAOLM2HICoel4Q9aIYK2q7MW3nHfR
 T5Bnb0M/yCGScOrsQrRJOcO6rWhfJ5sTDLBO3hfb1diID93eBlps6uOC5GMqQ9sOF6VqziqNs7j
 jt5o8BT3j0e5VHzMZhereeb6P6yZY7r7eWTmHAIx5NoSqxXv92B6oM0VjMjWR1CKFOLmj0uDTUi
 9wn8oq4tfMrJGSYpZ9icLFJ6zDbvLztaT9I9/6vyl/eqdIRa86i5aWhEY6r8csWD7KFFFSPHkf7
 NbXSl3e7ZWPgrqeBUErcCzM4To43oM7W8H2MVDncbQlZDFjB+s2qsU5miA==
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id
 5b1f17b1804b1-4bdcf85c52fmr500969475e9.2.1798762757161; 
 Thu, 31 Dec 2026 16:19:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm999902205e9.6.2026.12.31.16.19.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:19:16 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:10 +0300
Subject: [PATCH] drm/vmwgfx: Check the remaining size before reading a
 command header
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-vmwgfx-cmd-header-v1-1-971d4ec1055a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrB3opFCkVykuzORXR9BKUq0g3
 t3YLr/FezslREOiZ7FTxGrJ3lOGlAVp30wd2EI2uZt7iLsLr+O3azfWMXCPJiCyh4OIqtcKlLs
 5orXt93zVf6fFD9DPNaLjOAGe0h21dQAAAA==
X-Change-ID: 20261231-vmwgfx-cmd-header-be2e11ccbc8e
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762755; l=2854;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=+4Ki9ATZ39XcD93q15v3uvUGhCjRrzzsGG9V2byV5L4=;
 b=u1ZpZf/SOaBoYIzv2BATfaIj1U0Js5v5jgcX2///U+B3K4jjPyVL2dIqeO6ujSlbvQq5Fvsky
 LrN7QUy/RNODtJppHkz4c0uFoMXeW2rz30itzIaRZuXHyNmCirJHiP6
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmw_cmd_check() reads the first u32 of a command, and for 3D commands
the 8-byte SVGA3dCmdHeader, before it knows that many bytes are left in
the batch. The size check only comes after header->size has been read.

Without a command buffer manager (e.g. on a device that lacks
SVGA_CAP_COMMAND_BUFFERS), the batch is copied into the command bounce
buffer, a vmalloc() allocation of cmd_bounce_size bytes. With
command_size equal to cmd_bounce_size (32768 the first time), a batch
whose last command leaves only 4 bytes, e.g. a PRESENT_READBACK with
header.size 32756 followed by one word >= SVGA_3D_CMD_BASE, makes
vmw_cmd_check() read header->size past the end of the allocation, into
the vmalloc guard page. A batch that ends with 1 to 3 bytes reads the
command id itself out of bounds. DRM_IOCTL_VMW_EXECBUF is available on
render nodes, so on such a device any user with access to one can oops
the kernel this way.

Reject the command when fewer than 4 bytes remain, and a 3D command
when fewer than sizeof(SVGA3dCmdHeader) bytes remain.

Fixes: fb1d9738ca05 ("drm/vmwgfx: Add DRM driver for VMware Virtual GPU")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Based on current mainline (f69035c81d). No reproducer was run and I have
no VMware host without command buffer support to test on. Build-tested
with LLVM=1 W=1 on x86_64.

Zack's 06069d6d65 ("drm/vmwgfx: validate command body sizes before parsing")
covers the per-command body sizes; this is the header read in
vmw_cmd_check() itself, which happens before any of those checks.
---
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
index 435425f1ad..8c70263998 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
@@ -3885,11 +3885,20 @@ static int vmw_cmd_check(struct vmw_private *dev_priv,
 	const struct vmw_cmd_entry *entry;
 	bool gb = dev_priv->capabilities & SVGA_CAP_GBOBJECTS;
 
+	if (unlikely(size_remaining < sizeof(uint32_t))) {
+		VMW_DEBUG_USER("Truncated SVGA command.\n");
+		return -EINVAL;
+	}
+
 	cmd_id = ((uint32_t *)buf)[0];
 	/* Handle any none 3D commands */
 	if (unlikely(cmd_id < SVGA_CMD_MAX))
 		return vmw_cmd_check_not_3d(dev_priv, sw_context, buf, size);
 
+	if (unlikely(size_remaining < sizeof(*header))) {
+		VMW_DEBUG_USER("Truncated SVGA3D command header.\n");
+		return -EINVAL;
+	}
 
 	cmd_id = header->id;
 	if (header->size > SVGA_CMD_MAX_DATASIZE) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-vmwgfx-cmd-header-be2e11ccbc8e

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

