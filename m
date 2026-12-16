Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83348606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3p6LlBe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C62F110E1C1;
	Wed, 16 Dec 2026 01:34:37 +0000 (UTC)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06CB010E1C1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:34:31 +0000 (UTC)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-94cb337e59fso131596685a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:34:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797384870; cv=none;
 d=google.com; s=arc-20260327;
 b=n6aMkn6m7kCI0dnWmrphyGrkXHrinFAAHZmG89yAPZWuN79raqeGTqRW5JS9xtAYYB
 yB2rs05toEyMRcOXXIikErYXKvJfCvgU4V8FoL1EkAwU3bSIUQw0cRGeO5OlNfnBdaYO
 Dui0r8Hwq7cAqj3aNHZPDH3r9spRcK20PN3XdAqOAfyoKUFnr4NJoD56J7462j9ACbZm
 ITNkxXdV1B+8UyJrAJded/V5Zv+R9oJ2+93ri8eGU/T1f57eXZ5wmzd+NZq/VLDcL2sc
 MAzQ0Ot1xyVGJ10GVrO9jswWK0tNgFnwYs20pRh3DQIQImRmfELgpUBnh2QncUaZBdQd
 4dRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=cWXVAIPeB9bk1m0iwzFvyaS5dlHZ+SOVUT7CLyCwHao=;
 fh=HQwGS/tgfrjuEQ8NZOhWLiLZo088fJVbEezIgNGsHOo=;
 b=naH5YC/8PlXpmhEcDCuCw4pe8koGlOCxqC7xYid7tXdmjBhOxREnh9oUgZHKgcVfok
 ViBGv45HWMUM8Qjcb6Ifw06jDc7oCTHlG4xii3Nf5ifRb+Dm8BrD/5zOnbEx4HyKU/a1
 2nRGC8aTlmbJs7EUwKsPpWu7efRmeEaHKPbW7l2MxtKV2IYIDm/9zBr8CLSztt+Mxal+
 2AH09LJTKuAvVeRpjThqSrseR90kWmUX9tdP78IGsSpVQ3gmKr3z/tObm6poFgrqY8WS
 z3vgp4gx/Lb79AkwPVapU0CmzC9fNflMQi4Hd1+Gr51d45XSkUV0qKr9G46qyr6l9Wha
 vyug==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797384870; x=1797989670; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cWXVAIPeB9bk1m0iwzFvyaS5dlHZ+SOVUT7CLyCwHao=;
 b=p3p6LlBeT6B62nQQCz9b1c3h4gog05MO4jOCFDUqHqxW8Uvt2xtDs8zFYHNz5V3F12
 TkcKS/oKV1SLIzA6wQ9s+RM8ZvbdOA0qlPlHL+D8VS5D6hYYZArz9tfpq9xWjE04jjui
 vbeuft5ZzIpDdH+CLnqhies/1JTzZoqtRlOu4c/cea6Cuwxo9a8e5wu2GmcNo5rXzAbr
 /RGiZBr3QFA80HHMNdWznNqPoVH8cYuAVs5MzVOkeroK02kGV462RQ9sxjaU6RZWfprF
 6Rh+pimWf88j71xF6BA/wtRhgfYGKmjuG2qkd0cE71A1PgC5cYVLJNHJI8fETP0JLb5w
 YVRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797384870; x=1797989670;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cWXVAIPeB9bk1m0iwzFvyaS5dlHZ+SOVUT7CLyCwHao=;
 b=tAfetqQjeSg9ng+fGM9HZ99H5oLnAS/OaS8rX8w0tAtpgKY0Zn1sXzGrfgz7ALQuzX
 SFCMP4tKz8U0rsFwT6kl7dWtvhBZ+xdTZq9wv0rvNdOt67Sq1lSdKUswNPG0C/CZUtqg
 Wwn0NImPvjlrg5AsnHC/UUI3ZnnXIafkDDR/k/aExavAR9RCDyu1Ksr+6yuZqNzNq/WJ
 l9RvXwk/GfoXoomMgW4yB3Sk9Ml7w/ewiv236smrCSsvZrKyihWraCHkndhlkbG8ODws
 J+Pm5ht0kGTw4o+E1A+x+hKZqnJCnp0qqQYCKUrR/svxIxIhJQWBC0Ccg4yROOjdDGZo
 d0yA==
X-Gm-Message-State: AB4q+uGopNt1A4/xRFVIn3FB77RUez+VQ/cThBqLb8gh6r/0HJdcUPrb
 QpPqkp6H/gUCCfhxAYF6hoTsS7S7Vfu0hpOb+uKEH1g3MK5biJqmputwmPc2NLscW+D45he/oDn
 Ct6b0WykDap3D4C4GoBPwY6J4jEEgmBs=
X-Gm-Gg: AZFdTZe2qe6nXhKQ8XhYdpYYJdxZW6OLmoCA48yrFDHO+plnHgFe70ViKJLfjad98EB
 GiVnwizG94gkJnAx+OaMTFtRawT2zPYQTPd/d9b24VEf4NiD8ow05NAoN/iMwGifsW2TbLdSoOI
 0/GcPz7c1R0noto6QBz/6+BecQrf0GakDQJENbsQKOcA3inpKJ0nsGZIOV3tCB7NLTEpZgHCCM5
 dACLKRvp7GfpTV9LquiLXnxaS8jzACGI9x0SZQjDW30HjH+uWxKRSSWH3QY2KuH7Xt7uh4gNupP
 TnibRHMBwOQXtdrHPZtOGEqMhE1KRHo7MYZ4jgH96DLHTVZs26qUjG99p9G8cA6n/QVOVslUPzf
 yrlEQjAvOY8fCGhBAVq+xo5B/ehFC8EjuQz7aLTTMp37jzBfg/2nUTQaJlPJY5Dg8DmH+ypXkLq
 4on2JgSaFF/f9tF8tpoKwcwqo=
X-Received: by 2002:a05:620a:28d0:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-94d83b8a107mr76128785a.26.1797384869814; Tue, 15 Dec 2026
 17:34:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 16 Dec 2026 11:34:17 +1000
X-Gm-Features: Aa3M54qlW3ofAxzcKKv1QSDilzMs7Lg_b_X4AtBBRAzdaqv0sSRgrGtgI_acNR8
Message-ID: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
Subject: [git pull] drm nouveau urgent fixes
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>,
 LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Out of cycle set of nouveau fixes, a regression introduced in 7.3 with
how we map the BAR2 space, has uncovered a few problems, these fixes
address those and I'm sending it sooner so we can get the fixes into
7.3 asap.

Regards,
Dave.

drm-fixes-2026-12-16:
drm nouveau urgent fixes for 7.4 final

nouveau:
- use sparse mapping for BAR2 VMM
- implement proper flush on hopper+
- add barrier to fix flush ordering
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-16

for you to fetch changes up to 41f000256e9545e9a06aa412cc62e796953ce694:

  drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
(2026-12-16 11:25:22 +1000)

----------------------------------------------------------------
drm nouveau urgent fixes for 7.4 final

nouveau:
- use sparse mapping for BAR2 VMM
- implement proper flush on hopper+
- add barrier to fix flush ordering

----------------------------------------------------------------
Mohamed Ahmed (3):
      drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
      drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
      drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

 .../nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h |  9 +++
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h  |  2 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  | 16 +++---
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild     |  1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c    | 64 ++++++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h     |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c  | 12 +++-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c      | 16 +++++-
 8 files changed, 108 insertions(+), 13 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
