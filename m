Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147F5606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnMt9PgL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A5AE10E146;
	Fri, 11 Dec 2026 04:45:43 +0000 (UTC)
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com
 [209.85.222.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAAC910E146
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 04:45:36 +0000 (UTC)
Received: by mail-qk1-f170.google.com with SMTP id
 af79cd13be357-945e6d9ceeaso28345485a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 20:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964336; cv=none;
 d=google.com; s=arc-20260327;
 b=QN9U+Ol7LoHEs9PCHqIVWYcv2FBnsv+tLy9ZpvHEy/ZJZ+T8HL5WZrlnhbKdK4wJWQ
 x0bw8WdLL24ftnToMILc1cLIDgBfoYfpB8IYubKx33FBt/KOA8kKa5s6KKsr18AXDaWI
 STS27k3HLbe0zhC9JlVO3z2mZp6/T/6qSwJr5vJH8P6SbAk7giWOZerb12PJECzlT0M1
 QSotWJPWGlNEB1Nz6u4tvS6W2yrbmWbbjF0M42iSc65iuCFO10uEhibCJN2qE9hQGNLC
 nPqf3nzzlLYqcrUNMcNH8cwez8tQ3GCHEmd3MgDDnKGAG94868StFY4+sNj626dckIco
 SAKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
 fh=ZkWgl7LZEH8X6h8q3DTTOnDkFSrgt2Zl9XBzyRSZKAI=;
 b=XrzFTa+panEmPU89H9RoPwcpvo77p9wtz1ob7UCsG+4Y7GTR7f6D6BbqumiMabdVhY
 ocu7jJu0yFPSnTvQc4h3ime3aEKHX+NUJ/tuN0OxKjeRFrX4Ufut0AZWlfmC+6iChB/Q
 8D+1GK9X6ekDn8p7SwXOjOyL60bPvY0KPdE7dRAcQLAWRm107rI36v2uxIOEFCuSSJ3s
 yPor3kOggeh/ACAPGoyCJdLzph7/eiQYvIaWFVRZdyeE+9w7ejynZrAavxOVaptCMf/3
 W7H+Ipx8rBtA60MCBk/hAuT/ZA34b+dQks1z8tflV46R4YpbtX7M0AEtOrDjT5LWWnxe
 rS4A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796964336; x=1797569136; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
 b=tnMt9PgLN1VM95aPRcg/61RSC354/VL5JL3IybcKn8JDx1QTAT/d1Gi0kczXl19X/f
 lTxFx2iNJTCldw8F+34wRvlgyuDUd9JurfwcafM9qnOvjwuAQ9YhtTiiG4JEbttVFf9E
 MSkQhLQChDcyQmjwHmJiVEY1VLiqyJ6xBb7DmF0G/oWoxYuLHSfud41C2YFEgXYwkVz8
 Lv3xukY3AI62DIt9X+Sh6Z9jwY9kQQDKwBvK/QZPhQdXBcTZ/LOoqpFBA7l3BXA8Z/k7
 /OkS5cjP/GTzJ2hbZ9vgm9AWGydmiYt8GfDc6/XgHFBqw89eY9tYDy+tOt7tOfBfElmE
 bbDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796964336; x=1797569136;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
 b=Vnm5+Ww7eZ0hSmAWYqKyIL4PhTebqwfwaNJnN1r7mbhvc0pGj7AmScg3be+dOVsHHh
 183rL8YyV2uSvXgtVA73xeinBREbPazimqQ2212SU/a7xrK/sjyQH0eBWl0HCywWkMRR
 98509M+/0/lQjjM9+5cLXi16D/TrzOnBnVwtEmLVdRLLSjCrAArvSkiK4ZfrQwqMTYWw
 lXDJYsD8HhSlBiF8zqV0751h1yaRZnqf+4UTPHBcAnSIpK5w4RefvwaJiJaelFcKft3M
 oU/PHDVy4RWeZj0Zj8M2OPGsjRsV5+Onl9P6H7WJlSsegQWngF/Yc1TT2E5auPqOZbEa
 BvPg==
X-Forwarded-Encrypted: i=1;
 AL+hErEVjgo09mcOWYoRSkncpsy4uM8uCVrxwKrqYp+9QvjgPdPHAnBsbnpVaBej6I1llfoNV+OjIWy7YRM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/oB4PvveUxKIoK8WRqizL9LVjFOFoyGixK+jPwcwUBa2dsPivi
 Aexde5l16n4XMscIYNIFtiPgLFCvueiqdt04Hm0zeTxqc3Nhq7MCSzizKgdQLxgPRTbuC6MQsy3
 xMihEe4hG/6uGmjfIBRSuCk8e3nKZWIw=
X-Gm-Gg: AZFdTZciwI7iWayQ6gumHYQ20ZeP2rcwVq4xt9n89hCrBa8y8sDEhNc1Q+WVA0b/8S5
 Dg4TiISnGi+mMSkXMQqqImOydmck8jfFIQJIPjlWoVbWJJCQgdeSpNrtK/NH9m47qkFK00yo1qC
 9zlJZFOeX72pyfKDRMHhfaZTkNKD8258H/cFhZgQNQm4PQBIv/lQM2gZk9ktiz0y5KqEdOicUvk
 GbvuDOHEXBXjv5MPBMxiukVWToxTyrY1W7J4FYdpOSkV4E/eK8KD7EkYuJ+/dYQ+5/ThTnAdljx
 hsNbsh+atIkJby6h8fICUgtIpFKkKRt7seASnU/dD5p0ilEBfdAwSdGCdZf8RxokXrjzdeFsd+7
 PKWc+ocq0uo/JDvMgK6boXzeefw8vrve84UX7y7UqO4qNhEqn9eQbbyh3Of16UlziuJYW7YF9Lv
 opp+63wqnusOSZRVi358lqiw==
X-Received: by 2002:a05:620a:2941:b0:949:7920:9d09 with SMTP id
 af79cd13be357-94ae6ce4e07mr205663285a.35.1796964335614; Thu, 10 Dec 2026
 20:45:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016160700.3831336-1-sashal@kernel.org>
 <20261016160700.3831336-7-sashal@kernel.org>
 <vaif4BJtRCizzGlGyucUTw@nvidia.com>
In-Reply-To: <vaif4BJtRCizzGlGyucUTw@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 14:45:22 +1000
X-Gm-Features: Aa3M54qPbfs_gokrQ6DKYEa9gXdnopLHe6erhK9t1w0x9X5JPyDzKLdNQF0m2-A
Message-ID: <CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Sasha Levin <sashal@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Aaron Kling <webgeek1234@gmail.com>, 
 Diogo Ivo <diogo.ivo@bootlin.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 at 17:09, Mikko Perttunen <mperttunen@nvidia.com> wrote=
:
>
> On Saturday, October 17, 2026 1:06=E2=80=AFAM Sasha Levin wrote:
> > Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> > ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
> > bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
> > (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> > 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
> > nvkm_device_ctor() stall until an asynchronous SError. How often depend=
s
> > on the board; one board fails on every boot.
> >
> > nouveau powers the GPU up with the fuse clock gated: since commit
> > 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fus=
e
> > driver only enables that clock around its own fuse reads. NVIDIA's
> > downstream nvgpu driver enables the fuse clock along with the other GPU
> > clocks whenever the GPU is powered. Do the same: take an optional "fuse=
"
> > clock and keep it enabled from before the GPU rail is turned on until
> > after it is turned off. The clock is optional so that device trees that
> > lack it keep working as before.
> >
> > Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> > this patch, the GPU failed to come up in 27 of 109 boots; with it, in 1=
1
> > of 291, none of them with a garbage BOOT_0. On the board that failed on
> > every boot, 38 of 40 boots now succeed. The remaining failures are
> > mostly a register read that stalls until an SError; wherever the consol=
e
> > shows when, nouveau had already finished probing. Such stalls also occu=
r
> > without this patch and are a separate problem. The Jetson Nano, which
> > shares the Tegra210 GPU node, still works (24 of 24 boots).
> >
> > Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> > Assisted-by: LLM
> > Signed-off-by: Sasha Levin <sashal@kernel.org>

Since the later tegra enablement seems to depend on this, is there a
plan to land it

Acked-by: Dave Airlie <airlied@redhat.com> for the nouveau bit if needed.

Dave.
