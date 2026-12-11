Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1F1606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K08FISd8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC80B112B21;
	Fri, 11 Dec 2026 06:52:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62FD310EDDA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:52:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4A1C143923;
 Fri, 11 Dec 2026 06:52:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796971953;
 b=KOdvEzmJVD3XAJMY4qjF9fWJGk/y+eJAdKarJXcrbpmFJiCWwORLvYliDOM6+3DKqDL+
 KK4oCRW/KTZ2v5fFbFK3GmuYEMHjMzhNB8waUoAKPA9NJgplHNvDys0vKC0iGBhaZLAK3
 HXZJXkwb2L6S/O+yzP/Ev/CuS78TMS5PsABGAWAG3LbHQEFdqFnHi6WExoMxM4lUOr/g6
 1cs2wGkPUPv6s4VoI/6CsE803kBn8Qm5bBW752XhZB7tC9PM9hZ4UI2Iu5pqEe5ag1bn5
 lIB1DfddVyt1extVCxlDjeSOoG0pY0yfx/LdHpiNhUtuRQ49cI0pDUVYxd6/wKbYshw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796971953;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=8jJiLgvVduqLXu/NmKyiVWbD8oUbW5jqdOzuITLdswc=;
 b=yrHO0lVEAfSFplbsGmb5y5KZ9WAh/Gka0ch6NyT5WhjXnkoCgV0HlYpkQzjmx6xwiJl+
 rgu8zQmq4enOLoOap0qh0wr3sIKqwmGPIoi4lix03st1KIMBxstItirpyztrJjUOdjPLC
 XOFh97WDfhEaD0Dyu7frwVk3nN2JpXjE1l+PpkHZuSK1X5Ul2ptwqdFPeq1mGFpX8OvWc
 auq2D/esqVfUZ1zflwM1yRi0NC+Fyt5BwN0B9IeS/EKutTEZbDCAJSIY1UsFJuIBycd5a
 MMc1r+Wi/XI2I4lTQi+qTqvdkVBFt8b9qUmRg1grkrzZnbSBjhA4Ihj9XO8XS/R5Z+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A6A571F00A10;
 Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796971953;
 bh=8jJiLgvVduqLXu/NmKyiVWbD8oUbW5jqdOzuITLdswc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=K08FISd8ksG6hSM7n3JI7bvKTcQx11lBWtiuDvDz8dzYw0ILcEDpqgdM8QiQgLFvw
 gjlJROymfqbVvsl2q0NPtDNINotO1fAtR6WOim91XtWiEBZAa4r+7gbPbJowwXK4/P
 DYOFHkouyrYEU0QVvjZsMgy2dYIqRhHUoTSDihncwiZFiJiWALBwFfrNh3jf/x8pwk
 OrV3k6NbkOJCWDsk6CroWyRasONd5fK+lRElKVJKO0cC1l3agYhwq56pw0qIEscJHB
 ZroZ/mCCv4M5jKhFM3yiFIQHmi/pxDGyO6YqBfdnqP/rOXbJmxnG4s3BosBl19AL+j
 K5uJPXeX5V3uQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 38915525B5;
 Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 06:49:06 +0000
Subject: [PATCH 6.12.y 3/3] fbdev: serialize mode sysfs access with
 lock_fb_info()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fbdev-612-v1-3-b2142570a17f@certik.com>
References: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
In-Reply-To: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
To: stable@vger.kernel.org
Cc: Helge Deller <deller@gmx.de>, Melbin K Mathew <mlbnkm1@gmail.com>, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971743; l=4577;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=f05h1RaX4wek90K6QNo5O2a8TZbrcHG/2Ze7qUmArEk=;
 b=pXPa2owhLdyf+PwNN2xOvTiBNWkv5QhMZpShRdXBP1/Jva8aT/bmFsZVcLk3lDiH6aitPVW3I
 LWBuZrGPwZ6A1xcrbg8dvHOImNXbG6/C+IqDEFTO74iNWjVWI1qBeOa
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

commit 061db6b7a910b8378f3b2df64f8c0a3ddc6e85f2 upstream.

show_mode(), show_modes(), and store_mode() access fb_info->modelist
and fb_info->mode without holding lock_fb_info(). store_modes() takes
lock_fb_info() while replacing the modelist and freeing the old one.

A concurrent reader or writer can load a pointer to an old modelist
entry before store_modes() frees it, then dereference freed memory or
store a stale freed pointer in fb_info->mode.

