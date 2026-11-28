Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D69F606A324
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 18:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtmnFfI1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8209710EA3E;
	Sat, 28 Nov 2026 18:20:06 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98E7010E4DF
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 18:19:59 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a3e706b5dfso5732379f8f.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 10:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795889998; x=1796494798; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yMtAp9YhJ+YKKVJQyODy3Jk+vt8QEe9Z2UhqUTHfTDA=;
 b=ZtmnFfI1Ebf1yt+8pM1DZ8y3iLqn8Uz9TzBx4a5Px1UbDIZPoQ6yOh/HaCaKx3ARqB
 PZ5+wvIe7zJPqMHDwSUrWwP/kXahGINid9B032xL4n05dgKtiyAvrk1cR7dC0HTuGe2/
 OkWzMA4lvljYP/OHezog82pJyuW8uhk2DzjxsGQHAg0BPZH2LeK3I584KCH3M/cbU4OQ
 hJudYEjDyyJUqLMGJDMIFt4UO1V8hbbDtw3vD+wmuiYLIwpblf+A4PkhRqVrmiVEaeQG
 3BtoNhQ5XiLczk3puF/Lx1uw1pw6Lv0oZPs2c03Ei6V0YJ39HRPafw6qMpAEf8qF43V7
 68lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795889998; x=1796494798;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yMtAp9YhJ+YKKVJQyODy3Jk+vt8QEe9Z2UhqUTHfTDA=;
 b=aswlHiTL3AaB5elFAPkHCv+5GRHzVjaje/Mv5Pr2nev6EVM+Far25aT5guh0KkAUqD
 h73bw5CXUOPsbTTG2lI38pG9TeI1BZKVQpysv9BXi0DCOh8nsIhdpS5PmBTNKLuSvnfV
 YXaWJ5/2DFjWFZn9N5j66wIxf1xqlbV3zs+KU4WZmwvkMJQdQ6pakoXQGiqNlISj3hsL
 2aaGZhOijO3NxfjqgcDz+ZWdoPax6/mDpWy7R+FrYsGGNvD+iqYDa3u2fwI/Oadft02U
 iDgf2OtyeIgyEKXJL4VjNBd7/SM47bTpVrYJei+DJu+vbZxJJvwErVAihUcku/+wF+1g
 mwYw==
X-Gm-Message-State: APuU4Z8cBfOabIKeZOeBqHROLJkgH3GZQJtS/h/XuI/OcfE9uE24LRpl
 wDYrZ67vxc0ZgPEOmtReLg4jvqib6+Qa4FHxwI9C4pb+5CnbdO29Jh5/
X-Gm-Gg: AZFdTZeLlvCpgKZwoTfKJPLfTjw27XzvSva8eYfZRkppz/EwuqQOxiNK98uTIFGstl7
 bUn052xanP9fsw7F5yaBw6i+Kk/bPd203vwM4ErbYPeRJIhwkSVmqANPiccbNPVRlfRMlsiPHg4
 V8ij86kenAH9t7uR47UretJCgOEU4PYccOHP0CevodFG8fCw0BwnniwH2NSvU1aJfweDmMIboy7
 EqWDu4YCgka57WXOs2DMJmFe60QLjvb5iINitsEiK9oC6Gk7MWPfOCIN25/TJfaiTwVMRBxqIXb
 PLp0rqkuhyP6AgoJXlDuaeiw+Cpog7V33uwqgNNug949a0uNuD6oLH0zhC0C8nZ1Imcl81Vw26M
 sQQd27ErVeaewqPCWXIYmtF/xtQ0rJF0BLoyf/NcUYTScjOuw5i9neig2/yx3UzNgKtOwr4prIn
 povEtIh77RTzj3EvMiopX4O/FgBj6PAh86IrK8TEcxfcANqgNzNWEBlz3xYDjLEXpumwx6MqTZk
 UO4Uf9pBonx0NoZbWhsaYGRn4MsboSXxEd56lSAL+GAjjcwcBauy9PdPGauVKXULlo0f/vtGzIE
 BflVswoL4a7X9g+fB44pIf1FrXC6DsbaQBleJQ==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id
 5b1f17b1804b1-4bb888147b7mr568148415e9.14.1795889997759; 
 Sat, 28 Nov 2026 10:19:57 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.19.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 10:19:57 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/7] drm/vkms: complete the plane color pipeline
Date: Sat, 28 Nov 2026 19:19:38 +0100
Message-Id: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NwQ6CMBAFf4Xs2Rq2xEo98R+GA7QF1gAlLTYaw
 r/bovE4ybx5G3jjyHi4ZRs4E8iTnSPwUwZqaObeMNKRgedcIGLBlB2tswsTsuhyFA1ehIZoL85
 09DpK9/rL/tk+jFrTPBkD+dW693EVMHm/Ki//1YAsZ1pfpUTZlZy3VT81NJ6VnaDe9/0D+e98v
 LAAAAA=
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
Changes in v2:
- Use 64-bit division helpers in the LUT code for 32-bit builds.
- Compute the 3D LUT cell once per pixel.
- Record the colorop states at atomic_check(), before swap_state().
- Only clean up colorops that were actually linked.
- Link to v1: https://patch.msgid.link/20261128-colorop-v1-0-dd79919f822b@gmail.com

---
Oarora Etimis (7):
      drm/vkms: add the colorops of a plane that is being enabled
      drm/vkms: free the colorop whose initialization failed
      drm/vkms: use the colorop states of the state being composed
      drm/vkms: add a programmable 1D LUT colorop
      drm/vkms: add a 3D LUT colorop
      drm/vkms: add a multiplier colorop
      drm/vkms: add KUnit coverage for the 3D LUT and multiplier colorops

 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 194 ++++++++++++++++
 drivers/gpu/drm/vkms/vkms_colorop.c          |  73 +++++-
 drivers/gpu/drm/vkms/vkms_composer.c         | 327 +++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_composer.h         |   5 +
 drivers/gpu/drm/vkms/vkms_crtc.c             |  60 ++++-
 drivers/gpu/drm/vkms/vkms_drv.h              |  61 +++++
 drivers/gpu/drm/vkms/vkms_plane.c            |   2 +
 7 files changed, 669 insertions(+), 53 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261113-colorop-693f016a156d

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

