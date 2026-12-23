Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707C1606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEe6KFfU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2807410F399;
	Fri, 25 Dec 2026 09:34:44 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE7A510F151
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 11:19:27 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c59a3761303so283125866b.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 03:19:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024766; cv=none;
 d=google.com; s=arc-20260327;
 b=pAgh5S2e/WvEZx6NeYF2N1pHW0Kmiyqc2jDmqMyYnbW7sTlOkHk0PFVe5xpRoEifRp
 v/LX4Af5qNDIc7g2JTgyJgsB2RtjmGZMl5M2LUkgXXGcaX1BUQIN9jh6bjtU0AgLdC+B
 08EaYeeYygVDMC6Xidfe9dqjAJ9AY2eQWhorbt6dW72SzzvUsOnQ4K9nMx7NeZFluCsU
 x+CjOWMbXqhQPmVCcw9VssTWCuDP7Sv+1/2Q+2/k4F1kWoYq+VxbuzO8HUUC24hu7VmD
 ik+hr/diUm2AhhU8eTwFWWaDHUH266KRAx/Q2v02vAwKbnyE7LVsEeqy1EybPQnpIagZ
 6AFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :references:in-reply-to:mime-version:dkim-signature;
 bh=HuSN4VXhn0aoA/DzprOLy7FU30Wnx3IS5JRzM+oz+2A=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=mztXJ8SzIyRcyQwIKxNAWkoxiVgjE3eeb7rJDOz0X5ZfAQEcf5BnSt+AIP2+740bsT
 x6/Ld+uHCEFyU2mofgDNiS0bXmCsh6IwbZf8SL8I3RLW/9w4cV6FkSKm3xSObVl5TBUd
 ChoIRXk+F7TiZ7BOjoqYF31DQHlfwBn/sPbbC2cE0GA1Pu9yfZoRCLeSTMGwqQClsY9h
 tiwQ0RQRvArTPSNqNxZ4L/XxThT4aal2EfF7tQTdiTIVxTwBsYhrY6/9jdtlQcRm5L5v
 QQbwaXRv+jF+ot/UMED86T+roXJ95/uZAGGunc1hHkNx6y3FdB19ZVjo8Yy5DZvYSREq
 p3Uw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798024766; x=1798629566; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:references:in-reply-to:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HuSN4VXhn0aoA/DzprOLy7FU30Wnx3IS5JRzM+oz+2A=;
 b=QEe6KFfUImYJQwXRmp3NHS+AYUGaxLriSHf/ZQHv0gQgIgPew16TzNyVCO+jZpnH5o
 hrhjnCXUQedwNN+ScakkZBRJLSC1rAqgZPSJ7V7EHJz39JaCfDd7emtS5T+ebHYxXyyd
 z5wfhYYKJU8J2LnoCFnSV+4i3upEUpjcSn/eGX56vykE8IkMa5lz+wOQPR0j8PCEjAPU
 /Ow/gPG0ab4F76OilExtHhE1kXJToYIwfhbmdqxv7P/kvczRIjYLK7KxJq89jyruzGmX
 p+ANaf0++qdDmoKfMd9FgUnQKeXvU8CyzhD5GQGiziOS8ctR06fBwvPcZOhjRABz41Ej
 YjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798024766; x=1798629566;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:references:in-reply-to:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HuSN4VXhn0aoA/DzprOLy7FU30Wnx3IS5JRzM+oz+2A=;
 b=S2zw3Cff8FnT8hDdUurC6CgUlQZM/wJnX1LyeItBoYCb0UJG7gJfMl0R8uQtltJZy1
 1l5Jma16BhlDl++GRoNiYPYnbk36O7i8Ok/wp9GUrdh9spNv1XjOmsotwwmn/iNEyUci
 mvwzJb4NlSgC5V2SN9MtajayP2xB1xeUnqpU0Y+BWJCP0WbBp+pngfkObUXOJ92u7yQy
 bh+8oZ+RomPF6/ZxIuxHM69pyB/QzHG9Z1DqQ9ZvL/SRd8QJgzebJjW+aN15iitW6PeG
 CjNZDFzvlY0TEEi6/q6rSmgaW1uLzkjIDhHrS/E+CxtAsX/xhisf7lOADrEF9Oq3naGt
 9dVQ==
