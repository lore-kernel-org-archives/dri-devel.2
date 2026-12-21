Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A851606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mC0slW5x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3EF710F800;
	Tue, 22 Dec 2026 08:35:27 +0000 (UTC)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com
 [209.85.218.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD7A210E3E7
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:32 +0000 (UTC)
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c5588e01920so108104066b.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897091; cv=none;
 d=google.com; s=arc-20260327;
 b=RqClXTeCinDn8Nj8KxXfDO7SujgkOU86EDl+fA7gMwkwE+q3VdFwN8iipcMjDfkhDQ
 fK4YxVmPKtdGqgtLh5Av333912vDGiq2+k4660wEl+c43YCLqZlq4RHC9+n11M5mzxTk
 /FNehg2TGFcqYWrcUufgTjbzLKmVjVWCCd+jnvOIA99GBb2Bb3E89JrLMr+qABqLEyib
 mX8S1sBDqf+D+HRrQ+e+05r80eiQHemIV0hEoB1oSHLyxXVahZrU3I0naS3V2W3FBlmb
 hLYXAlOr8wuBpW17YaRSMyWdrBD02uKn8GrQDvBFUi8wa4JcAAroBiB7eWvY7GK/so7S
 ppCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=TJtTwIVEtCGQyAbyr0i7c29Q/jENx4zLUE/tcTT9bSM=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=rHI+OttpOWxSVUJLhmfvD/ptC2usAyshZxgftinO/tsFW51ZrgFmpqxB4LbgiOEqe5
 qRgoeV37rcyZsu18jmVp2RFeKZDBpOEQF+NUCFh6fAZL92w2SYE/szUO7eERPcN08hKl
 2PJ5jRFEncKeMx0COor6Ig10KMuahzcDiFkrQ0lcOUfMw0PWDDsKaEu1SndpMKJDc24B
 VxsRzRjNhcN4Fe1qtNLPnJFRBGWHCWyqxZz4MTbRQSid5ayK+kuiGzCUJDNcRYd7wGHc
 IJRLSTa/UJB44R8UieX/bMj/hdfMxVmPNEnxQEBLf86QbJJOiVLvaTAEumVBqkZFPUQY
 SYmA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897091; x=1798501891; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TJtTwIVEtCGQyAbyr0i7c29Q/jENx4zLUE/tcTT9bSM=;
 b=mC0slW5xiL+d4Ks3QWmoemTNUCBiWh7ScO2IH5R8pGWFaCU6HlMgFKy2vHE/zNTF6q
 0CJdoIGd3ciOrRtqLoByqc3KcT5d2eykr/PR6DEe0RVE67kN70qsH78LNUnKqKaQeLGe
 LqH6w7CjLEgFtsPKbpEChJZrS7CSb2gsTqu2j0azR/dBvVB75i8KkJAKbvE4lEGyO4Sg
 ty6LZm1qCF02j5y82DhfUOEcideA7d3hx1G4tvOieJ8fTfR0x46CGYbWxOuevGBL0p/G
 4+5aXFe+nAMGrnlTtU4dI+UfPjYvHC9sgrjNbPr5toMvxpxTlHCXP2EIGiaDUODEQt4w
 CbiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897091; x=1798501891;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TJtTwIVEtCGQyAbyr0i7c29Q/jENx4zLUE/tcTT9bSM=;
 b=IIH9Ld7DgKQ3tpWmtIYzrankyfrBZl4LxuAWXDo8cVSVe8gAUjvvZnZshORtAJov9j
 KKbm1NlNfXRwoLA36Aqn51Yi7fqL92Ap6VksZLvm+wLO8Is8SL50rB0WfjTNcMVDVWLk
 7oCw0m4yPhpjktuW9P1BpSCqFypvySM2vqskSa2OevPVHMbriO3LUs4JTt0HIs1LLKYX
 HBbXbtgqry2ARMK22iD06zFPkDbc4yhB5v6e7Wvt/UJ5DwIQUNy2i+sk1Zo4ucK6Vfyj
 Qrv2QfDPbZUotz+KAxUoaNyVdxRnuPjpOsVKDPwLMELocCRimIpKy8SejW3MEAJcqNxD
 aWcw==
X-Gm-Message-State: AB4q+uEEHfhpIADdZgEakJZCJb9Dbtospv1jX+SrK3hm3f8UFjrdFufw
 7bdTf7E+Y0JMwOys5ihm9+jQLytwi9xFxmspMz+ZKQ2MuK7Ef/vfXL3IM8wjFIqD0Pl64CN9BNG
 Jc7WA+ioaaxXXoMdAwxUyGqeI1bH4XsY=
X-Gm-Gg: AZFdTZcvOiTdjCjVgoq4OFEOaDRnuqqsiakiAnuQyV+JKk3cxALYQCHIcUOYKrwmMR/
 rj19wNdSVmc5ishHj4Wj4ebv+Uq9m3TbTWP8a9xNwN9lp1G9H9WBCaO3vHpT5s4nqvLyF4yxo84
 0jF2HZ2aAH2PE/1cpS2jPZQNlJjrCR3BOorLXZwTpWtCu1pRp8lyP8lWjpsXdMmbde5XarHn0Lt
 V9Fm3baK672b4hWHBNyN5NBmPCUraoajCMn5jmb6XeIBytq1Q/maL9yERLEMzpm8N9mHqvD3UDZ
 //RRRoIAzNVEM/5iOmKZOMJjtsofdV8pEquV9z0leA/4jLen2TL6sKTlkqEU/qIf+0tXxZn9YT0
 g30OCQaCyFWPeM3M7PO5hhE9Y+TVWBrKqNNeGKA/C+xm6+D+2z4gM96lKn3k=
X-Received: by 2002:a17:907:d310:b0:c3e:2224:1b86 with SMTP id
 a640c23a62f3a-c59ea5d4c59mr7672466b.2.1797897091069; Mon, 21 Dec 2026
 15:51:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:51:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:51:29 -0800
X-Gm-Features: Aa3M54r73DTX8jukarE14KFYsL3nwQhhTnyEYxME3dDF5yhics3UKFhUw3uC0A4
Message-ID: <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
Subject: [RFC PATCH 00/13] drm/nouveau: GK107 suspend/resume corruption on
 MacBookPro10, 1
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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

I am requesting review of a series developed while investigating suspend an=
d
resume failures on a 2012 Retina MacBook Pro (MacBookPro10,1). The machine =
has
an NVIDIA GeForce GT 650M (GK107M, chipset 0xe7, PCI 10de:0fd5) and Intel H=
D
Graphics 4000 (i915). GMUX routed the internal panel to NVIDIA at both ends=
 of
the recorded suspend cycles.

The original symptom was a hard hang on wake from deep sleep, requiring a
long press of the power button. Switching to s2idle made resume possible,
but GTK terminal and editor windows still showed scrambled glyphs and windo=
w
decorations. Focusing or typing in a window could reproduce the corruption.
There was also one Vulkan device-loss episode, requiring force-closing the
terminal windows.

The series was developed against Ubuntu 26.10's Linux 7.3.0-15.15 source an=
d
prepared headers, with Mesa 26.2.4-1ubuntu1. It covers global graphics cont=
ext
preservation, migration ordering and VRAM residency, diagnostic snapshots,
and GPU cache synchronization. The final patch drains the kernel channels,
flushes pending BAR writes, flushes dirty L2 contents, invalidates L2, and
queues the all-page-directory GPU translation invalidation after VRAM
restoration. The last operation was the change most closely associated with
consistent visual recovery.

Testing: seven recorded s2idle cycles on the same machine. On the last two,
all windows stayed clear, including when focusing a terminal and entering
commands. All 414 originally VRAM-resident buffers returned to VRAM and all
149 saved instance-memory objects compared byte-for-byte on readback. The
logs reported early L2 invalidation, final flush and invalidation completed=
,
and the MMU invalidation queued. The rebuilt module matched all 672 importe=
d
symbol version CRCs for 7.3.0-15-generic. Its srcversion was
18D91F14459431B838D8A5E.

This is a request for technical feedback on the cumulative experimental
series and on which changes would make sense upstream. Patches 4=E2=80=937 =
are
investigation instrumentation and may be inappropriate for merging as-is.
The changes have only been built and hardware-tested as a cumulative series
on the Ubuntu kernel. I have not established which subset is sufficient,
validated deep-sleep resume, or tested a second Kepler system. I have not
rebased the series onto drm-misc-next. I would particularly appreciate
feedback on the ordering and scope of the final LTC and MMU operations.

The investigation and patch implementation were assisted by OpenAI Codex.
I directed the investigation, performed the lid-close/wake and focus tests,
and supplied the screenshots and logs. Codex assisted with the source
audit, code changes, diagnostic scripts, builds, and preparation of this
submission. The patch descriptions and this cover letter were also prepared
with Codex assistance.

Thank you for reviewing the findings.

John Syne

John Syne (13):
  drm/nouveau/gr: preserve GK107 global context buffers during suspend
  drm/nouveau: check VRAM evacuation and suspend errors
  drm/nouveau/bo: wait before remapping migrated buffers
  drm/nouveau: capture paired GK107 suspend and resume state
  drm/nouveau: extend GK107 engine state diagnostics
  drm/nouveau/instmem: verify resumed instance memory contents
  drm/nouveau: omit GK107 diagnostic register reads that fault
  drm/nouveau/bo: restore GK107 VRAM residency after resume
  drm/nouveau/bo: handle unavailable VRAM restore buffers
  drm/nouveau/ltc: invalidate GK107 L2 cache during system resume
  drm/nouveau/mmu: invalidate all GK107 GPU translations after resume
  drm/nouveau/ltc: arm GK107 L2 invalidation only for wake
  drm/nouveau: flush and invalidate GK107 L2 after VRAM restoration

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 .../drm/nouveau/include/nvkm/subdev/instmem.h |   2 +
 .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h |   2 +
 .../gpu/drm/nouveau/include/nvkm/subdev/mmu.h |   1 +
 drivers/gpu/drm/nouveau/nouveau_bo.c          | 217 ++++++++-
 drivers/gpu/drm/nouveau/nouveau_bo.h          |  10 +
 drivers/gpu/drm/nouveau/nouveau_debugfs.c     |  19 +
 drivers/gpu/drm/nouveau/nouveau_display.c     |   1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         |  78 +++-
 drivers/gpu/drm/nouveau/nouveau_drv.h         |   3 +
 .../drm/nouveau/nouveau_suspend_snapshot.c    | 420 ++++++++++++++++++
 .../drm/nouveau/nouveau_suspend_snapshot.h    |  14 +
 drivers/gpu/drm/nouveau/nouveau_uvmm.c        |   5 +-
 .../gpu/drm/nouveau/nvkm/engine/gr/gf100.c    |   9 +-
 .../drm/nouveau/nvkm/subdev/instmem/base.c    |   7 +-
 .../drm/nouveau/nvkm/subdev/instmem/nv04.c    | 112 ++++-
 .../drm/nouveau/nvkm/subdev/instmem/priv.h    |   1 +
 .../gpu/drm/nouveau/nvkm/subdev/ltc/base.c    |   6 +
 .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c   |  47 +-
 .../drm/nouveau/nvkm/subdev/mmu/vmmgf100.c    |  20 +
 20 files changed, 950 insertions(+), 25 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
 create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h

--=20
2.55.0
