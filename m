Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8668A606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pn0xd4fJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C78E710E331;
	Mon,  7 Dec 2026 03:00:59 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACB7210E331
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:00:53 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b0d126f631so21985677b3.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 19:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796612452; x=1797217252; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
 b=Pn0xd4fJak1dfewWYMkfzm8+BCFbYHQBqWx0HNwkYXOf7EXtPdmHgzxi+uwNE++vDy
 l2Ll57MkkMdgr08gviG/5wEEk7iQuNDMELNXpnvsKzpgfVBmFsKUp4Mh0v0JQy5JnFXj
 j+RoWwPaBmjl669f/zJm7QKRkUqs3wJ2EVyedUh8Ai6I8qByUH0qOadaDzdb53Kr8h3u
 1W2EkKDzjNfRmPt/3LlgldzePerivSucqJun7idAfqUOcxS7R4YEXcP8FKDXoKa5Yjl7
 lb4njQxCB7Uj/EkODCiK3M7I9q4uzBfafu5cQYTcrNBpAW8VTQWS3dL24vgQ+RRx9tCn
 CXFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796612452; x=1797217252;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
 b=ENo1nI5YY00l/6XwxTK5fQMyywNUFQ14c58+8Vj9EWFTMsaT1o5xaMdtjdOEQDj0b9
 PwWnEce9ejY0wT2QCP31tX9ETbIIcEwu6fC+3fK/U3rJmjLL5ZgkcUW8wmj5v7MBUPNo
 3OBXA+3BHjcA0tXK1zLv/gV+zxne8IDVDMUjszVGkhAJkVGi+wI+GXpmP8BJhbnMyaf1
 yhUm9r1+i826yWZNGSjGxEojr/ySAtMprVmnSUL2p7HXdOmD18/AVGXWkzjET2DGj0I6
 zHIO7dq8yFH/jB9VEoL7bYKOFAN9/e3+ucPXsWPG0YSOcn4B2rBcqGMTmE6Be3QFufS9
 ShCg==
X-Gm-Message-State: AB4q+uFmFazPTgtdmz6OCZKMosG57d41rFOAS5yXn/JQXXGo73b8ZziW
 TZU++/rCI86e45XMmrQuzI9cKaHByWh3qV9V9M15H+9Vd/6F1DAbm5XM
X-Gm-Gg: AZFdTZc4xMrVO5Q9sG6yDtHRGfOAuWHrk88CMsaVnQnuZfcrRBApuYrKNIsbMw515PQ
 5SeEuMHUeo4DKELx7MzDWKZxSvj9GIfsoZjEI4NUFVNACAA03qj4GSMFT9t+S9WHPfR8ysJjb0q
 CgffWf4o7Nsp0DVJTI7aN4mJQ82l/aTzvbxZNIQAlTRCBw/XatL+HWVShSrC//mEWurNZG2a/yt
 jdDn7M7CPkaW5eUqsY/CEgV0AIruGBOT9B0/GgWWLQS2/urX9TVy5Mf6TkTfLXzYraOMLdioEsM
 fQvZPEDPY9OszE2eAhXnlnChPLe/MSqlUPC6u4OYsnX5GIAtb3apLzD3Qnj8mf/nma+oRsnnoHs
 +JcC9O/Phl6i9dUEmUy9Rqrxt6rC1Wzcv596U20zy9etDSHBrHsKE4+C1XCVi3cWGRl6hDjwdhD
 1NReFwGi5W7QCF4v36aqxhB2nK2/GpI775bGKmEtlA4K54wPHfYGJlu+Y/FwuNoRVfYTotcMccJ
 AVYe5yzl6bqvdq7nsYqrrdkb7W6opCJ6s/l62KWVHMehJRO5OaprrJkYdWEVpuDUGfJf74kuE5t
 9EKvIvZ6q1IvzrGOuK8ffKkwVIT2joumGNKFlTIKwqHJmwsG9EB/Qw0SIQfjJkQyXjELwG1KiKb
 e+h3QVHhUhnUQaX6y3nDTNdzV0hdLqNSGjPonvJvOog==
X-Received: by 2002:a05:690c:c96:b0:8b3:1fab:fbdc with SMTP id
 00721157ae682-8b660de5d2dmr41404287b3.64.1796612452157; 
 Sun, 06 Dec 2026 19:00:52 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b660e12321sm39271827b3.44.2026.12.06.19.00.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 19:00:51 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/2] drm/nouveau/tmr: fix the PTIMER rate on pre-NV41
 PowerPC Macs
Date: Sun, 06 Dec 2026 22:00:50 -0500
Message-Id: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IhqaiVyldxDi2UzBKYoIg3
 r1Rl2/x/w6Rg3CErtohcJYosy/QdQXua/2HUYZiIEVPralBP6fMNqHP6oHLKhMH1IpM0w+uNWS
 glEvgUbbr+nrfjqn/sVvPFRzHH3R4Z6h3AAAA
X-Change-ID: 20261127-nouveau-nv04-ptimer-10257bdc9525
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Matt Turner <mattst88@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1186; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=8+gu2kYItUZqwcrOoow9HLGSUElBr5qS2nckHgtGGl8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFFJNEHEzYDrjlyzap7rcOsDb7Y5yvta5nsuPJbLNnh
 gk/9/h2fGRhEONimCmmyBK3XpFlVtuOpT6npX/BzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 QIaOUTxETo9BI7O4uDS1SDetoMghL78ksSQzP69YL78gNa8gvUAvLTOtJCMjv6g4FWiEXl5qiam
 ro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpTkDF6cAzDVpuxn+u1xR/MchcF
 xE7LGq88MbIQybxI5H7ivIeKk/w5p9956FpYwMM58rH5rW9MjgstzrA5P9nsp77Pzud0+hp/G3D
 EvZkmP8bAA=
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apple's Open Firmware leaves the PTIMER NUMERATOR/DENOMINATOR at 1/1,
and nv04_timer_init() keeps whatever firmware programmed because it
does not know NVCLK. On PowerPC Macs with NV04-NV36 GPUs, GPU
timestamps therefore run several times too fast (8.35x on an NV34 iMac
G4), breaking GL timer queries. This has been broken since v3.7, when
the port to nvkm disabled the NVCLK calibration.

Patch 1 decodes NVCLK from NVPLL and programs the divider from it.
Patch 2 corrects the units in the PTIMER debug messages, which say Hz
but print kHz.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (2):
      drm/nouveau/tmr: derive the NV04-NV36 PTIMER rate from NVCLK
      drm/nouveau/tmr: fix the units in the PTIMER debug messages

 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c | 50 ++++++++++++++++++++++--
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c |  4 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c |  4 +-
 3 files changed, 51 insertions(+), 7 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261127-nouveau-nv04-ptimer-10257bdc9525

Best regards,
--  
Matt Turner <mattst88@gmail.com>

