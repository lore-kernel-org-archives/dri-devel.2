Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2DF606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 20:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTzrXJyO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78F1910E09C;
	Sun, 27 Dec 2026 20:53:17 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBA8710E1D8
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 20:53:11 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso2772776f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798404790; cv=none;
 d=google.com; s=arc-20260327;
 b=pswoQpPfJRaA2Ar6zyLkPkU2cL+1KkWGRXX/H/xL4SeUd4HM8W3SBoy/dEzmpfeOlc
 Z7ZYoesmVMR0hkXDoiQ75OwoEEs94i1B1P2z4mLXNvNFVXm2pei/qS2djpYgnWokSKNz
 WW5OT0KHABQHalaSfrE52re4lJlTycacScm9Wevpg1Bf5bOQ4+0ndQo6xz44WJh19XXL
 TxSptU5VCDajYlZ2mXlBd6+7k4tCto5nUNA+qOTNaiChPO5YAQJkDrp31jY7L83Hnggw
 PdSiR71Zn19yxToqiibSaAwn90z6vEPt4PV3vc7FHUge4aUzbkN2qCHKhjqjdHoDja3H
 NjmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
 fh=b2ug8u4ei5rONi3WLkTVywomAETV2htaMjsSmvqOqRI=;
 b=H4sFIwakWD8mimlfMoM7WoRapT0KBY89/yUnmUD+qkdzX9OpTSvNnpulZt6XGEW+xB
 XY0Gm/lMjtjOgd5Wxb0SbsZX1PLTSFmwQJWMsih6vddTqa3mDGEzvYJxW54sG3GLSqwn
 JFJOtqbKidH6++qLbue1T2MZRE/gp8nj8V2ym4MzVKomEFr6nssbIhg8F7i2vhkRheWB
 dzWuUQGREFI1ii2sXi8EoxVY0tpZBeSHTxgHx8EiUzYSHDDo+HOZb2oWJ5LOE/P0RR/s
 Ez2NECqlQoQgv3UUnr60bAmFomFCT3ricQeB65ipEGJe/QdYM//28Gyn/6iD5SbVMbBy
 hyww==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798404790; x=1799009590; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
 b=FTzrXJyOGlH6uYUfzTfLkTdPzvietRRR13z8AG+7+8/N/iZ8TuinfuzI8wX2BjYJPy
 7FSHKopoJFo7WAx7CZ22HftNRjPWZ9vfKA6b+2S0DqQfji0TAZcGs8umYmfh6da4+ygY
 2qXWSU5DD8SfkCHbjFOEsnV3wRda086yxtredKZU13imHt5G+q7wyON0mSY1kU1ElW0N
 4+tgqVI9bL4i0GE/6YU0eMrYOPrRzNTy/YrYY8lZB9qYN2IDVG3iQQF6y8MRy0m2hDVL
 Sd/74EXrF1vd82P/bpdqsgSZJ/3cS4DlMq2aBrqBVb9PaammiaSFamlDYZv9VLxZ4TNX
 r5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798404790; x=1799009590;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
 b=MsoOG0nAYysz2WZQ7E2ecsan3On99/KHZ1CGsAA7e33S88MGbBW+lrzodvMiDmKsd2
 V8amiOrTSKMV3WfgNzXBTC2o5o3b1rfWcXdh9iaQMZr6miRY0Uln1saMYwyWebnyGK4g
 5BagkLWtZQwzQSMCbAEnWi1vMbnKIN62MnWnIBUYVc6aztd4tgwV/ektEC5NbhI/rhOB
 oPQtPJe1ZU+O4TB5VizB3+3arvO7k9PePSqFkzhbiB/hyirtHrYTUmpdkEgkcZcmpStS
 mcWjyzxfQ6scyeHMssEroJXzAEFIdUE3bsfVY5tqsku9aYzUqkczHCpijxy7gJ5I1A9N
 Et5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGJlYthI92tw2W3MX3UMTt7nERRRyKfPaKVMXraNALD6r3MeMYNTz69W4feNqKiL4KJ4UZGZ32xhjg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGGFlCk7Fj6wko3wBXBPPGy0PO+xrQgjKywvIBn/6+3A7LW8osH
 z79FwTeRJRG+NzlBXYHnideoplFzJ/GnBZmgiKt2/XyPYujHhH1lUc4167R7QX6ufBdNROap1IJ
 XRv49I1icWz4OKbVXLcOv5Ay2rmImbus=
X-Gm-Gg: AZFdTZd5uotzrgygEBRM4qLcTGZRPf6x45a7FJHsBjlWZnaQdMfeHLRPpZIChBGH3Q2
 TOjsVk6HHMj8fxAzuxJc+PMWt9ZLNRD+yfwdRKzasnAnkBGd6Z7hzCfWJWlYrIwtbnGcTxK0ykI
 YIkfPpqCnhTlfeB+wXQhapwBxTov9fyvi53hZjVIaGCkpW8DC871dP2CTHi2GGkbmmSCDbkbDbW
 aoi7xKoge7raOAeUOcBcHC74K/F+amTYpl6TWNxbXe0mHIk+yfwLul06B+aujEt5nRF302tf4US
 DAm/o2Z7pg74UlMwMiRRSZhtW27PAq1Xwvln5SmkVsv5sAsXhOpbyXMtIH5oAiN7ggM0AXC5G4m
 pYL0Fp1dMoi+fiO9rvVMPRw1NS0fkDRKoTpZ0RT79M834frYdwzJ7TanohzB63vsHNj65whO+F6
 NlQcjpDURPyzKZSF09hw4uPzv9LhlxsFqSuua4
X-Received: by 2002:a05:6000:a92:b0:4ab:f0ca:853e with SMTP id
 ffacd0b85a97d-4f00af241damr21472643f8f.10.1798404789666; Sun, 27 Dec 2026
 12:53:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
In-Reply-To: <sashiko-outbox-289771@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Sun, 27 Dec 2026 21:52:58 +0100
X-Gm-Features: Aa3M54pCW7ewCpldxNR4hUrvPScxizqC4XrVFnc3a17ecIRffwRNFIpeneSeR-w
Message-ID: <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should AMDGPU_PL_DOORBELL also be removed from the AMDGPU_PTE_SYSTEM check
> immediately below?
>
> With AMDGPU_PTE_VALID cleared and AMDGPU_PTE_SYSTEM still set, a 2 MiB
> doorbell mapping passes AMDGPU_PTE_SYSTEM into amdgpu_gmc_get_vm_pde().
> gmc_v12_1_get_vm_pde() expects invalid PDEs to leave AMDGPU_PTE_SYSTEM
> clear and adds AMDGPU_PTE_SNOOPED, producing AMDGPU_VM_NORETRY_FLAGS_GFX12.

The system bit does stay set, but without the valid bit an access
through the entry still faults. On GFX12.1 the PDE then matches the
no-retry encoding, which only picks the kind of fault, and GFX12.1
always runs with noretry=1 anyway.

> On pre-Vega10 GPUs, clearing AMDGPU_PTE_VALID also skips the huge-page
> descent in amdgpu_vm_ptes_update(), writing AMDGPU_PTE_SYSTEM into a PDE
> bit that must remain 0.

With the default module parameters those chips use a 10-bit block size
and a 9-bit fragment size, so the doorbell PTE is still written at the
PTB level and never into a PDE.

If you'd rather have the entry look like a cleared one, I can drop
AMDGPU_PL_DOORBELL from the system check as well in a v2.
