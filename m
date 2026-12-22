Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473D2606A33E
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Trxf9jZw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A735D10F067;
	Tue, 22 Dec 2026 20:20:30 +0000 (UTC)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com
 [74.125.224.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6ED4510F051
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:15 +0000 (UTC)
Received: by mail-yx1-f53.google.com with SMTP id
 956f58d0204a3-6821834c848so610637d50.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970814; x=1798575614; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
 b=Trxf9jZwL8dJZ83cCuPcRwUVj3Mq4rT1eAFvbkwqiqL416uFJPuLybW0AVqEJbYIjl
 NdPrRjue+UBwolB79iGU0k87YJgg7zXaT+P7kiH6iT7xXD8kR6NJg5BSLocCid7yQeHC
 WR1NF4jlaHbAHZI8Q+37c2vlnh/i1jqLOAzq9P/D26exZ/fyHnRgUrW5Kjw51odyN85G
 HdG1W/jFOPw1YSXZyu7qg5uy9AJ1AfuZSeHXQOObQ1RmmU8G4+qo1Kq7sL/qClwk55eZ
 kMj4fcYSWzpUeyFTQhtnin1SKhR4b0F8o8Xopu8oaLSB8veDqIinbSYO8O1P7foEf5/J
 TYTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970814; x=1798575614;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
 b=Pdy7y4AdKlqqQsw6rSB1zz9rgGlSVKhD9FhmdBP51CBDGrGVvjOLbteUxtbLqN5EE5
 Tf8n9qXmEsEXmqX1pA/1LgBC2PbydfT6pzbiE0pbeUyM9ED1yfey3VSY3zPtoDAZfTJY
 jL7nE0bR7QDKI+XZMjQYS9pNbObW1aLlF63h8ifj1d6YykgE0gRu6Uo28/g/NSVuhtjQ
 78NZDQFPFPu3Dp2aL+001da6z1PDSkTekt5kSqK2/brAiBZKLWzzbA5X6VrEQ656unHP
 z3WfBd9EacHFEPoIF31saSYZfd2cQJRx1tA8Ue85wb4DgQdY6yJT8jFyengOml9BkfYL
 /yBw==
X-Forwarded-Encrypted: i=1;
 AL+hErFO2gmIu5TxKWALKLA1JfhZz+tnXpClfuVEjqyRPbRkoMBl89Iq36w8/QXazOW8PYKv6sZsgWJi/t4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEIp4bNL1rhJX7PYVFeMPQib8VhVr5qwTQoYCdRRnhat2StC8uR
 Lz78DS8m14WWQPaB1PCZBtFkg2HpOFI2NAq6HDH0tNnhy2uezwoaVq2L
X-Gm-Gg: AZFdTZeuCJxjXgx6zLCNEhvSJkvoCJe0a4EDg6aLJJJtQ8cbPYHD5vQFylsLEf5ka3y
 qz2BEBZwb2/NoyB3AsaxrPR5cK6xn5CycPT1xX5OJHZRKA2UxrO7agyfhSBR4tDrRM1M+DDZ3/t
 eHovm3PcuuK5x7zR3FEcvZtHdl5OuVdoiVzylgAGF++tKQzC8kujCe/GCFvthciD/pc1C0PJtOx
 1TWyGDUilISwjATOYi2cB9hda1Vldjt+W22uM4jnChFjeISAs1I2KZ2JTKELb6WhvMORMvvnyA1
 D3GMW92vJLffVxCmbDRuueHv1kicEjt0E9sune6hXkt/jgO8f8gY4hZ8aAuS0diOqVG7qYwImka
 UXYszIVI9Vqt7RpFn+h7ifSz1AP2v8p0QVkaNPR5MvQSU5WPQ3mhwMNtySGeeNYMRztvHkxLmhN
 +SFzc3Mc3tubcbfdwZlsdFbVV0erd8aW7uaNhZyEg93J204SIdAP50+yB9duCTdUPzKW4do2P5D
 wcJDPFcCUpTxnH7Tn48Zeu0nFwoyXBRrSeT02fmk5sG9TtdElN7lDVLZW29VFWKvRef4/IcaDC2
 QnfcoyK6Lw/S0ED+GB+Ixe/L2nFaJyRB/6zhSwGPtKlzEj3dwQcHMWWrjvpXY3DriJq2QLvMhah
 zb+oyUnTQ7TXSRnqR0ZfRs+I+HCivQiP20iH/r2F+41EmTnkNeY3rZAr8wL2nfLY=
X-Received: by 2002:a53:ac93:0:b0:680:cb3d:1a06 with SMTP id
 956f58d0204a3-6820ebcc182mr956210d50.110.1797970814393; 
 Tue, 22 Dec 2026 12:20:14 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8eca28c3fsm45818197b3.39.2026.12.22.12.20.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:13 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:13 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/5] drm/radeon: bug fixes found on an HP C8000
