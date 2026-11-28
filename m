Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339EE606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=YcrihPzs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81D3B10F19F;
	Mon, 30 Nov 2026 15:16:38 +0000 (UTC)
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B40389F49
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 14:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4+
 6KQuyL0E3p3oxhKhM8zgbrpNWedg2mBg7UCQkIATY=; b=YcrihPzs/cw1wf7xiH
 laUXaqrKr7TaghCpoXDECpGJKL7/2kX4ctZmXxrerjaqktfxEcpqUe34kp/8DgPT
 p1/EfG6SEXrno4ADjXDEqSFo5wms15rHgGC+lQLa3+1Mo00JokRrsD+PwTJ0vIzG
 i5dALdKlNYPaSr11awa7+kd4A=
Received: from localhost.localdomain (unknown [])
 by gzsmtp1 (Coremail) with SMTP id PCkvCgDnN9f_3wprDjnOCw--.23165S2;
 Sat, 28 Nov 2026 22:06:57 +0800 (CST)
From: Bilal Hashim <AeeSec@126.com>
To: Rob Herring <robh@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bilal Hashim <AeeSec@126.com>
Subject: [PATCH] accel/ethosu: validate strides, format,
 and overflow in feat_matrix_length()
Date: Sat, 28 Nov 2026 22:06:30 +0800
Message-ID: <20261128140630.1172-1-AeeSec@126.com>
X-Mailer: git-send-email 2.47.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PCkvCgDnN9f_3wprDjnOCw--.23165S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF18GFy8KrWxWryxur43Awb_yoW5Ww1kpr
 W2qFy3Gr1DX3y09wsFyw1DXF18WF1kJr4UKas5A3yruFZaqr1UWFyIk3sxWF1xZrWfC347
 XF4ktrW3Cw1qgaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zitEfwUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrQGVMGsK4AFPmgAA3c
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In ethosu_gem_cmdstream_copy_and_validate(), `cmd_state_init()` fills
`struct cmd_state` with `0xff` so that missing setup commands can be
detected (leaving `s64 stride_x`, `stride_y`, and `stride_c` equal to
`-1`).

However, `feat_matrix_length()` never checks whether `fm->stride_y`,
`fm->stride_x`, or `fm->stride_c` are negative (uninitialized), does not
reject invalid format values `(fm->precision >> 6) & 0x3` greater than 1,
and performs unchecked arithmetic on `addr` and `addr + 1`. If a command
stream omits a stride setup command, multiplying by `-1` shrinks `addr`
below `fm->base[tile]`, underestimating `info->region_size[fm->region]`
and weakening the BO bounds check in `ethosu_ioctl_submit_job()`.

Reject negative strides and unknown formats, and use `check_mul_overflow`
and `check_add_overflow` when computing `addr` and `end = addr + 1`.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -206,7 +206,7 @@ static u64 feat_matrix_length(struct ethosu_device *edev,
 {
 	u32 element_size, storage = ethosu_is_u65(edev) ? 0 : fm->precision >> 14;
 	int tile = 0;
-	u64 addr;
+	u64 addr, off, end;
 
 	if (fm->region < 0)
 		return U64_MAX;
@@ -237,24 +237,43 @@ static u64 feat_matrix_length(struct ethosu_device *edev,
 	default:
 		return U64_MAX;
 	}
-	if (fm->base[tile] == U64_MAX)
+	if (fm->base[tile] == U64_MAX || fm->stride_y < 0)
 		return U64_MAX;
 
-	addr = fm->base[tile] + y * fm->stride_y;
+	if (check_mul_overflow((u64)y, (u64)fm->stride_y, &off) ||
+	    check_add_overflow(fm->base[tile], off, &addr))
+		return U64_MAX;
 
 	switch ((fm->precision >> 6) & 0x3) { // format
 	case 0: //nhwc:
+		if (fm->stride_x < 0)
+			return U64_MAX;
 		element_size = BIT((fm->precision >> (ofm ? 1 : 2)) & 0x3);
-		addr += x * fm->stride_x + c * element_size;
+		if (check_mul_overflow((u64)x, (u64)fm->stride_x, &off) ||
+		    check_add_overflow(addr, off, &addr) ||
+		    check_mul_overflow((u64)c, (u64)element_size, &off) ||
+		    check_add_overflow(addr, off, &addr))
+			return U64_MAX;
 		break;
 	case 1: //nhcwb16:
+		if (fm->stride_c < 0)
+			return U64_MAX;
 		element_size = BIT((fm->precision >> (ofm ? 1 : 2)) & 0x3);
-
-		addr += (c / 16) * fm->stride_c + (16 * x + (c & 0xf)) * element_size;
+		if (check_mul_overflow((u64)(c / 16), (u64)fm->stride_c, &off) ||
+		    check_add_overflow(addr, off, &addr) ||
+		    check_mul_overflow((u64)(16ULL * x + (c & 0xf)),
+				       (u64)element_size, &off) ||
+		    check_add_overflow(addr, off, &addr))
+			return U64_MAX;
 		break;
+	default:
+		return U64_MAX;
 	}
 
-	info->region_size[fm->region] = max(info->region_size[fm->region], addr + 1);
+	if (check_add_overflow(addr, 1ULL, &end))
+		return U64_MAX;
+
+	info->region_size[fm->region] = max(info->region_size[fm->region], end);
 
 	return addr;
 }

