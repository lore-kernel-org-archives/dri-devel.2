Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D06606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLTNne6o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 736AA112B62;
	Fri, 11 Dec 2026 06:52:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BEEE112B62
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:52:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0EB9161B72;
 Fri, 11 Dec 2026 06:52:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796971952;
 b=hukPLtJvs6P7TEgzk6VCLWUvp99DfOCHqeRh5ki5/nEAx6YtEMmDSdLbzwByk0q/MSrS
 gB8G/GAFaHgH/dTF9s3nCShBkAkKbs6FRL13yLPeh+777q5umJSX3bzYIwOCJ108wJdVi
 XLHATpksgeaO31nFJWPiGYGkPTl4JPKlTbgX3AGPb3O6JyyPmXLS2rPPiwbxccjUmEwEH
 Uc2n28DFTcMdgeE5BFw+50+w44iEC4ZQv+pwQ7ArkTun54cxJMMSEQv87Ywk4ame/wczv
 DAOTVWXFPZpybxVyWiCSMw1I/BOWsmxxqJKixT2FavlSVzLLZb/51IQXnh/5sFn5Znw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796971952;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=FfKECkCSTUUxNbIAzk1o50uXKHY1US3H06ibyUJmKjk=;
 b=I9yVMxHwKQSLurmgep269C1qWEprvJx7XDGhG9mt1rY4RIUcyE9rgDY46+l0175qc35S
 8FEKmL5dai5OcXf5DjNFEsFKMbEkjdydUKdUW75zUv+oueDLDaWwaDo96Vpi84PvLifM7
 JR1yDMWIF44Y7bxxKURWPf6ILrVXz0EL259Z6tjvpib7/um1d24J7a4wag+tHA6pbIOTi
 a7SOLMKj8h9lgfeny2oZZKr6fHwEMkqOstt/5mCx2sf9xQNaXso0S/WWGRQd00MXEaWr2
 4KGdepVaCSIXa8/bD+ApzDfwvce+/m15lnmFegdGTv7jzpc5n5DUT8WkkExwuTh2jng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 49F011F00A06;
 Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796971952;
 bh=FfKECkCSTUUxNbIAzk1o50uXKHY1US3H06ibyUJmKjk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=JLTNne6ohwSIOdJ1qiqrndi75fbARVCG/NgmCwjD9BhsRO8cHqvmybd1FOjGoaIk3
 ihMbh4wpXog3nunRwYkNPSejGT5ZltpL99yTAjMfejTMLrE7/8YGRFMW2q1SUBD9Ld
 ANaSjD10ianpWJJ6A2tYpOq0kDYoM24yJDGRZNddMX9qQyZAqldSVK0fFEyc08hnbO
 UIN3WmTDFRz5IxHy47Wgof1sae5GxzslEfS71QtXaMjRA1jyHOhFZrFL0wdjoxIoJA
 XNuNQWo0jPkDIrdRDjzkpkbFCGCBoFCTG8nH4m2Y0CAF29O7vWS95NsMC4wcYrFjRv
 9trzXsR+NH01w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D0600525B0;
 Fri, 11 Dec 2026 06:52:31 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 06:49:04 +0000
Subject: [PATCH 6.12.y 1/3] fbdev: bound mode sysfs output to the sysfs buffer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fbdev-612-v1-1-b2142570a17f@certik.com>
References: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
In-Reply-To: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
To: stable@vger.kernel.org
Cc: Helge Deller <deller@gmx.de>, Melbin K Mathew <mlbnkm1@gmail.com>, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971743; l=3314;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=2ENeh6meLno+uxamJ4kkawdsqQJpj2lCxK91pDiG+QU=;
 b=0KpAB7//iDdYAZEBjPX6TqLr+e1bLLxVidVbgIkb+HySuj6dbCHMQmn+1VOKoeOV5BgMQ3T29
 6y451LYuri+C2/aBp2tHBDlgIZIuLPganqu0pWNkYPuy4IQK/eLtgC0
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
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
Reply-To: dickson.wu@certik.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Melbin K Mathew <mlbnkm1@gmail.com>

commit d15d51fb26e830af58f3f21964f1c09c239077ea upstream.

mode_string() uses snprintf() which can return a value larger than the
remaining buffer space. show_modes() accumulates the return value into i
without checking whether i has reached PAGE_SIZE, causing the offset to
advance past the sysfs buffer if the modelist is long enough.

Add a size parameter to mode_string() and use scnprintf() to return
only the bytes actually written. Add an early return when offset
already exceeds the buffer. In show_modes(), stop accumulating once
the buffer is full.

Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Melbin K Mathew <mlbnkm1@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick.

Tested on v6.12.121: x86_64 W=1 build of the touched object, base vs
patched, no new warnings; under QEMU/KVM both kernels return the same
mode list from sysfs. The buffer boundary case was checked in the
source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/video/fbdev/core/fbsysfs.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/video/fbdev/core/fbsysfs.c b/drivers/video/fbdev/core/fbsysfs.c
index 572bf45d9d98..0387f448918d 100644
--- a/drivers/video/fbdev/core/fbsysfs.c
+++ b/drivers/video/fbdev/core/fbsysfs.c
@@ -30,12 +30,15 @@ static int activate(struct fb_info *fb_info, struct fb_var_screeninfo *var)
 	return 0;
 }
 
-static int mode_string(char *buf, unsigned int offset,
+static int mode_string(char *buf, size_t size, unsigned int offset,
 		       const struct fb_videomode *mode)
 {
 	char m = 'U';
 	char v = 'p';
 
+	if (offset >= size)
+		return 0;
+
 	if (mode->flag & FB_MODE_IS_DETAILED)
 		m = 'D';
 	if (mode->flag & FB_MODE_IS_VESA)
@@ -48,7 +51,7 @@ static int mode_string(char *buf, unsigned int offset,
 	if (mode->vmode & FB_VMODE_DOUBLE)
 		v = 'd';
 
-	return snprintf(&buf[offset], PAGE_SIZE - offset, "%c:%dx%d%c-%d\n",
+	return scnprintf(&buf[offset], size - offset, "%c:%dx%d%c-%d\n",
 	                m, mode->xres, mode->yres, v, mode->refresh);
 }
 
@@ -67,7 +70,7 @@ static ssize_t store_mode(struct device *device, struct device_attribute *attr,
 
 	list_for_each_entry(modelist, &fb_info->modelist, list) {
 		mode = &modelist->mode;
-		i = mode_string(mstr, 0, mode);
+		i = mode_string(mstr, sizeof(mstr), 0, mode);
 		if (strncmp(mstr, buf, max(count, i)) == 0) {
 
 			var = fb_info->var;
@@ -89,7 +92,7 @@ static ssize_t show_mode(struct device *device, struct device_attribute *attr,
 	if (!fb_info->mode)
 		return 0;
 
-	return mode_string(buf, 0, fb_info->mode);
+	return mode_string(buf, PAGE_SIZE, 0, fb_info->mode);
 }
 
 static ssize_t store_modes(struct device *device,
@@ -139,7 +142,9 @@ static ssize_t show_modes(struct device *device, struct device_attribute *attr,
 	i = 0;
 	list_for_each_entry(modelist, &fb_info->modelist, list) {
 		mode = &modelist->mode;
-		i += mode_string(buf, i, mode);
+		i += mode_string(buf, PAGE_SIZE, i, mode);
+		if (i >= PAGE_SIZE - 1)
+			break;
 	}
 	return i;
 }

-- 
2.43.0