Take lock_fb_info() in show_mode(), show_modes(), and store_mode() to
serialize with store_modes(). In show_mode(), copy the mode to the
stack and format after dropping the lock. In store_mode(), split
activate() into a _locked variant to avoid double-locking, and hold
the locks for the modelist walk, mode conversion, activation, and
fb_info->mode assignment together.

Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Melbin K Mathew <mlbnkm1@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
[ adapted to 6.12.y: keep FB_SYSFS_FLAG_ATTR context ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Only context differs: 6.12.y still has the FB_SYSFS_FLAG_ATTR code
next to the changed lines. Uses the formatter from patch 1.

Tested on v6.12.121: x86_64 W=1 build of
drivers/video/fbdev/core/fbsysfs.o, base vs patched, no new warnings;
under QEMU/KVM both kernels select and read back the same VESA mode
through sysfs. Concurrent mode invalidation was checked in the
source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/video/fbdev/core/fbsysfs.c | 46 +++++++++++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/drivers/video/fbdev/core/fbsysfs.c b/drivers/video/fbdev/core/fbsysfs.c
index 0387f448918d..b5c8424c5082 100644
--- a/drivers/video/fbdev/core/fbsysfs.c
+++ b/drivers/video/fbdev/core/fbsysfs.c
@@ -15,19 +15,24 @@
 
 #define FB_SYSFS_FLAG_ATTR 1
 
+static int activate_locked(struct fb_info *fb_info,
+			    struct fb_var_screeninfo *var)
+{
+	var->activate |= FB_ACTIVATE_FORCE;
+	return fb_set_var_from_user(fb_info, var);
+}
+
 static int activate(struct fb_info *fb_info, struct fb_var_screeninfo *var)
 {
 	int err;
 
-	var->activate |= FB_ACTIVATE_FORCE;
 	console_lock();
 	lock_fb_info(fb_info);
-	err = fb_set_var_from_user(fb_info, var);
+	err = activate_locked(fb_info, var);
 	unlock_fb_info(fb_info);
 	console_unlock();
-	if (err)
-		return err;
-	return 0;
+
+	return err;
 }
 
 static int mode_string(char *buf, size_t size, unsigned int offset,
@@ -68,6 +73,9 @@ static ssize_t store_mode(struct device *device, struct device_attribute *attr,
 
 	memset(&var, 0, sizeof(var));
 
+	console_lock();
+	lock_fb_info(fb_info);
+
 	list_for_each_entry(modelist, &fb_info->modelist, list) {
 		mode = &modelist->mode;
 		i = mode_string(mstr, sizeof(mstr), 0, mode);
@@ -75,12 +83,22 @@ static ssize_t store_mode(struct device *device, struct device_attribute *attr,
 
 			var = fb_info->var;
 			fb_videomode_to_var(&var, mode);
-			if ((err = activate(fb_info, &var)))
+			err = activate_locked(fb_info, &var);
+			if (err) {
+				unlock_fb_info(fb_info);
+				console_unlock();
 				return err;
+			}
 			fb_info->mode = mode;
+			unlock_fb_info(fb_info);
+			console_unlock();
 			return count;
 		}
 	}
+
+	unlock_fb_info(fb_info);
+	console_unlock();
+
 	return -EINVAL;
 }
 
@@ -88,11 +106,20 @@ static ssize_t show_mode(struct device *device, struct device_attribute *attr,
 			 char *buf)
 {
 	struct fb_info *fb_info = dev_get_drvdata(device);
+	struct fb_videomode mode;
+	bool have_mode = false;
 
-	if (!fb_info->mode)
+	lock_fb_info(fb_info);
+	if (fb_info->mode) {
+		mode = *fb_info->mode;
+		have_mode = true;
+	}
+	unlock_fb_info(fb_info);
+
+	if (!have_mode)
 		return 0;
 
-	return mode_string(buf, PAGE_SIZE, 0, fb_info->mode);
+	return mode_string(buf, PAGE_SIZE, 0, &mode);
 }
 
 static ssize_t store_modes(struct device *device,
@@ -140,12 +167,15 @@ static ssize_t show_modes(struct device *device, struct device_attribute *attr,
 	const struct fb_videomode *mode;
 
 	i = 0;
+	lock_fb_info(fb_info);
 	list_for_each_entry(modelist, &fb_info->modelist, list) {
 		mode = &modelist->mode;
 		i += mode_string(buf, PAGE_SIZE, i, mode);
 		if (i >= PAGE_SIZE - 1)
 			break;
 	}
+	unlock_fb_info(fb_info);
+
 	return i;
 }
 

-- 
2.43.0