Date: Tue, 22 Dec 2026 15:20:11 -0500
Message-Id: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3LQQqAIBBA0avIrBtQEaOuEi1Mx5qNhkIE4t2Tl
 o/Pb1CpMFVYRYNCD1fOaUBNAvzl0knIYRi01FZpLfEwWFygnDDySxUXS7OP3kipDIzrLvSHMW1
 77x/FRC0pYQAAAA==
X-Change-ID: 20261220-b4-radeon-fixes-96e7cfc40014
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1992; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ZYmQw3dqGLO5LWVJYiWR8LAdQ2R3eXpm4dPfzuYwQtg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btcsmbT3Y0Sp6tNrW3Stl9U8mNSUVu84o31intsHk
 cx+gbycjoksDGJcDJZiiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGDFwcQrAVE/4zMiwK2s+w4v5bUsvSzcG3zskYKN0hf0IX5Mx0/wXt3uebW/4yfBPXWP34Zi
 1S3qVVa1UNrRIXLu6fPo3zrTjKf2fLHcbxBxkAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I found these bugs while getting Radeons to work in an HP C8000, a
big-endian PA-RISC workstation. The fixes don't depend on each other.

Patch 1 matters where CPU physical and PCI bus addresses differ, and
patch 2 on big-endian. The other three bugs are not specific to this
machine.

I tested patch 1 on R100 and R200, and patches 2-4 on an RV730. The
R300, SI and CIK changes and patch 5 are only build-tested. If you have
an SI or CIK card in a big-endian machine, please try patch 2.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (5):
      drm/radeon: use the PCI bus address of BAR 0 as the VRAM base
      drm/radeon: byte-swap the CP read pointer writeback on big-endian
      drm/radeon: release the GTT test objects after a successful move test
      drm/radeon: create debugfs files in the device's debugfs directory
      drm/radeon: free saved ring contents with kvfree()

 drivers/gpu/drm/radeon/cik.c           |  2 +-
 drivers/gpu/drm/radeon/ni.c            |  2 +-
 drivers/gpu/drm/radeon/r100.c          |  8 ++++----
 drivers/gpu/drm/radeon/r300.c          |  4 ++--
 drivers/gpu/drm/radeon/r420.c          |  2 +-
 drivers/gpu/drm/radeon/r600.c          |  4 ++--
 drivers/gpu/drm/radeon/radeon_device.c |  2 +-
 drivers/gpu/drm/radeon/radeon_fence.c  |  2 +-
 drivers/gpu/drm/radeon/radeon_gem.c    |  2 +-
 drivers/gpu/drm/radeon/radeon_ib.c     |  2 +-
 drivers/gpu/drm/radeon/radeon_pm.c     |  2 +-
 drivers/gpu/drm/radeon/radeon_ring.c   |  2 +-
 drivers/gpu/drm/radeon/radeon_test.c   | 12 +++++++-----
 drivers/gpu/drm/radeon/radeon_ttm.c    |  3 +--
 drivers/gpu/drm/radeon/rs400.c         |  2 +-
 drivers/gpu/drm/radeon/rv515.c         |  2 +-
 16 files changed, 27 insertions(+), 26 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-fixes-96e7cfc40014

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

