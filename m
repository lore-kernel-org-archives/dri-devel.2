Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D161C606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 22:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfeUJLgw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46CB410E897;
	Thu, 31 Dec 2026 22:52:20 +0000 (UTC)
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com
 [209.85.222.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5931310E897
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 22:52:14 +0000 (UTC)
Received: by mail-qk1-f174.google.com with SMTP id
 af79cd13be357-9545d18b1bdso930256085a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:52:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798757533; cv=none;
 d=google.com; s=arc-20260327;
 b=SA2O7m2dHJuNlh7fjaO+8O+TWGbbifY9kcSs1z6ocF6abS4NVMV2qqMNIG2p9iYSWQ
 yY6IvGlbr4CuMUdFI3k3ZdruBYJDlHLsL5KFLG5kO01ofzk3NL9BWevwHY4sSFqjqXkr
 Jk687bsyybloQ8A9YIwiIH54bbnQIqvnUVbREtdduiO0jmw6DYiQzpzENA2E6Fwwt51g
 AkmmiKM8k4ANj/LjEqHlrRCQ0uTtcVgDJywmk39lLa78mhH2ikEbxMN1RTMjbRTSs43Z
 0QfLlZwgYQ8b2tFjnZBh56hKc9U8CASs49zydCie/cLZch7WHTrD3s8lMONdHGj+vma4
 WrxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=5GzEohh14M9+rVk9nfbayeHolH6aiciCeWpka49i1g4=;
 fh=HQwGS/tgfrjuEQ8NZOhWLiLZo088fJVbEezIgNGsHOo=;
 b=hGN++0zFomhjsxKO1Ll5A7Ox4l2M4IqjxU4+SqoHxtzpBkPvy9xZENmrNj6nSsqJja
 KN+5DTOrPnQgpef6fReg8Yki65OiXORG0xPfCySVGTTEhpH1tc7r/OnZYCIrRzHrtsux
 4doXPp6dJw/I0Du73SiHuQm9Sgja9T/uf9GICoGkAqhiglxhCgXjZXnMngLS06zBa/8f
 UOIGl2lTjiM/CtKXG/VAkagPezUU70o8aWcRSGJfOJ/TQ6kpsZ63pxUNnXKzp7vnKtsZ
 3hI8ySVxv++r+qesw54G32aS9G3kw8AxGqf1qt2nRd/EcutBn95DL1cnta+sKp8RERUn
 +0pw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798757533; x=1799362333; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5GzEohh14M9+rVk9nfbayeHolH6aiciCeWpka49i1g4=;
 b=dfeUJLgw8/q2xTNJ3Sh44EcNOn5mVM++A1G8Ci7PEStuGRtrWNVBOha6IPHxGOL5aZ
 JnA9PVHt3vCiMHXM5I33f8rr2yz0yIJVTJdoTXDcaeXYH+eqQmm9IvwqRa7UO4kR/U7P
 FYsQLk/cIDvyWyX9p/VV3h53GOrLg7pLC8paPF9PhkKk6f4m2f/DQ/KHhZHY+Oha/Q4v
 DimAW2CUhSXZ9C3YZQsf5vd/2xohR7PDFmZymu6lbEW6Y2Gq9aEfWcnx9CizPW68vWZz
 9+bRsO4qP/t0lt7uIYvecprRoVxmunUQsIaVHX36tjOliwOMZTJJKa4u2lV70Cmv7pHc
 8o/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798757533; x=1799362333;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5GzEohh14M9+rVk9nfbayeHolH6aiciCeWpka49i1g4=;
 b=RK0SInDS2+gdOKnesZ6OkK9ZN791p0wFfxMNSFyDBCPnvDCUMsRm1kha58u5sidVj5
 uVy8a2RdDvFPAU/4VMGNykub8Sr9JRkPYRi9RzF6bzy/KrTJ8xE/J4Z1NDaajYWr3ZyB
 euMSwr2IitYoqbnEzU+bWcensQGQac3U58YLuIQz6gc7bufKSK+6UtACrv91I1/ZLenV
 5RtUnogdkj8jEc8ZwxZFwYlkEF5iFdbhp+XUvcCzTPISMxIhZH3nJDJKcNHX9vKcrAlj
 dNKPuZsE/ba4ink+uUZjPV8CUhAaF113a+hnURCNXmVW3gco4a3dtaRd+ECVGlQ3rHhN
 jHmQ==
X-Gm-Message-State: AB4q+uHZPhBgO9N0/82fuo59D+SR3SK+GHNIaOXCz/4htQnBHFR5oAoD
 OImEL5Tjx53+BrjiO60GHO6Xuw9Xi0CYQj88EGesFWrS4l2wgyuarK+NyolKley1lzF4iCA3Jq7
 drlHB7ldkIo/j1OtqI8UO6Bk4G7zU5Xs6zIEuU28=
X-Gm-Gg: AZFdTZcwdUzt9iqDkahR7A7yBNQCrMPyjQhk/jT5YazQSfsHl0VweGS5M1KE8ByBink
 7VmuIayxJht9nWLYn3/vgx/7wp5x7FqBfd59DtevBH2R+Zuu9toRw0bHlRdtOoyHgEstf2PzJEa
 J6fW9UT1A7KT07sWTa29dhe1F0J4Dl3ZG+U95EQ4w1w9JJBEcgORX8H40XGX3ZgZc1XyPhxjrD7
 w4epXWahqHuoDCo9LafCyLzFyix10W5GBvd8DyPgO4Q0iGGZecE8nECfnEKPO/0zu0yLtVncM76
 CdjTZ22gJR8CnWUsSFYURMrKVRKr5YzHSu8I4m/1jRFG/+9NTz2vo9ZiSQ1NwWeWGAFL6mbkpL4
 PbPLx4doA25E5q9xPc6La7phfFblP//PUknVR1TjNeNKrToQerSADUraSZKXMWY45+oWVn5Lspu
 ThWOzh05aOHHjZDP4X/B5MKW3Yb7XkTE6Ov+Yz1nkRKb4=
X-Received: by 2002:a05:620a:2892:b0:96f:60c1:b10f with SMTP id
 af79cd13be357-96f60c1b22emr331112885a.83.1798757533147; Thu, 31 Dec 2026
 14:52:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 1 Jan 2027 08:51:59 +1000
X-Gm-Features: Aa3M54oylYZo8Ck1RyiBPsqLHF3vhDq5Vr1v96Nx4GQ9U4yq9wrszW6gu2wHVp8
Message-ID: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
Subject: [git pull] drm fixes for 7.5-rc1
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

These are fixes from the -fixes timeline, a couple of core fixes and a
couple of driver ones.

Thanks,
Dave.

drm-fixes-2027-01-01-1:
drm fixes for 7.5-rc1

core:
- sched: Preserve entity->rq when no schedulers are ready
- vblank: Fix vblank count jumps

amdxdna:
- Fix several use-after-free problems

vkms:
- Do not lock up with multi-CRTC commits
The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2027-01-01-1

for you to fetch changes up to 37f23d0c103e4c7baf8f1667e5e66150bbad4e5f:

  Merge tag 'drm-misc-fixes-2026-12-23' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes
(2027-01-01 08:47:27 +1000)

----------------------------------------------------------------
drm fixes for 7.5-rc1

core:
- sched: Preserve entity->rq when no schedulers are ready
- vblank: Fix vblank count jumps

amdxdna:
- Fix several use-after-free problems

vkms:
- Do not lock up with multi-CRTC commits

----------------------------------------------------------------
Dave Airlie (1):
      Merge tag 'drm-misc-fixes-2026-12-23' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes

Kory Maincent (1):
      drm: of: Fix drm_of_get_data_lanes_count_remote() return value
documentation

Li Sheng (1):
      drm/sched: Preserve entity->rq when no schedulers are ready

Oarora Etimis (1):
      drm/vkms: fix CPU lockup when a commit spans two CRTCs

Quinn Valencia Cecil (1):
      drm/vblank: Fix vblank count jumps from early restore timestamps

Ziyue Luo (2):
      accel/amdxdna: Fix hwctx use-after-free in amdxdna_cmd_submit()
      accel/amdxdna: Fix GEM lookup use-after-free in aie2_config_cu()

 drivers/accel/amdxdna/aie2_ctx.c         | 42 +++++++++++++++++++++++++++-----
 drivers/accel/amdxdna/aie2_message.c     | 34 ++++----------------------
 drivers/accel/amdxdna/amdxdna_ctx.c      |  3 ++-
 drivers/accel/amdxdna/amdxdna_ctx.h      | 12 ++++++++-
 drivers/gpu/drm/drm_of.c                 |  4 +--
 drivers/gpu/drm/drm_vblank.c             | 21 +++++++++++++---
 drivers/gpu/drm/scheduler/sched_entity.c | 14 ++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c         | 18 +++-----------
 8 files changed, 85 insertions(+), 63 deletions(-)
