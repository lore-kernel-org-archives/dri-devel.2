Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E147606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvByVOO/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37E3110F16C;
	Mon, 30 Nov 2026 15:13:08 +0000 (UTC)
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com
 [209.85.219.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2E4A10E16F
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 10:52:34 +0000 (UTC)
Received: by mail-qv1-f51.google.com with SMTP id
 6a1803df08f44-920fed989b2so90024646d6.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795949554; x=1796554354; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OeroTpmPcSqFFMvyzq2WzTdUU7P346l1wizb/BldsoU=;
 b=bvByVOO/uU+UEcgMzaJMZhLCwbnJqJ/sPWbPieIE1I1LiZCKI3sh06Zmw1HTtrtLX/
 PQ/Csp8fTLAKw7G0NTqzz8zBS9K0HvHNP/hYJvIcA24lhBoKfs/AMzGlyHHxDmozr/zM
 11l5n3cBQWDuqAPZPMelEoFhr2msCYYTtX0ckSWudDs5LVi0ENWIUgjiYuhVly/H+V1m
 9jZm6lX3OdrARJuJ6zbE5p47EwMjVMQe6ndnUjs0KpLdDSKIi/9XKccglrRIUxci0uLk
 Z9ibmdIDcL3gHLdyGZ/Lb72ggfU8g55I9Hw5NpP8AHC8a6Dt4W8e0sKE9daSgs8GDmqM
 +CRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795949554; x=1796554354;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OeroTpmPcSqFFMvyzq2WzTdUU7P346l1wizb/BldsoU=;
 b=LZym/PIhAC7aufIvoXP3JxRpy4GtDsnOhsjLhgxxv517G2LC7mQUpxyL4jKSCmQyzd
 b9G682cR91jbat3KZ4wcTzgik1e3Bc0B0LxKiWPOeX2/Fg/+EqBAYHVDl+E87/vRVkx5
 1olemRphmNWGuOV/aaAqG2XhGqE3E8WZbYr2jL485xJXUx6VzGNxanuEpVJMOngsBWEm
 /rXDwzmqGTZEWmAlY/jSCXSS1Roc/nV6J94pMEa4f7TwMouHUKZ+77kSn9TUHC/NmzXq
 FnKYfkaz5MNGkUCQ3ctlKJdGepz6syir0n8eZDCO+X+CjkMATMOzdccyBxcLPp0suJgh
 IVgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF3QSoKLlkXAaA3e6OVNKggTFqRP4hX+EpYnyIjHS5F81/ftramnUcYDJW+lnYZ+7gecIfDIE1FZ4Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/b9OvPR1OvvqLtNSjv1BUCUrtUuASey5YtC27acMbnMGrWfMRw
 j6cvCaMA+PxhABH+UY5zQbBUJ3q/D/3mzIEd1HEIrF0g3zAw+TGYIzuh
X-Gm-Gg: AZFdTZcYvqv9Y1qdAin4mwVmW24V7syxH4ri3qXcyei8BBWIvRxux66J1gPHqaiavFf
 KYTnX11HHSQuwSixRszmBPmkSQzH9J/MNWg/9PtFgJWeV7KSMxqGgbfniCMl1rsjZXJgWPSeeCr
 uSNyj9O9oYxR6NFLfuvwtndtRGXEvdoQbu0C3F0RsMFSRnHIYfAA9kN3mcMQTZF70jEwGf5lWFz
 QvFokQ2Bv1vmJXWkjoPtDvdqDknS1wlIfo53HniL3IB7K7nYXEJuaBQk2e+e66QnZSmBAhaJlSm
 IXsjTzIDfyUhPIL+qAz9VTfKOIrN8jlrXnEJg2dqVpS4uCxL+pXKXAQK+NL6iYXXbpqtaVB1pNT
 fmtVq2+YDtucU2uGW0sac+tjr+i0JIWsBWBolkr55zLx5Q38YbiXBlriQxlVnouN915R+fxXrU0
 UEARA4YOJ1WCI1qgfVSJdC9DDI6/0HVLDu3UcODnJN48+EF0Jt1Hic4QVA6TLfiLa7IrvSQxamC
 jKYVqu3kG2A8DuU0OHCiv4ZwAj0CU8ztsGTmzyg5OLnV1fe0JdfI4LXyGXXaH0D84xJFCxBl4gg
 U372YF+IYXJpXsJCinEU/TC8WszPtkim4bCVCev/DAu/c60l/z02OcsP/eHQxLmlW0b13Jetsjw
 elkJ0mjiqVyA3vRZGIxj7TG4Ktmhqo9TKsmAmrlLaUSGiYd3etw==
X-Received: by 2002:a05:6214:5085:b0:921:6cde:6f19 with SMTP id
 6a1803df08f44-9216cde7125mr315186946d6.20.1795949553701; 
 Sun, 29 Nov 2026 02:52:33 -0800 (PST)
Received: from zeppelin-x.local (dhcp-9-244-177-183.gobrightspeed.net.
 [9.244.177.183]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921349b081csm262767336d6.7.2026.11.29.02.52.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 02:52:33 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [BUG] drm/nouveau: headless un-POSTed GP104 skips DEVINIT
 (nvkm_devinit_disable returns 0) and wraps VRAM heap in gp102_ram_new()
Date: Sun, 29 Nov 2026 05:52:32 -0500
Message-ID: <179594955210.39675.16344785212874947048@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lyude, Danilo, and Nouveau developers,

While testing an actively cooled, display-less NVIDIA Tesla P4 (GP104,
PCI 10de:1bb3) behind a USB4 PCIe tunnel on an arm64 Snapdragon X Elite
host (Linux v7.3.6, no x86 BIOS / UEFI GOP POST), we hit two interacting
defects in nvkm that leave GDDR5 uninitialized and wrap the VRAM heap
calculation.

1. nvkm_devinit_disable() unconditionally returns 0, defeating
   gf100_devinit_preinit()'s display-disabled guard

In drivers/gpu/drm/nouveau/nvkm/subdev/devinit/base.c:

    u64
    nvkm_devinit_disable(struct nvkm_devinit *init)
    {
        if (init && init->func->disable)
            init->func->disable(init);

        return 0;
    }

In drivers/gpu/drm/nouveau/nvkm/subdev/devinit/gf100.c:

    if (base->post) {
        u64 disable = nvkm_devinit_disable(base);
        if (!(disable & (1ULL << NVKM_ENGINE_DISP))) {
            if (nvkm_rdvgac(device, 0, 0x00) ||
                nvkm_rdvgac(device, 0, 0x1a)) {
                base->post = false;
            }
        }
    }

Because nvkm_devinit_disable() always returns 0, the display-disabled
check !(disable & (1ULL << NVKM_ENGINE_DISP)) is always true even after
gm107_devinit_disable() calls nvkm_subdev_disable(device,
NVKM_ENGINE_DISP, 0).

On our un-POSTed Tesla P4 (clean BAR0 baseline, D0, bus mastering off,
zero PCIe/AER errors):
  - BAR0+0x000000 = 0x134000a1 (GP104)
  - BAR0+0x02240c = 0x00000000 (bit 1 clear -> base->post starts true)
  - BAR0+0x021c04 = 0x00000001 (bit 0 set -> display engine fused off)
  - BAR0+0x100ce0 = 0x00000000 (gp102_fb_vidmem_size() returns 0)

We ran an isolated, decision-only diagnostic module executing stock
gf100_devinit_preinit() + gm107_devinit_disable() + the indexed VGA
reads (returning before VGA unlock, firmware upload, FB init, or bus
mastering):
  - nvkm_devinit_disable() read fuses 0x0 / 0x1, disabled DISP, and
    returned 0.
  - nvkm_rdvgac(device, 0, 0x00) returned 0x13 from the absent display
    block.
  - gf100_devinit_preinit() flipped base->post to false, skipping VBIOS
    DEVINIT and leaving GDDR5 uninitialized ("fb: 0 MiB GDDR5").

2. Unsigned underflow in gp102_ram_new() when VRAM size < 1.25 MiB

In drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgp102.c:

    const u32 rsvd_head = ( 256 * 1024); /* vga memory */
    const u32 rsvd_tail = (1024 * 1024); /* vbios etc */
    u64 size = fb->func->vidmem.size(fb);
    ...
    return nvkm_mm_init(&(*pram)->vram, NVKM_RAM_MM_NORMAL,
                        rsvd_head >> NVKM_RAM_MM_SHIFT,
                        (size - rsvd_head - rsvd_tail) >> NVKM_RAM_MM_SHIFT,
                        1);

When gp102_fb_vidmem_size() returns 0 (or any value smaller than
rsvd_head + rsvd_tail + one NVKM_RAM_MM_SHIFT page), the unsigned
subtraction wraps (or yields 0 pages at the exact boundary).

On a stock Nouveau probe of this card, Nouveau logged "fb: 0 MiB GDDR5"
and the host reset during probe (no pstore/journal backtrace captured,
so we do not claim the wrap itself was the sole cause of the reset). On
the same card and slot, NVIDIA R580.196.11 initialized the card (7.5 GiB
NVML) and completed 6,127 verified CUDA launches over 90 seconds.

Suggested fix directions:
  - In gf100_devinit_preinit() / nvkm_devinit_disable(): check whether
    NVKM_ENGINE_DISP was actually disabled (e.g. via
    nvkm_subdev_disabled() / device->disable_mask) instead of relying on
    nvkm_devinit_disable()'s constant 0 return, so headless GPUs skip
    the VGA CRTC heuristic.
  - In gp102_ram_new(): reject size < rsvd_head + rsvd_tail +
    (1ULL << NVKM_RAM_MM_SHIFT) with -EINVAL and an nvkm_error() before
    calling nvkm_ram_new_().

Scope note: we have not yet tested a forced-POST
(nouveau.config=NvForcePost=1) probe on this card, so we cannot confirm
whether gm200_devinit_post() brings up GDDR5 once base->post stays true.

Full write-up and register readbacks:
https://github.com/fidecastro/surface-laptop-7-15in-facts/blob/main/upstream-reports/nouveau-gp104-headless-post.md

Happy to run targeted diagnostic checks or test patches on this card if
helpful.

Best regards,
Felipe Infante de Castro

Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
