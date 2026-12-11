Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181FD606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSNDcyWY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7144510EDDA;
	Fri, 11 Dec 2026 06:52:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3116F10E825
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:52:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19B62418A8;
 Fri, 11 Dec 2026 06:52:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796971953;
 b=GjsbMa2VZPIryc3OXdUanaX1JpHE986KVcYmWW3uV5zfC+IaPl/sKi2kmIID4Zl27AAu
 MkcGo2RIaelg1aukn7Ln9h0CjcU+uaU+UHr08Q4wxW9YG7u71m8ge/hzbmuovvMvS3Pex
 U9VNS2Kt+sfF5VIv0UzHb40ZCZOsTMaR508Z4OqwHfPGTr4Q9hrnTEzZ59lVQAz855Dyj
 x0T2Aw7ENzS97eEvpr2mLSHFscaKwXGeItSRwcWQdC50NNwzpJLoW57KKo5dkoeJOrKDo
 q3t4p4EW4IOC0ahLPB74R1yVJ+902vkAn95JdEfQKg3ssukH1EQ1zdbnDsJ7hLG9ltA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796971953;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=CbtL8/g8roubCJ+quylrMGxADj6u4JGWuSJuLohMbRs=;
 b=hemA4NizD5xi0gNH2+s1sgb3YDa6T+/YdeB6VDTWSG36hK98DZ6aHXO0TRGuM56Te0cL
 3huHplf/eTyX+oRP+KFAReALGDNGqxha4ymxKlHPK3d2/8yI+HZPbDe8h7ls1kwPHOxYY
 LF6PXw3b5flsxriBet8xUtWgL9+u4Ph2SAxpaCvrqGe5+nFcmkYcD5Azu4qJprCpskTRT
 syVGE8mLI2Prir9VlKfn0ZHyr5PW8++6PHsK1vSBIvHpME35+mpVJ9pHPsgl18qxdUUq+
 IyqtVu5cjDrC+uJn3woz1rvxhvo8xXDIfpFpIWtCA3Ht4/SWqv7/N5GX9TZ4jZiYgTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 79F041F00A07;
 Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796971952;
 bh=CbtL8/g8roubCJ+quylrMGxADj6u4JGWuSJuLohMbRs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=jSNDcyWYsoEp5H9B0OIOQ1w+0xIeNc+p/pMsBNmcLenw+zdvbi59UoX/tUqPZIizJ
 pGAhEg/Tamn6zhJkbWQZC7OnEkrZOg3wN2+aoS45oCPMkeUYo87zKUZnryZkH9TwI/
 EBezvstkM7mwSLtGP/QkHoN0oVKrvqMq3bX44G6LXSEqktCwpRNBR3BMmP1oJkYMdx
 OOdXF1COcyxStmUpStnsmw8s9ce3cYB/AMWXZcedjT2keiyk3xun680xw5lgSpoapf
 k2pXeJPP88sb2/Nw7xH82GSrTlnQg1eR39+joRNicUeQeZMegGC+uogrA77QDC+GuG
 peZij6/W4Ij9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 099A5525B1;
 Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 06:49:05 +0000
Subject: [PATCH 6.12.y 2/3] fbdev: clear fb_info->mode before deleting a
 videomode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fbdev-612-v1-2-b2142570a17f@certik.com>
References: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
In-Reply-To: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
To: stable@vger.kernel.org
Cc: Helge Deller <deller@gmx.de>, Melbin K Mathew <mlbnkm1@gmail.com>, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971743; l=1757;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=08BrUQQFWKEt2riXZC7m5PthXp4dRIBC9vn+UZtEco8=;
 b=wugMtM3YpUtbdqIFSb8sv4EOvF+3p4NQbWY7OWcYg3HKYyH4OAy8zcbK1kIvnOVFjyMrSsK0G
 0qYPUGe0o/pBErMH4WlhjVdOoD28ACZLntj0LiXemVXPNCbThFC0hnD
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

commit 95e647d2a5304a8fd11f1ba3c8502de700650131 upstream.

fb_set_var() can delete a mode from info->modelist when userspace
passes FB_ACTIVATE_INV_MODE through FBIOPUT_VSCREENINFO. The code
checks that the mode being deleted is not the current info->var and
that fbcon is not using it, but it does not check fb_info->mode.

fb_info->mode may still point into the modelist entry being deleted.
If the entry is freed, later mode sysfs reads through show_mode() can
dereference a stale pointer.

Clear fb_info->mode before calling fb_delete_videomode() when it
matches the mode being removed.

Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Melbin K Mathew <mlbnkm1@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick.

Tested on v6.12.121 together with patch 3, see there.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/video/fbdev/core/fbmem.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/core/fbmem.c b/drivers/video/fbdev/core/fbmem.c
index 044a8f327cc2..d7e197fc120e 100644
--- a/drivers/video/fbdev/core/fbmem.c
+++ b/drivers/video/fbdev/core/fbmem.c
@@ -239,8 +239,11 @@ fb_set_var(struct fb_info *info, struct fb_var_screeninfo *var)
 		ret = fb_mode_is_equal(&mode1, &mode2);
 		if (!ret) {
 			ret = fbcon_mode_deleted(info, &mode1);
-			if (!ret)
+			if (!ret) {
+				if (info->mode && fb_mode_is_equal(info->mode, &mode1))
+					info->mode = NULL;
 				fb_delete_videomode(&mode1, &info->modelist);
+			}
 		}
 
 		return ret ? -EINVAL : 0;

-- 
2.43.0


