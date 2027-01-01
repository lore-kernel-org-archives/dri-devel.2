Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B844606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/kn7Sa9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5774B10E0AA;
	Sat,  2 Jan 2027 10:47:59 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CBD310F541
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:21:21 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so2583747f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762879; x=1799367679; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
 b=h/kn7Sa9cHA34MJmS6ZTfoXEdAHxU9zbE+vw/SOmhFGQO1TGzL2PAZhA40//xnJ0Mo
 2tbDatr76FgqjiSyMDzYtSjToI+Q/iSOebpblmDqD+qbi9b8drxV3gd+QdYNGMjOUVT4
 2LUFVzrx1Fkbq7U8JTEFfdA5LdM+S0dr7bO5oE7Ujp8MmYLNOk/qawAKQBIvRp1mHR/M
 fQOvpCG/z4FDdnXADWp4xFKzQalsakf1S12XxP9Mur1X/VdidfHAlCNEMnbTIw0WjVOn
 1ZmG9F98qExxFP5TwbGNiq+dRQJ0bwkDKnlJF6YvMOR24QsWRouAH48RSnpwh66DipSz
 0TuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762879; x=1799367679;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
 b=hnxQypNmHTkrrj91LhPKirArTqTc0co+JYtkqCSZCWEhw3xao8IlS9Jfi/ChbTQgyL
 ordsTpXCyyv/5sDGHs/GLikCP8WqHDrp8Qhaqc7Xn9P4u3yUwTtneQVdIauwrG+f5NVF
 iaTRjpyHG5ruQA4mvIRUxuBUunQyPkJVn5ZagLctyarIrJDSLViAPUE/CZbXS1o/OzEV
 97HmH9CKNrcenxqWkkvQHJqfL+O5m+j1HFW5MlCAUu53s5fbNoRtlBOoVmLc/zvFyNIF
 AZYHh3uPN7pHRgi/6DrmdLbCoin30A0aY3R99jWdhnGP0B1roYK3uJoEJ8Ua+6I8ykH/
 WAmg==
X-Forwarded-Encrypted: i=1;
 AL+hErH830H/HNUYlqeQbttGFk6YdnSBq4cqGan8zKYEXRudSGHxwAvky8gY3tixdGyDEhVAksYNYQdo1pE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGA4mkm7KOqGsCGsHlmvdWJ2z/gCIpcS2iARghxyeRKZ+b9aWjz
 sApHvm/25S/M7CBQJoFaBq+LK+/+vEAV2+hUBlyK8ODBxWSE3w68V293
X-Gm-Gg: AZFdTZf4eJhAqBbusN7CfGjhYdiVCerxqSGVMlPjOQBAGc4uoqD5fUhhWPFNbmd1UYt
 qmLT59tyAtLrZpZmCrshmHYqJqVPKqPiXsa1MFkl9EhV8qRQBN6rAPOedNzP4hG5bn3tDmNMWv+
 pRyWP5QscnLOryiCBRQDlE+l8TH8AmKuDkx/xZjWyf2jcCxsTr3tA0uQanZU4P7P8hSfe3gTiiy
 fn8W++YK1W1loF7jUhuWnT2X/AbT++82EyjIuhJH+LfHw3KkKI/UB51lzAD72pQgrUUCLn7JMWz
 9H4EHLBryhRfpGGknch1eefA7eiyvMxq2RAE9Ya/BVcDZ9hS3eMZL4QNCesMIQNy+1mJ70lJ9+z
 /9Cshg0jU3ciQEvQuZLoJp/zP8FzOLPqX8N0rSYfYbSJyh7hFAZZ80eA+GOMnWWzIDtUmNXFr8v
 aBc+AQlh3wKfX0Ov837PWHc2gSwx1OjyGwX7QiffDrH/CsN5EsQxkRV6E4dCfWD7RAP1PRM9cZ1
 4GoG3lE/uUoZEpZdjgfkIqB6Ll/xOO4HrAYBxQ64v/U4T4KKM/XZWhf8KpIvQnY4gUMwYDidDOp
 i4ckz6VGrZjj/ea1/+rNq52Kgpe2rLgauvAQIji0LmOyXeWqTnpOQ7iEj7cdQ4GhKYMIThtEcih
 G1EC1
X-Received: by 2002:a05:6000:288b:b0:4ef:905a:668a with SMTP id
 ffacd0b85a97d-4effe7c3c2bmr46155123f8f.49.1798762879407; 
 Thu, 31 Dec 2026 16:21:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:21:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/radeon: CS parser bounds fixes
Date: Fri, 01 Jan 2027 03:21:11 +0300
Message-Id: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBTG8VfRubayiZZXkQvbDo606QwpeXfD5
 a+v739BRCaM0GQXMB4UKfgEmWdgp96PKMglgypULVUpBfcOgxeMS7BpO4V1RpdaV1oZA+m2Mg5
 0fsm2+x13M6Pd3g7c9wOqPXtPdAAAAA==
X-Change-ID: 20261231-radeon-reloc-idx-cdb8388582bb
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=1555;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=jGb7yQXdUpCqAy0HWaEkmzP5C6fZpRlYc4yEWrrxivs=;
 b=yNawawxW7s/fPKGHEVthWScn9tmjqcwzVd2zSTVgYz72Q1wL3sh+KK4tEzt72js3GUltawghd
 gd0J/xEn+ZnCqMp0eY11ueahzlfDGvMHZvngKGK5J3WYgQ4gxKRxxTH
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

Two missing bounds checks in the non-VM command stream checking, both
reachable through the render node:

1. Relocation indices are checked against the RELOCS chunk length in
   dwords rather than the number of relocations set up from it, so a
   chunk length that isn't a multiple of 4 gives an index one past the
   relocation array (with length 1, a dereference of ZERO_SIZE_PTR).
2. The r6xx-cayman async DMA parsers patch dwords after the packet
   header without checking that the packet is complete.

Neither overlaps with Zijie Zhao's pending "drm/radeon: Bound the IB
size of non-VM command submissions", which is about the IB size
computation itself.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on hardware, no reproducer was run.

---
Orkun Emin Sarı (2):
      drm/radeon: Bound relocation indices by the number of relocations
      drm/radeon: Check that async DMA packets fit in the IB

 drivers/gpu/drm/radeon/evergreen_cs.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/r600.h         |  1 +
 drivers/gpu/drm/radeon/r600_cs.c      | 31 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c    |  4 ++--
 drivers/gpu/drm/radeon/radeon_uvd.c   |  6 ++----
 drivers/gpu/drm/radeon/radeon_vce.c   |  6 ++----
 6 files changed, 66 insertions(+), 10 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-radeon-reloc-idx-cdb8388582bb

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