X-Gm-Message-State: AB4q+uG0uiZ8biWCmHKp5XJ0IcYxpiMEnzU2dFBxTSwOdpXugLrihirb
 OaBYGJSatQFn1xdIJTyJ2dZJ+xbyRfg8sCkwfv/0J1dnjpxFm2ZvcM6R/nMiqAhvGMztItP/C42
 uClo7XnGInzBmCR3nvT7g9i0eqlEpI30=
X-Gm-Gg: AZFdTZe8yAsO2Lpune0RyjJ0+5vwE40yvTO0761qcPr4t1v4PNeHaBzUY0xHrmywzJu
 HPorX5Bzm11NC7kdwEfk2JfsBBp5WIKkO/n1bP+BntmJkmX6nSqubCu0ZaIneTqOD54dk6RU5ZI
 q4Mb5l9QA42Q73lfizuYz5A3+FWYa5YUayb1irlziDr2h3AAaSZ2mipXsvwk36Z72WhxlqpCOhy
 ++Afzykd0kHpXtDUYcAKyhK6zWZ/aifnX9Vzm1UKObGxOcKB0zDHt3wzGD6AdGW/m86B5E7OfzJ
 B+9aNAOZ2vH8ijXLBAMXNWmXdaNA0IJHftKBfnStEHc4UgTdZz7706QWiWbSOXRsuhQA7VenAXG
 HWMl7rql296repPgfHm8Oyci4L/wwPOWyptLix6/U6l1EodlVHzJKxNQ7dbwgBo+Ko2CO+B+/kv
 1yVWbp
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id
 a640c23a62f3a-c59ea81a87amr402972466b.29.1798024765495; Wed, 23 Dec 2026
 03:19:25 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 23 Dec 2026 03:19:23 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 23 Dec 2026 03:11:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
References: <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
From: John Syne <john3909@gmail.com>
Date: Wed, 23 Dec 2026 03:19:23 -0800
X-Gm-Features: Aa3M54p32xq5iHE5WKlejeTEtg-tgm_6nV5wPdPLkV3mXf3J1BwSwnOpWt4_OrE
Message-ID: <CAG_2M58V4-poYfO6vxyXv7OMemj8_iRC3TurzjEnWpUPEm0HxQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/13] drm/nouveau: GK107 suspend/resume corruption on
 MacBookPro10, 1
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Nouveau maintainers,

Following my 21 December RFC on GK107 suspend/resume, I have more
specific evidence from deterministic Vulkan image-retention tests.
The thirteen kernel changes improved resume reliability, but subsequent
testing reproduced rendering corruption with the complete kernel series
installed. The earlier cache-corruption assessment was provisional.

Hardware/software:
  MacBookPro10,1, GeForce GT 650M (GK107, 10de:0fd5), 1 GiB VRAM
  Intel HD 4000, Apple GMUX 3.2.19, internal display on NVIDIA
  Linux 7.3.0-15-generic (Ubuntu 7.3.0-15.15), s2idle
  Nouveau srcversion 18D91F14459431B838D8A5E
  Mesa 26.2.4-1ubuntu1, NVK

There were two observable defects. First, R8_UNORM uploads using
vkCmdCopyBufferToImage returned all 0xff before any suspend. Selecting
the copy engine for uploads passed both tested R8 sizes. RGBA8 also
passed. Mesa 26.3.2 lists a fix for the Kepler R8 upload issue:
https://docs.mesa3d.org/relnotes/26.3.2.html

With that local upload workaround applied, all four image baselines
passed, but after s2idle, 14,523,205 of 16,909,057 retained image bytes
differed on direct readback. A flipped blit produced the same mismatch
counts. The kernel reported successful restoration of VRAM residency.

