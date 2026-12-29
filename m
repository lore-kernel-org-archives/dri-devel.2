Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B17F606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/EkP6Kw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84C1110EBBC;
	Tue, 29 Dec 2026 10:18:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A4FC10EBBC
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:18:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B433941477;
 Tue, 29 Dec 2026 10:18:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798539518;
 b=HXrOQ2SN9Zv5WAJAPOX2bCBu1y6EU+6aSvZJ/kiw6TvNxpVVvzOlenZa29Jkrop6sU+4
 1ASzaUNOOQPAvNKxU9JonG4mlOlQPwFtEE31eXVJDB/2w49+pv4Z54rJ2kxcImdsAGuef
 oTHKQ+Wkvjm5Ep9sKA4tNK/KUvBZvE6YuP+hwXIH7UX4tJR8X85YKFJwp4wcdAVW6z/I1
 Is5OsXHlotxxqY/tjjAg7YG6Ne9PUoWyZLL2Y91EPjnz141H+tqKJn27Kl+Rl5/qK7T6E
 Hm0N7+tVzIbe54jPpwu31AYYgXAm643mZeFCbwmvmwNAyeVIC6AMdr3nVu6p8yhb+1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798539518;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=DHnxpEyVehtLTvpYjpwpWuH4JwhUnqfV+GHSNyJW1Wk=;
 b=G8oTQUkWNYEctlFkehosngb1cj7Yr1Hh/vrsMEvXQpX1IvPIXjMJSYaEc9662Nx6IhE9
 Y4SwzZFcuWdBoWRVXExF90KDDwM46l7psA0UU84mK8UnO6PFSV0LURCFpuZAHxX5dnWjd
 QzO5vC/Jqaz6UgfN7jPshTLoM7WSYvyzlg0m9T0EUxt6hlavE1ReSCXw8NMOYU+QF1+10
 drecqt4gTAfKoeiav2D30Vqdj5aBMYWctRBL5Ydk8yfyoqBqGqL//Yg1LkFTKfXgfge0z
 jUE+LOsnqOsOQYRZgq+9oaSUW1qL/+rNdHDpRhDyFnB3d5iu+KsleIuyt1BYEWW2FOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 284D61F000D9;
 Tue, 29 Dec 2026 10:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798539518;
 bh=DHnxpEyVehtLTvpYjpwpWuH4JwhUnqfV+GHSNyJW1Wk=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=a/EkP6KwfaMw5NBYKTauO8+tusyJWEbXIM3RC3wD7xDtzD0/M7yCMAwGG2dFgn/FI
 VroLjkmVmYwxy/1K69jf1iMO0giAI8K56MzTeiUGI71mt7r63uTO7tLLpbEb/RP5P5
 eoTEV+36e2z+yFi134MqcY++VBrITOajOW65DLEaFviUCq7yz1d5x1N82KPJmwOYk+
 Mqz0iGWox45JyheALYUV7W2o9F232ig9wGrhC4q1bVVgvoPwOcBTVo/CASHsIc0b1+
 OzjTeDYUyHh6nqKCzxSUWORIP3WbBC8G/ai6EB8vGfgGipvKApQrObL2MfmJzHDtsr
 9CxBjpthxBRAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7C19F585F6;
 Tue, 29 Dec 2026 10:18:37 +0000 (UTC)
From: Yash Dodia via B4 Relay <devnull+yashdodia.work.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 15:48:30 +0530
Subject: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPaIM2sC/yXMsQoCMQyA4Vc5MhuwFZRz9lYHHcWhvaY1IlGaK
 MJx727V8f+HbwKlyqSw7Sao9GLlu7Rwiw7GS5BCyKk1+KVfO+97VAuFpWCOlg1Z2FBJjIVu6Fx
 OIaxy7DcJmvColPn9009wGI7Dfgfn/9dnvNJoXxrm+QNKTEI2hwAAAA==
X-Change-ID: 20261229-staging-fbtft-init-sentinel-11fdaa3fb97d
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, Yash Dodia <yashdodia.work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539516; l=1800;
 i=yashdodia.work@gmail.com; s=20261229; h=from:subject:message-id;
 bh=jQ2UazSh5o+xxVaUX/vgYJFyvter1cXJN5o9zg7+C/0=;
 b=/6v1WyJGoZLzCFSXj/dpqSHTKwM33cLhhbKIcUVQFz/a39GjpGAmQwlGJeRK7HAovyXTp5pkI
 TgHer9OH2GaAO8VJEcflO+GcBK0DKxs/QIYkkNkrv60iozD6GzDQPfd
X-Developer-Key: i=yashdodia.work@gmail.com; a=ed25519;
 pk=vnRHepKlVkbf85YE5Ezl7sOt3v1G+La7pLheK41pop8=
X-Endpoint-Received: by B4 Relay for yashdodia.work@gmail.com/20261229 with
 auth_id=2037
X-Original-From: Yash Dodia <yashdodia.work@gmail.com>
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
Reply-To: yashdodia.work@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yash Dodia <yashdodia.work@gmail.com>

fbtft_init_display_from_property() allocates count + 1 elements so
that the pre-increment reads at the end of the init sequence stay in
bounds. Only count elements are filled from the device property, so
the extra sentinel element is uninitialized when it is read into val
after the last command or delay entry.

Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
zero, which is neither a command nor a delay marker, and the loops
terminate on the index check without consuming uninitialized memory.

Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
---
Resend with no code change. Previous mail was mangled by Gmail.
Sending via b4 relay as Andy suggested.

To: Andy Shevchenko <andy@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev
Cc: linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
---
 drivers/staging/fbtft/fbtft-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft-core.c b/drivers/staging/fbtft/fbtft-core.c
index c69ba12d4..d0281168f 100644
--- a/drivers/staging/fbtft/fbtft-core.c
+++ b/drivers/staging/fbtft/fbtft-core.c
@@ -849,7 +849,7 @@ static int fbtft_init_display_from_property(struct fbtft_par *par)
 	if (count == 0)
 		return -EINVAL;
 
-	values = kmalloc_objs(*values, count + 1);
+	values = kzalloc_objs(*values, count + 1);
 	if (!values)
 		return -ENOMEM;
 

---
base-commit: 56a798102047d888d67c291556c659daff140593
change-id: 20261229-staging-fbtft-init-sentinel-11fdaa3fb97d

Best regards,
--  
Yash Dodia <yashdodia.work@gmail.com>


