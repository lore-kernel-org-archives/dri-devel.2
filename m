Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D0E606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIPKWEYr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3ECA510EACA;
	Sat,  2 Jan 2027 10:50:09 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D374810E940
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:19:46 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so7263273f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762785; x=1799367585; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
 b=UIPKWEYrrA/wLvX1I9k6vgINpq/x56HxEu4CdOuUAoA+SI3nIwgUKHUgi8r5BTjpKR
 E0pqcx3teYB1qH/xJhRXpOHUNeVxXUQLAh3YCsFjOq1kzO7+liJ9KV3UbaM0HV3xAqoP
 paTNhgVUvXbwRQPeUr2Mv7bjMPIIXNFUPxf0Ms7dHQQ/Wr+H/VhjXR85r3J/SXQDPAsv
 Wzzzf+1Nm+0IzBZBKo477RFxU4Ddeqcfh2U+XM9Rq1694Ix3x9mNB3Tr1KMnpAc0rPdj
 nzV3EZEbrVuVF5A6IJYsOnVHOy/6xQR9+n98fZ+EtlrsWwwuJuWE7KP2Gj2sXloXGnpc
 2JdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762785; x=1799367585;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
 b=JDD4g+lMLE3oBjyzx7MKTkuRxxXtrP1zQVYbgEdzKW73GIiq6sSZKkcptuNTNiLKWK
 5enZ/54Z+7vz++d35btmdl0rLJ39Zjfew567Q2WpM4skNYWgDIaUVLOf8s05JQKA2xyv
 0lG5foFPpqIJvKZR2SsQKBrwqOvxknk9hLZoTTXN8Ig+K7NnLfGMuLdKfii/0cYzWtMN
 tQ4r/AmRpDK0nigqbUkBtf4no8f08Bkx9BwnLWoymQLV2qhDQMxFJmsTbvRO2M9kgd81
 L9n0RZaGZ8CpkjyicY7S21vGjqj7R9M3v4aZODTK167JyPaHV/XymIy7MXR95YTjSFKJ
 cz2w==
X-Forwarded-Encrypted: i=1;
 AL+hErFumoq8cwKKo+SxqeJFS2/56CjLexnUZUkFNIa9dO6CPCNoXXETTnrnFxeFp842Y0GmEO/EK27R6k4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkGOqmJtkAZIMqDZRr6hH9Cv2jnHTjg7YvzS6KT5wwQzFquZMt
 G+8znCvyq3S4iLHAJY0H5NBJWDRz6wBM83IcCWN6eVhgzawtaU47H5OT
X-Gm-Gg: AZFdTZe9VOwjJtovmYWMVD64hXYURS89UB3bBP86Qe/WA/5vPxoZbBcgBIR8GAl0vbA
 n1mM9K+uqQJ1OfVrr2rtKE0nerIA6e0KHT12igY18Wr/Q/E8EsLK09C6uU5bfCMwYQEvzYs+b88
 lWJESb/4R6frwYSxqLx6SJBOp0j+61OLT+j4VvFmuPXD/oNtmfGau+cp9aVNd4oazc4vw1Hs8Tr
 Ni10c6IOETxQtaYhcR0IH4S2py7wJAnFiUrA6lgDM/FPQZDmqleibX/x4VdnUtMShF0C7O9gbVd
 tnnKtCWD9g5fIwipOGm4SIxK/cIKhRRlbYDDe2veLi+uqhkHXVd//I96zSzPSQkIZhyNu5W322R
 tMPHTfq9y/2QlXRA4x8Ra+T+vnbcejuEyBZpoboBq5JGVRXKFMjvH64DzRnM+A6C/BVV0j7i2/E
 M6nlT6Mva9BbXUwOGD1d9f8loEU/gK3ex5kK43RQf4Tmj0ggWZSI55/P38wjttUFsHx67TNQ54B
 v8/TN8SNm1N9jh8Bl/AGIxNTGzXgzeWAYNnpiv10VroO0rPokto56BdwWtGq+y4FhF0RpLQm/T2
 ZD5GikOqMglJ/iEqvhcTmMxytb0cG6vkWwVMX9gFvgooNOPwvKRhiNXtbA==
X-Received: by 2002:a05:600c:4f50:b0:4bd:93ff:caad with SMTP id
 5b1f17b1804b1-4bdcf8f01b0mr448516405e9.33.1798762785188; 
 Thu, 31 Dec 2026 16:19:45 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm58929030f8f.41.2026.12.31.16.19.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:19:44 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/imagination: Free list size and address checks
Date: Fri, 01 Jan 2027 03:19:37 +0300
Message-Id: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDvQpKKhV5Eu1Ex0SlGZiVYQ7
 27U5Vv8v4GSMCm8sw2EFlYehwTzyKDt66EjZJ8M9mkLY18Gp0UwCBH+WCN2Mv7Rl3npcutdcA2
 kcBIKvF7T6nNb5+ZLbTxPsO8H7TeZQXYAAAA=
X-Change-ID: 20261231-pvr-free-list-grow-d747842d8f8b
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762783; l=1668;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=S4zyVC9k1EvPIV6ASRGZTGUzv0h6xpnKFCKl5um7RGk=;
 b=0u/tM7k0lTyldOr5VffybgNjPdnIT6ydPM2qdfhT0KpAo7EUv36BewNFPzukhga577d7IrlLJ
 wgvxX3dxd/7Dxy65myh2zyQqkFqvO5QKkeWEIzVybXsuEco0AGCvsJt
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two checks around the free list memory.

Patch 1: the create ioctl accepts grow sizes that don't fit in the
remaining space, so the first firmware grow request can make the kernel
write outside the free list buffer. The only thing I couldn't check is
whether the firmware refuses to request such a grow on its own.

Patch 2: the free list address is checked against the mapping that
contains it rather than the mapping that starts there.

A related issue I did not address: the free list keeps a reference to
the object, but nothing stops userspace from unmapping
free_list_gpu_addr afterwards and mapping a CPU-accessible buffer at the
same address, as far as I can see (pvr_ioctl_vm_unmap() and
pvr_vm_unmap() don't look at free lists). The firmware would then read
the free list from that buffer. Fixing that needs a decision on how a
mapping used by a free list should be protected, e.g. refusing to unmap
PM_FW_PROTECT mappings while a free list refers to them, so I'm only
reporting it here.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
arm64. Not tested on hardware.

---
Orkun Emin Sarı (2):
      drm/imagination: Don't grow a free list past its maximum size
      drm/imagination: Require the free list address to be the start of its mapping

 drivers/gpu/drm/imagination/pvr_free_list.c | 20 +++++++++++++++++++-
 drivers/gpu/drm/imagination/pvr_vm.c        |  2 +-
 2 files changed, 20 insertions(+), 2 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-pvr-free-list-grow-d747842d8f8b

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

