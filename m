Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6B1606A321
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtRebKu9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13F7310E2F0;
	Sat, 28 Nov 2026 17:15:50 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD55210E064
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:15:43 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so88185825e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 09:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795886142; x=1796490942; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=c7lRhIZ1lucgxxIozXg9UvJgXnzl7rH+vnRSnjlvfRk=;
 b=jtRebKu97fW2QhjCsdByFzLD1IlVyBlGPPEfI+MGtd+1x7rMf3aQPZR0zxHqpSP4nO
 FPKL33g0LsJzS5HTdsAhVu/Va9E8c/iPAG81typXcZXxOJ1hj7HSih9AhFNZfwC+C83G
 x8Hu6JcybS6Hv7coc6W3ZgRYumJMl0hRta3wU37sfazybDMSWo3SG/Tbl9AL/03arpVn
 2NhoCSYiNbs+KBlbrqKBf/RKmLggw7UnwADh5pYG6HTW4yL0dlQNruD+fnq9ojBCLufs
 fdliQlOxmwuM3eZVOLfjD/r0w1yB0r1InNC9POA4dTlbwojTcQaAc7VraYkENgq9FUgm
 QmQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795886142; x=1796490942;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=c7lRhIZ1lucgxxIozXg9UvJgXnzl7rH+vnRSnjlvfRk=;
 b=Y7g5RM5Q+owhjqnkmJdLRD+R6IjQkrUvDzmrC3K1PZ8+jDQzRnZ1qfsUoeep7OvF33
 t6qwC6PkeFsW26pz+BS13fVAOXF7dafDiSil6aUxEyTYh+8E8akXMObz6aqyyR8MTq60
 ACLl9yA5R2KpfXuy5JcTfBYuBPFTsFORUeNWs42OZBlLbKJquHdgiTzx6VmWE06oYRC7
 kHHikD2orS1u8MDoydcE4FP8rac6gdcgYbnp95RJEyW7yULnOCsasWbxl/DML4yUAxvz
 XQAuf6JwyI2GmC9fupxCEYeK29BpNN0z1hNYFxPxxErwiDCtgRccqANROWdrptMKV45F
 fKVw==
X-Gm-Message-State: APuU4Z+amd4v21F0Lrp+BB7NM5H8Iud/4xXbg2HIjHSs/f/iFSp2kTkq
 4sTXAiUFhC8rt7BlHfCg0lCQBLF4YwF/jMz5C1lk+FKb+WZWBeW21E4c
X-Gm-Gg: AZFdTZc54Z+mqPxRbOpWlcd97n5RwZ5DfmYF1v2QIMC/vJlMKnTAliKrKMA8Gph6Dmg
 cyCGfHGvyafzOw6md3JW8DbktN/Jv+xshhAto/9WPa0eHomYq11TU1N7VP9I4qxgPjEpEUscKgV
 VxVI/MmApU225ZQZxR9mcTXcS20NCX6zzLh9maMiZRhS5QOWdG0eM58omy2L3hV22s5QZPAfwKR
 w1QjgA3DoJJxnd8Zlu6hEh+LU9nqF9Qfps8v9QvkfhoCPXWiYx6bd6CwbO9XOUh0rfDy7Gx1V6l
 CgSnnXFk0o29nknsbHTQUrhrX5QHp3qtEWTElBXEjjh31iWA+fQ8FG4dSr1QV53vCd4ZWEedVIw
 aOnGEy6kA+TCTsZeONgpldBsWiSltcK3BIvGbVKmy9ezc/9i4EbMye/GiSYgZ/I4INILBhoMurM
 3ZxiLNTBlr6thseLD60uIWm6ZGzfaDwuvMlyUPnMyL4hiQY0LTgaQ3vNqcO0XRf3ACW8R+muXIe
 9eUDAgKIoJNa1q1ezap0/T07o/quGssCoHYp0dIC1vbDL3MUiuNebo1QWZhwSNLcd9r7X7kCAHc
 UXpaOgy0NW2XycnhXz1fRTLA8NBbEL+tXeMQZA==
X-Received: by 2002:a05:600c:64c9:b0:4bb:679a:86ee with SMTP id
 5b1f17b1804b1-4bb88938dbemr559567025e9.29.1795886141801; 
 Sat, 28 Nov 2026 09:15:41 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm45654229f8f.46.2026.11.28.09.15.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 09:15:40 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/7] drm/vkms: complete the plane color pipeline
Date: Sat, 28 Nov 2026 18:15:18 +0100
Message-Id: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBCF4VfRXNsyNlO8ilywBiNZ7SK1eXeLy
 6/+cwJ4dsIeqiSA41O82DUC0wTM1K4jK+mjIc9yQkStjF2ss5uiUg8ZUosF9RDrzfEg1/dUN7/
 90c1s9ncO9/0ACJT0emsAAAA=
X-Change-ID: 20261113-colorop-693f016a156d
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vkms plane pipeline has a fixed matrix, two 1D curves and two 3x4
matrices. Userspace cannot supply its own LUT, do a 3D lookup, or apply
a gain to the channels.

Patches 1 to 3 fix three bugs in the pipeline plumbing. Patches 4 to 6
add a 1D LUT, a 3D LUT and a multiplier. Patch 7 adds KUnit coverage for
the 3D LUT and the multiplier; the 1D LUT gets its coverage in patch 4.

The color math has KUnit coverage; there is no IGT test for the color
pipeline yet, so the uAPI paths are not exercised end-to-end.

The three new colorops are appended after the existing ones; their order
is unchanged.

---
Oarora Etimis (7):
      drm/vkms: add the colorops of a plane that is being enabled
      drm/vkms: free the colorop whose initialization failed
      drm/vkms: use the colorop states of the state being composed
      drm/vkms: add a programmable 1D LUT colorop
      drm/vkms: add a 3D LUT colorop
      drm/vkms: add a multiplier colorop
      drm/vkms: add KUnit coverage for the 3D LUT and multiplier colorops

 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 194 +++++++++++++++++
 drivers/gpu/drm/vkms/vkms_colorop.c          |  61 +++++-
 drivers/gpu/drm/vkms/vkms_composer.c         | 314 +++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_composer.h         |   5 +
 drivers/gpu/drm/vkms/vkms_crtc.c             |  59 ++++-
 drivers/gpu/drm/vkms/vkms_drv.h              |  61 ++++++
 drivers/gpu/drm/vkms/vkms_plane.c            |   2 +
 7 files changed, 646 insertions(+), 50 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261113-colorop-693f016a156d

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

