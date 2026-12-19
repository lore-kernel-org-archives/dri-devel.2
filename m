Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF303606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=if1t2Qmr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 354AE10E4D5;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E96810E1DB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:20:44 +0000 (UTC)
Received: by mail-pi2-f7.google.com with SMTP id
 41be03b00d2f7-ce1babedddaso1141657a12.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797686444; x=1798291244; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
 b=if1t2Qmr5w+VbnjuSelH9MPsHoseJWRqyiKM9/DZl2G06BLHdEeyXi8m/o4osjzNqi
 sT9mwOIv4mi/lKI2QPuj2gn3ZSpzQtAGiqV5a4VFVmGoYiSPjjP1WF2qi5xNXVQkKyL/
 sqFYhBhWm05bGGQVD2AdHweHmKNN2+z6gJwMePYS3gNkWCo69dtmVLeIcYnMsX4flJTT
 Kb5gj2FFXb+HLVcmv61oQrKfOmHAj38k/rdlE5U0+F/ut3oycdg01OF+vv1QhAaPGOJH
 0Bk3Gkww7BsG3QlHtBFqn6L48I23qcIT5rcvkajf4zeL+fizN5L3kQx2YXz1AjxZnVmQ
 4ObQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797686444; x=1798291244;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
 b=T1S04NYeTixPiI7PF86U+G7F8Blk3TwNEchIaWrm5WnOxSE6oBYKCohdZjyRA6ZJ/7
 F5FCa+oV9qrY+1XvFXP8amALYffaZWZKN2RPDLA+07ub6Vd6zWbQGgQeyEM+vYdlou0X
 IGUEdRzqia4JQ97rZ/vmpqM2VYHahyCPHGhGe1IghTrMnFdLFN1hF2cKgOy4A5aWE74R
 T+z0fjf42EPINvQuGKa9YfdmJoJeDPdMCFyMEt4apFMcRxYCD/wmuseB7ztNowkIPqKW
 CQ/B+MjzSLHztUYvXQvvCvaUg+mCCRD1pTbQVQhwJKjyYqs7LbPjzYmEamRMzP88Jjxf
 fwHg==
X-Forwarded-Encrypted: i=1;
 AL+hErHGonqjFCIq2YZ4QuTLBMRDw0c+6YdnodfIiAS/dcinqJtZ5Mgz6XZhJbrrRBld7u8gSxJeurwi5e4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5HO7iriAyFLkVM8/Z30GoptydTt+E24eb+GMkoSMUM+qc6iMT
 vvNwz7qTEXbW+fjYi71rVDSQ3k/9PSMvnxqbFL9uiX0saK2pdQ+uqy8P
X-Gm-Gg: AZFdTZcu18TutbPlxW8AHD1YObUcYbFk3H9HaHIkXveM2c33oiijgxJdMwazG9hIW+a
 6G07MP6EA3nSYyLtk/Apc9ycQGojX78kAQkLn8hBoHgAtJfoAz3nizPWpvj8Q5DqxeyLiQXsL+7
 7L2LIaMGZUj1j3SeXDbPsnOeS3OyjKiMLLPxOu94bRJ2aufXra2j7G2281MmLSsSoTewx9jEti6
 OXttFxBa5CafPTfX/mRxrGteV0sl9lClrt+dor91C2kBWwDQeSvLMq4MFV9mOOI6+TH0HoaStaK
 z/lC0G6dRbz4mQ/BWSIHXQjOPPYxaI5bZ/0CXlkWtIVMxSN4Mbe242Fs39FqGNds2FdRELCx0Su
 tPSyh91zKgO6a7cwtD73smTeInBDhhys9Yfnj/tuYVYCoWtMHkNpjS9bh34BeE7AETVL22KY2MS
 xylBgb1xq6kxGrnRCOnHTmxDV8gjGoJXjZn/TkriM4md8+lRvrq/lxFhheuZ7iUrvf074Jvq6Oi
 T/0b2cXrINk6CHeFXtewbAqQcIjr+zBRA8COhvQupDXqcJrqjEI756qkcwrI4oQ/8jGDRFShZKH
 3mzIZ8FKGrA8Na6H5CqH9zqiadsHckrEv7S8ZUhe9E0/Oov1CgUCa4wx0Lk=
X-Received: by 2002:a05:6a21:ed0d:b0:42a:36fe:7377 with SMTP id
 adf61e73a8af0-42cd19959c9mr1524007637.27.1797686443941; 
 Sat, 19 Dec 2026 05:20:43 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34aec5sm1540019a12.22.2026.12.19.05.20.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 05:20:43 -0800 (PST)
From: l1za0.sec@gmail.com
To: deller@gmx.de
Cc: zenghongling@kylinos.cn, kees@kernel.org, linux-omap@vger.kernel.org,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Haocheng Yu <l1za0.sec@gmail.com>,
 Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: [PATCH] fbdev: omapfb: account each mmap only once
Date: Sat, 19 Dec 2026 21:20:35 +0800
Message-Id: <20261219132035.2168821-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haocheng Yu <l1za0.sec@gmail.com>

The region is already pinned before vm_iomap_memory(). The second
increment on success is never balanced by VMA close, leaving the region
permanently busy. Remove the duplicate increment.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
--- a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
+++ b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
@@ -1119,9 +1119,6 @@
 	if (r)
 		goto error;
 
-	/* vm_ops.open won't be called for mmap itself. */
-	atomic_inc(&rg->map_count);
-
 	omapfb_put_mem_region(rg);
 
 	return 0;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
