Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB28606A321
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNzDceo6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6343610F0CD;
	Fri, 25 Dec 2026 09:33:24 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E50B010E77D
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 19:14:38 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so1341842f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 11:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798053277; x=1798658077; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pOaf4IJVY/+aavTOnVXFZ6T9b7IcgqwIByDkGUfW34E=;
 b=MNzDceo6ZCVY+OQBJhYPpnlR9EGIjlD8Nlljmzn6ZwCxd+Wvy5A9kUcyE0x+EyPc8U
 PkhQarMZ/YE7YdcQmJbcoio+GBu8irXrROUa/8DcCHb4sMlJLHO7fsONqc3EYiwrhyaP
 oceft0FcLAJolAwMhdOpoPbGejTImeq4/q/NwI+jq4eld/D5zLuVYSXsqntVef2ulDft
 jyV/C/gN7CWh6TDRA+MsOBBbe/hIKq4AWrpPM+R8YTaUsTAZuccbiI8JR0qPhLatOdcU
 Gw3i3d+0g0KV5LlNjon+N46Qh9F5noOVlNgFY4js6bN0qK47CnO44wxEa00VEBKcxTcO
 qWkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798053277; x=1798658077;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pOaf4IJVY/+aavTOnVXFZ6T9b7IcgqwIByDkGUfW34E=;
 b=2X4mgW/m18WhAs82U0XvJuu/Xo/5TGMbz50SMZaBqTkDZeXqJd0zgsFCJZw6cxASuh
 PcKIEFOVGcXPZd4In7wqT+UsT8+QTNq6i5E5Sghrjpq9IlYXpo1qKhNMgFqEQZo1JxBN
 OTve9dqsaORwyDIYQazs31591xfCUg3nApiQzdj9/I5TCUwq3P8nQGRzbRqQ6lZEio3u
 GpFLxTav9oVEL5uLmOA1vuiueSDr7Vy/O46fVwtfeQTJbhhsX5nFwGBDk6z2MQCYXKSe
 FhLMrE9tH09fqF/Eg1hY78HOzGn81T+XPCGjwsMcd7P2BFdkqlTtKlCS/e9sZqfkAN2L
 ageg==
X-Forwarded-Encrypted: i=1;
 AL+hErEFvlYLE1XNBqiojNg/XsJ9kRZbUHo5w1VaSa9Lm+Oxo5o0+rAivIcNX1XwXlADvNWZ+NCtajlTbOE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1ZsnzatuRD793Nvcnjsma8srws2ZVRUrZa+z6Hhl4vH9783Vj
 UTbhWd/25aMIXcu2AmezLDsbTYG1iMGrJ++G/KNxH6WGKkFV5Jk/RJ94
X-Gm-Gg: AZFdTZc2d0pEIyKFbzr1+OLPnYc4T2yYeHo25Xr+uN1lml4tXWKoWzpkNc+wqcbiVGO
 0e8/3+SvNg/MfSwB/QZOk28W39p0s4ofgVFgrcPeSA28x+O0SVcBL2/S/71GMSdudmSxo/KDWqL
 ChL18O2Mr36u7c02IbfeJylkDgdk5yhQc8iaUGfBHWdtYlx9fcsDN35ZoOOW34L9wNnI1jceF5H
 Ep2/l1OsBMyV0ZlzVfYCU01Cr0J+pyTJuLFWcOLeHNkRjoxvny4nOVDdha6ULz8MrMb95CzEsPR
 /azasvl1wqyUBh8oFJJS+NjWVk2vMnuWYhEu9MTgSGU/xFSu1L1naOajqkAzZJVmzQWUdLezo3S
 PT5sLV6N1U30wWKXIizrFlHAU7aSVEud2IXtbgjG1+4cFUUaLpUgLb0bXEjU/WXZsGd9JwrUU+J
 m5U7nm/4NdfDJbIk2cpXnOu7GO2c7A9alF+wuTq727y1R92aOLewnHKLvItqkQoRvbUVW7CMLhG
 6EnmL5HLX33lzNKPFyNqrNEQpxlaP3OD9Cn9Hz/CRnWaCt9kRuCqLYEG4EFAqWJfts5Cp4Y/iQ0
 XPo3D+ZpKfZOLLKc4IJzaRzK95SQg5AvXaLY+3IhZwP7L2U4Gl//k16/lB2mJVpXivygzmAe62E
 ql6ywwD9l2NkdeLsNP4GrnadBw2+WpdIbQ/9V7ieQGCMBVWuiNugelLw=
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id
 ffacd0b85a97d-4effbcc8530mr11191278f8f.28.1798053277297; 
 Wed, 23 Dec 2026 11:14:37 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at.
 [217.149.162.234]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635dbsm6921514f8f.22.2026.12.23.11.14.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 11:14:36 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] drm/msm: drop redundant dumb_map_offset assignments
Date: Wed, 23 Dec 2026 20:14:32 +0100
Message-ID: <20261223191432.102729-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DRM core defaults to drm_gem_dumb_map_offset() when

drm_driver.dumb_map_offset is not set. Drop the redundant

assignments in msm_driver and msm_kms_driver.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 3675df277f..526f74a9b9 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -922,7 +922,6 @@ static const struct drm_driver msm_driver = {
 	.open               = msm_open,
 	.postclose          = msm_postclose,
 	.dumb_create        = msm_gem_dumb_create,
-	.dumb_map_offset    = drm_gem_dumb_map_offset,
 	.gem_prime_import   = msm_gem_prime_import,
 	.gem_prime_import_sg_table = msm_gem_prime_import_sg_table,
 #ifdef CONFIG_DEBUG_FS
@@ -945,7 +944,6 @@ static const struct drm_driver msm_kms_driver = {
 	.open               = msm_open,
 	.postclose          = msm_postclose,
 	.dumb_create        = msm_gem_dumb_create,
-	.dumb_map_offset    = drm_gem_dumb_map_offset,
 	.gem_prime_import_sg_table = msm_gem_prime_import_sg_table,
 #ifdef CONFIG_DEBUG_FS
 	.debugfs_init       = msm_debugfs_init,
-- 
2.53.0

