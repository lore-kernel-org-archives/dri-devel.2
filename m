Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7278606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=kl/UznEM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC04E112548;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49EFA10ED1E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:37:09 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c55e81a4f7aso185619966b.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352627; cv=none;
 d=google.com; s=arc-20260327;
 b=TDkoE3ix/UdWBcKmKZ76UwWeb8lFRv1FyukXkPf9NObHnB9jpwkup/h22mCwJzLeki
 LOXiS3AzSnH8hQXb2bNbGMKTCWc7/5V752N5/9MU79JaoiyMlMYtSrtA8ZqHxw62+sAX
 4QWtdDRoWtVbTIrjpxDsX8aO8+sE+AEq62ydPSBPXegkc/LMsBvdOhhIzWEcJxJx0yKH
 Yev3HQGnCZURMQu4WvZ6Ekkbph1tESZyc0ub0TqpFIIgfLIQMW1MGc7flfip585Qiwk2
 Wl6ffbuBaL8H/4c4yo8RUCzIIxk3GfBxvoz2mVFEIrE8jHeqvQLIUSmoeHczL9o/tywE
 Un2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 fh=0DCgA/6MaZ2r5PLfZKnrBTd54HMZosTZSX2jAMPFcok=;
 b=rEGtH8SyupXF7O+jElVeAh7aBZWlRLo7oTvx6SZ5N6UZz4VR1szwgZuVoUmM2O0Iay
 DcsiZxTjKtzsn373hafckJlREOuNvZuxbd39w3WnZhHpxU2Vg4+Pi2sQugKDhOxhMkFr
 Jd3bFFBHuaDJi9yMIzQ+NPvvfSkSoiMMEs5aidxyK6ermshdywXZ9SeB1jSxSKeqChs8
 0J/kRayQhvkIrc5/1Sydgz7g8AVvQumiNGTq6bpeBcgB9ccZwEzhqlt+nIGlu8d0h3Kr
 s9wo/IDTxbuMI3cXa/14z5M/uH9M4cEmCgU5z41hDXn1cJRgoiD1KbE/nwXp044zMWeg
 KLBg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797352627; x=1797957427; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 b=kl/UznEMmSRuHSCA1wD5skEwPz0h/Ovj9FZ9tOYa82sfS1HZVH5fCL+U/h0xJHW6Qh
 UMv72Bb1My13LXbPr2PLDvAwKP4kATFnHd7oJeml4UUkwsX7V36nvbifY3WG44T0Hc/y
 RtJDB+eb7Vp1WYGNVmJhFNkYWGB6TfArTsFl7p92Dlo8MozXiEpQ/7Ndb3ZEYOJ2KZ0Y
 nZ0dYSLGQ4AP19CWxZOZBCZ+xAk/VFMf3oiPGjVqytXnMAKZLgsxFkVes0/Ewhmwe7am
 ade/SaW1r46/Cq/Ks6ZCB3CZvhw4MKp6uOLK7fbm+VmMCI4K8H1+g9dhYo0JZFKgImdd
 Rgdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352627; x=1797957427;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 b=capfWgpiFNtQVu45+P4gDCCm1iTHvlvlpKPKxDdY5R4Meb9FBUlyuns5WoqDY9bIfi
 2Hm+1tInsdYngh2Kp4liZ/EdMp0etczq09JSjfupASIg7WYF4uyoSHnuUXwi2EDloQj5
 +r/k9vd7gpYinSZcAtNebTl5OWKaCPc/2WL//XuBvnNBE5hf3CCb/zPYGPCmFc8hZRlh
 p+VY1NtuwDGaUDvROtgX99U444qZJqFI+1sxX+vc72UtX+cQWA/QvmTR49iHJSq7ZE1f
 6WkTANmKBM4qZr5pWmTz8okXnGVSi1HTR8ueabp3FJg+MI7UrjJ8SVpe0//x1P3UV3WP
 q4rQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHP21K+cZQU1AxbI/KFbs4bLzicj8IXtBCQHYXTy2kkpWMNTBZ/xvXt9p4YFtWnXPMQR5nm5P5XOfc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+V8sH9QpefZddgjzuHrxcO86dDTdxyYFwrQv3FPYMrd3WixK93
 GnwqS8ukA5SfjOiHCNPHRQUhb62SWLKov4moDO/jsDJXYV/qzdfYR355dTgv3LzKSluNv9b0cfC
 AJnFruXQELLBrL7nEhoHx7RlK5dL6dryf6bmBujLo
X-Gm-Gg: AZFdTZfiIbKn+CFu38GdypBWe99JGvD+k00FDeVkKrBDRqAe++9tiHcnNIjQX+FL6a0
 GofEnwzlwLQjpSPmbsD4r0N5fA9zhSCXMv6NhCt1Kmvz2nLpjK8gOt6/cbybgjGBQgy/qYqpHLR
 xP9LCH6Snj+QLS/NcotLUGBfwMMHbjBX01wNynX3Uz6E9V8oLHcweYNGQpp6iVXWV245mWxLatx
 hre4YpacHqfihXsTR0Et184prEgGKVeeXdZ6zcSxScYtC9iOi6Q9aTNMW+IsymjL0VfleFExvPL
 q4ct4vjU16Nmde39UmzCBD2qsE6vgqgDTi7nyLkKvJXhLg6glVHGVTi8P3O6H6NHIFytGWQS86n
 UfaH2v4zHPsxCXzQ1CuHFstDqkkccoY993a4qM7pvklMk/mRPurq31d7z6JDqfnvvU5yIFM/9s+
 Qxop833V6fYqL1MmVG2SlBf/PEQgDcVdyIkBeShoN7D96odsHA8m5DDNw=
X-Received: by 2002:a17:906:4fd2:b0:c55:90dd:4ab2 with SMTP id
 a640c23a62f3a-c566e261253mr15414266b.3.1797352626738; Tue, 15 Dec 2026
 08:37:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com>
In-Reply-To: <ayFkUqImPsDgcfkU@intel.com>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Tue, 15 Dec 2026 17:36:54 +0100
X-Gm-Features: Aa3M54qAEJJMxjfPPkVaNhv0DlhhK70aJtldoGgPjzYwOuHSRG8neO82bB-BNvc
Message-ID: <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
To: ville.syrjala@linux.intel.com
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com, 
 joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com, 
 simona@ffwll.ch, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:01:22PM +0200, Ville Syrj=C3=A4l=C3=A4 wrote:
> We're not going to add these kind of fastset hacks back. They are
> basically unmaintainable. The correct solution would be to actually
> implement proper SSC support.

Hi Ville,

Thanks for looking at it. Understood, no more fastset special cases.

I'd like to add proper SSC support for eDP on the SKL DPLLs instead:
set DPLL_CTRL1_SSC, account for the downspread in the M/N values, and
set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL. Then the state that i915
computes is the same as what the GOP programs.

Which signal should decide when to enable it? On this laptop the GOP
enables SSC, but the VBT has lvds_use_ssc 0, so intel_panel_use_ssc()
(what intel_cx0pll_update_ssc() checks) is false. The panel sets
DP_MAX_DOWNSPREAD_0_5. The VBT general features block also has
dp_ssc_enable, which i915 doesn't read today. Should it be that bit,
the DPCD bit, or both?

Thanks,
Andr=C3=A9
