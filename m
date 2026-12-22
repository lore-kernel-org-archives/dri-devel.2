Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E0606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZgLfopC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B12E110FC0D;
	Tue, 22 Dec 2026 18:49:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E020910FBFF
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AA1BA403AA;
 Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797965334;
 b=dG8FaJ2xEoFnn/pRhpQ7V7Q6AhSTvJ22vzVCOKzTibkcQxvzyH3ku4nyJHvsfhhmhHZZ
 bzkNE0yz2FCeFxO95VbbqiQChYKM6P1sut9vtbVe1FhJjsEAiqW0/OTD8QTwnB6KRGQEE
 Avf1EXg3KqQlbLYepYyrxoJeWFJRbl9LuWaMQi4ZeGBgvhmCIwGuZ0Q/9L45Gop8yThsR
 Scz+J1rAfK9+K2uDRsCjvxjxruXL43JMAzoA7FQhghcf7kEJX9ASedtdf3yoRMfdnxSBN
 FhqiF7TlDqCqbEOFZxV4ylww7fhb2J8N/B9W+jxHulOrYOdaSfYiJhVWnAJGvLo4NfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797965334;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=WrR0QBZMpfjdx0ERYsCTKtCuMlsr4QjrvBW+Au+WQIw=;
 b=QdmvRHOVWeSnS5km1hpvfw137CJSGG2nXiaQILafkv6x8qMLT24/hfUzGpri2H81Vpe5
 SJpsCxqlzwYJYVqrJJ3oiXyuY5QscLvifjLRHrTeJhTFBf6zux9+Tb9/opUsi26ZAmuMx
 aHj3OaxAKzM3vyZz35dIGUfuCYRVcBBq5FJqnJgMI5Yx+aXzaJkLI5wObNvNCoQiEROZ1
 oI8cKaHKZZrWfZatMKhMtkZfMHVTaTpQKPoJVb4XzTrrmdGjfu6b3f5jTG4M6sNNIAhr5
 hkfyPPfwgUHSQiAOkzZ0JBp0YeKfJ5Q1IYvOFzVcJ4Jc0AQD56UNVdgyHHOg6zmRalA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0C0DA1F000D9;
 Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965334;
 bh=WrR0QBZMpfjdx0ERYsCTKtCuMlsr4QjrvBW+Au+WQIw=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=eZgLfopCw4xHubbnVE4L+mLCOvmpKg+LdFhLT4CK/8ff/jA3XE8DFSLtUA2UOrt5u
 G/BqIBAJV9nx7DR1FpdGY9SZ89FwFlYL0sppds+uhFmFChOmrwZ+urM5If2H4bji98
 Iiq0rUUgMYo91rVEqs+QdfK1wjqshX7vmjUyBY4Ok83xzdGDoF/xO+xcv+IxpGlK6w
 UaNZtU3zDpLgV5pNpx+Zu1gUeL1JO39OPZLux4eMYMl5ezoSZJt8UvLDMDZykGXFiP
 jbpmkAZQPNl2UGDINHOaFHAOfRSxcvEk57sDWYjTZY3lQHlYcHLCj8DQ4GuU0up6ZG
 vxK15eLxdXr4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5F98A56A68;
 Tue, 22 Dec 2026 18:48:53 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Subject: [PATCH 0/4] drm/dp: Reject 10-bit addresses and SMBus block reads
 on DP I2C adapters
Date: Tue, 22 Dec 2026 21:48:49 +0300
Message-Id: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqEMAwF0KuEvzbQRpg6vYq4qDXOZKPSigji3
 QXfAd6FqsW0ItKFoodVWxdE8g0h/9PyU7YJkSBOPl5EeNrYJLN3o+3chW9I2YVZuhYNYSs62/l
 2/XDfD322udBeAAAA
X-Change-ID: 20261222-dp-i2c-10bit-8797ac07f283
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Thierry Reding <treding@nvidia.com>, 
 Alex Deucher <alexander.deucher@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797965332; l=1856;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=7XdFg62uwB+jt41lmtzo5+qWfTQYhbhBz0ejkpfTkfI=;
 b=HgQzHCIDcQysW9B7RsuU2eymd1pQP8RaQPNyJZ3DjToR4E9e5WaQpXxOD3tbMzq3L4ru4SA/6
 ny4BztLGAPKBGUx52CKqCpzLm1FNAEO6ZkSQ6EDeKAZbviFUqtY4QBc
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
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
Reply-To: erenozen@protonmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DP AUX and MST I2C adapters report I2C_FUNC_10BIT_ADDR, but their
transfer functions ignore I2C_M_TEN and don't check the address.
Patches 1 and 2 drop the flag and reject 10-bit messages and addresses
above 0x7f. Both adapters also report SMBus block reads, which they
can't do. Patch 3 drops those flags and rejects I2C_M_RECV_LEN
messages. Patch 4 adds KUnit tests for the AUX adapter.

Tom, on amd-staging-drm-next, amdgpu_dm_i2c_xfer() passes DDC transfers for
DP sinks to the AUX adapter before your check in "drm/amd/display: Reject
10-bit and out-of-range i2c addresses". Patch 1 covers that path.

Without patches 1 and 3, all new tests except the 7-bit one fail.
Patch 2 is only build-tested. I have no MST hardware.

gma500's cdv_intel_dp.c has its own copy of the old DP AUX I2C code
with the same problems. I left it alone.

The series is based on amd-staging-drm-next and applies to drm-misc-next.
Tested with the drm KUnit tests on UML (642/642), not on hardware.

AI note: prepared with help from Claude (claude-opus-5-5); reviewed
and tested by me.

---
Eren Özen (4):
      drm/dp: Reject 10-bit and out-of-range I2C-over-AUX addresses
      drm/dp_mst: Reject 10-bit and out-of-range I2C addresses
      drm/dp: Reject SMBus block reads on the DP and MST I2C adapters
      drm/tests: Add KUnit tests for the DP AUX I2C adapter

 drivers/gpu/drm/display/drm_dp_helper.c       |  12 ++-
 drivers/gpu/drm/display/drm_dp_mst_topology.c |  14 +--
 drivers/gpu/drm/tests/Makefile                |   1 +
 drivers/gpu/drm/tests/drm_dp_helper_test.c    | 120 ++++++++++++++++++++++++++
 4 files changed, 138 insertions(+), 9 deletions(-)
---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261222-dp-i2c-10bit-8797ac07f283

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