The next experiment compared ordinary allocations against dedicated
allocations whose backing BO kind and image PTE kind both were 0xfe.
Both configurations passed before suspend and were tested in the same
wake cycle. Direct readback after wake gave:

                     Ordinary allocation   Matching-kind allocation
  R8   513x257                   125206                         0
  RGBA 1024x1024                3398446                         0

Flipped blit readback gave the same mismatch counts. All 310 recorded
VRAM BOs were present after resume, and the kernel logged completion of
L2 flush/invalidate and the queued MMU invalidation.

In Mesa 26.2.4, nvk_AllocateMemory normally creates BOs with kind 0,
while nvk_image_plane_bind can map an optimal image with kind 0xfe.
The Nouveau migration path (nouveau_bo_move_prep, nouveau_mem_map and
the A0B5 copy implementation) uses the backing object's kind. The
same-cycle comparison implicates this mismatch in the observed image
corruption. The dedicated experiment also sets the image tile mode.

A local NVK candidate gives supported optimal color images on GK107 a
separate device-local memory type using backing kind 0xfe. This also
covers ordinary pooled image allocations at nonzero offsets. Four
R8/RGBA8 pooled and dedicated cases passed byte-for-byte after 24.6 s
and 1193.3 s of s2idle. Two patched Vulkan GTK terminals stayed clear
during the longer test while an original-library terminal distorted.
Following system-wide installation and reboot, two further wakes were
visually clear. The patched kernel remained installed throughout.

I would appreciate guidance on the intended contract between VM_BIND
image kinds and TTM migration, especially for a BO containing ranges
mapped with different kinds. Should migration preserve a raw layout
regardless of image aliases, or should NVK ensure matching backing
kinds on this hardware? I am preparing the reproducer and experimental
Mesa delta for NVK review.

Please treat the existing kernel RFC as experimental pending that
discussion. The original deep-sleep hard lockup remains unverified
and other GPU models and individual kernel patches have not been
tested independently. The new data does establish a concrete
migration-related contributor to the s2idle image corruption.

I can provide the exact local Mesa diffs, standalone Vulkan tests and
paired kernel/retention logs. OpenAI Codex assisted with source review,
test and patch development, and preparation of this follow-up. I
directed and performed the MacBook hardware tests.

Regards,
John Syne
john3909@gmail.com


On Mon, 21 Dec 2026 15:51:29 -0800, john3909@gmail.com wrote:
> Hello Nouveau maintainers,
>
> I am requesting review of a series developed while investigating suspend =
and
> resume failures on a 2012 Retina MacBook Pro (MacBookPro10,1). The machin=
e has
> an NVIDIA GeForce GT 650M (GK107M, chipset 0xe7, PCI 10de:0fd5) and Intel=
 HD
