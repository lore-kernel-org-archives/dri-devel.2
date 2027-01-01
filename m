Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83927606A684
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuhkI8lt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E985310E1BE;
	Fri,  1 Jan 2027 14:42:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D543C10E1BE
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 14:42:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A388160CB5;
 Fri,  1 Jan 2027 14:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA29F1F000C4;
 Fri,  1 Jan 2027 14:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798814546;
 bh=yf62B27mTkg3VjSKdysskLVm/FD2L0vOgkVguTIMLrY=;
 h=From:To:Cc:Subject:Date;
 b=EuhkI8lt0VHxfoIun+QvzaDJ8aqVbavkWYB7CaFgNaVSlJRlWOs86QNtCsdskjmCc
 BaY+J64DRQEzh+G7BAI/yQRMQ5b41HVdqLxywDa6WKuDUSRmYiCBlOC0SBLVJ4scqp
 jmhTCKPB9hLMSfJ9qyTXOiG15/I+xhRVbEBQLa/6tmpTvnICJTebtEhl0rijhIsGRv
 FQp1djz6mWLcgk+LiefU4moD70u8WA97NaAafFtlAYwNFFh6roNQRkhbpSj5bnqf63
 fgIaKBR0fYPi4jUjqOx68HwCEXnIH1B6uUsMxnhgvBd/K0lNAioy6fPnPC3PXqcysx
 Q7BJm6PtNFTmQ==
From: Thorsten Blum <blum@kernel.org>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: Thorsten Blum <blum@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org
Subject: [PATCH] backlight: Use swap() in bl_power_store()
Date: Fri,  1 Jan 2027 15:41:28 +0100
Message-ID: <20270101144126.85287-3-blum@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1465; i=blum@kernel.org;
 h=from:subject; bh=ADr0A4mn9lzUr2jU7k6dNypSyQWexuLFw3xwyFaljFg=;
 b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnmu8US2OJvXjYK8johHuck8lR9apGYhURVz2sW1kULb
 m9Zz7K5o5SFQYyLQVZMkeXBrB8zfEtrKjeZROyEmcPKBDKEgYtTACaSYcHIcM3MQLpOkWlPXvAu
 FhvuP2eiHHgkOp1q/s/c0Wj69I3hHEaG/x8eJZbt/lEj5i36nu97eMmBbr4vskxvPlw1zFSrTfH
 mAAA=
X-Developer-Key: i=blum@kernel.org; a=openpgp;
 fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Swap the requested power with bd->props.power and swap it back if
backlight_update_status() fails. Drop the now-unused old_power variable.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/video/backlight/backlight.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/video/backlight/backlight.c b/drivers/video/backlight/backlight.c
index fc9bb303e8c5..ed0ff23fa99e 100644
--- a/drivers/video/backlight/backlight.c
+++ b/drivers/video/backlight/backlight.c
@@ -8,6 +8,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/device.h>
@@ -147,7 +148,7 @@ static ssize_t bl_power_store(struct device *dev, struct device_attribute *attr,
 {
 	int rc;
 	struct backlight_device *bd = to_backlight_device(dev);
-	unsigned long power, old_power;
+	unsigned long power;
 
 	rc = kstrtoul(buf, 0, &power);
 	if (rc)
@@ -158,11 +159,10 @@ static ssize_t bl_power_store(struct device *dev, struct device_attribute *attr,
 	if (bd->ops) {
 		pr_debug("set power to %lu\n", power);
 		if (bd->props.power != power) {
-			old_power = bd->props.power;
-			bd->props.power = power;
+			swap(bd->props.power, power);
 			rc = backlight_update_status(bd);
 			if (rc)
-				bd->props.power = old_power;
+				swap(bd->props.power, power);
 			else
 				rc = count;
 		} else {