> Graphics 4000 (i915). GMUX routed the internal panel to NVIDIA at both en=
ds of
> the recorded suspend cycles.
>
> The original symptom was a hard hang on wake from deep sleep, requiring a
> long press of the power button. Switching to s2idle made resume possible,
> but GTK terminal and editor windows still showed scrambled glyphs and win=
dow
> decorations. Focusing or typing in a window could reproduce the corruptio=
n.
> There was also one Vulkan device-loss episode, requiring force-closing th=
e
> terminal windows.
>
> The series was developed against Ubuntu 26.10's Linux 7.3.0-15.15 source =
and
> prepared headers, with Mesa 26.2.4-1ubuntu1. It covers global graphics co=
ntext
> preservation, migration ordering and VRAM residency, diagnostic snapshots=
,
> and GPU cache synchronization. The final patch drains the kernel channels=
,
> flushes pending BAR writes, flushes dirty L2 contents, invalidates L2, an=
d
> queues the all-page-directory GPU translation invalidation after VRAM
> restoration. The last operation was the change most closely associated wi=
th
> consistent visual recovery.
>
> Testing: seven recorded s2idle cycles on the same machine. On the last tw=
o,
> all windows stayed clear, including when focusing a terminal and entering
> commands. All 414 originally VRAM-resident buffers returned to VRAM and a=
ll
> 149 saved instance-memory objects compared byte-for-byte on readback. The
> logs reported early L2 invalidation, final flush and invalidation complet=
ed,
> and the MMU invalidation queued. The rebuilt module matched all 672 impor=
ted
> symbol version CRCs for 7.3.0-15-generic. Its srcversion was
> 18D91F14459431B838D8A5E.
>
> This is a request for technical feedback on the cumulative experimental
> series and on which changes would make sense upstream. Patches 4=E2=80=93=
7 are
> investigation instrumentation and may be inappropriate for merging as-is.
> The changes have only been built and hardware-tested as a cumulative seri=
es
> on the Ubuntu kernel. I have not established which subset is sufficient,
> validated deep-sleep resume, or tested a second Kepler system. I have not
> rebased the series onto drm-misc-next. I would particularly appreciate
> feedback on the ordering and scope of the final LTC and MMU operations.
>
> The investigation and patch implementation were assisted by OpenAI Codex.
> I directed the investigation, performed the lid-close/wake and focus test=
s,
> and supplied the screenshots and logs. Codex assisted with the source
> audit, code changes, diagnostic scripts, builds, and preparation of this
> submission. The patch descriptions and this cover letter were also prepar=
ed
> with Codex assistance.
>
> Thank you for reviewing the findings.
>
> John Syne
>
> John Syne (13):
>   drm/nouveau/gr: preserve GK107 global context buffers during suspend
>   drm/nouveau: check VRAM evacuation and suspend errors
>   drm/nouveau/bo: wait before remapping migrated buffers
>   drm/nouveau: capture paired GK107 suspend and resume state
>   drm/nouveau: extend GK107 engine state diagnostics
>   drm/nouveau/instmem: verify resumed instance memory contents
>   drm/nouveau: omit GK107 diagnostic register reads that fault
>   drm/nouveau/bo: restore GK107 VRAM residency after resume
>   drm/nouveau/bo: handle unavailable VRAM restore buffers
>   drm/nouveau/ltc: invalidate GK107 L2 cache during system resume
>   drm/nouveau/mmu: invalidate all GK107 GPU translations after resume
>   drm/nouveau/ltc: arm GK107 L2 invalidation only for wake
>   drm/nouveau: flush and invalidate GK107 L2 after VRAM restoration
>
>  drivers/gpu/drm/nouveau/Kbuild                |   1 +
>  .../drm/nouveau/include/nvkm/subdev/instmem.h |   2 +
>  .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h |   2 +
>  .../gpu/drm/nouveau/include/nvkm/subdev/mmu.h |   1 +
>  drivers/gpu/drm/nouveau/nouveau_bo.c          | 217 ++++++++-
>  drivers/gpu/drm/nouveau/nouveau_bo.h          |  10 +
>  drivers/gpu/drm/nouveau/nouveau_debugfs.c     |  19 +
>  drivers/gpu/drm/nouveau/nouveau_display.c     |   1 +
>  drivers/gpu/drm/nouveau/nouveau_drm.c         |  78 +++-
>  drivers/gpu/drm/nouveau/nouveau_drv.h         |   3 +
>  .../drm/nouveau/nouveau_suspend_snapshot.c    | 420 ++++++++++++++++++
>  .../drm/nouveau/nouveau_suspend_snapshot.h    |  14 +
>  drivers/gpu/drm/nouveau/nouveau_uvmm.c        |   5 +-
>  .../gpu/drm/nouveau/nvkm/engine/gr/gf100.c    |   9 +-
>  .../drm/nouveau/nvkm/subdev/instmem/base.c    |   7 +-
>  .../drm/nouveau/nvkm/subdev/instmem/nv04.c    | 112 ++++-
>  .../drm/nouveau/nvkm/subdev/instmem/priv.h    |   1 +
>  .../gpu/drm/nouveau/nvkm/subdev/ltc/base.c    |   6 +
>  .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c   |  47 +-
>  .../drm/nouveau/nvkm/subdev/mmu/vmmgf100.c    |  20 +
>  20 files changed, 950 insertions(+), 25 deletions(-)
>  create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
>  create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h
>
> --
> 2.55.0
