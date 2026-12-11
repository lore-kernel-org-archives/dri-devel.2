Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1774E606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDdpoJ8K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01B8810E060;
	Fri, 11 Dec 2026 05:16:56 +0000 (UTC)
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com
 [209.85.222.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75FCF10E06C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:16:49 +0000 (UTC)
Received: by mail-qk1-f173.google.com with SMTP id
 af79cd13be357-94961ed97bcso58658085a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:16:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796966208; cv=none;
 d=google.com; s=arc-20260327;
 b=FpklaM25yC6xLsgLA+dMAzd+XZ/SaHpumuHg59JAlfFWVSIT19ODwW4Ta0xh3Pgx2w
 Us7cFSRNDzTf5zSWrQ+pmcosvitJ8sCB7QJrPl+tOhS4/Pm/JHQBVLnGssclL5+XmQHN
 yfPnxsAWes6dCLqHzGaWWGtgJ59uxCCqO1nIBw6GFPBjuqPqQLlOvPxn2U6BfGzWNn5z
 E7G5mv/NpPA/bwyvWqrVEFqF9vGilDcfLA9Qn3+YyYx/mBQYT7fMqj5r4wI/+QqFY9py
 vkF6SNOtplqQEH39Uax//CM2UR11rrHybWvQDhiKGTaZPbBn6aSCUOGfVbKdcoy2JUfz
 9JPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
 fh=wmXgqbYIrg+uj27+FKzKoL7M9kUc2x+khaMrCswfd0w=;
 b=A0WVJzV8+SCgy8Wm0KqBDcI0a3i6L8rhNrAChaocSkoh2UmTNkI/pYiARshaU7d9El
 YD4Zp2E0oKyKYuwnqr6ysr6affb8yMLEuC3KOPTyQVC2eV9k29sUyBzlebsItG72eiaW
 jdh64E+iYqoFDUZhU+QbnlCkPGuzRVlM+BUyBhNIWBy7WbWgmJtSbrgesLREwrEPiUtK
 5miJmS/0GxxXjafwzJxbBO5VkVPiN+emM5yHqym3d2Q1J6pl8NXeBiz7e8L4Q1Ox532i
 cS4ySb5sUDaVBI5xf6zzrqENE+VsFbFUahrvVmwid2s9uL6myoFytCwd08pBK3WoATBe
 +Upg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796966208; x=1797571008; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
 b=EDdpoJ8KdNXdnhlFwzX9IHX3jjx4mLKJeKj1dF+LehenbA8uBr8ag7BctpIRFvHaoz
 i5x9J0EhWfaneGrOkhlWVIEjl8Au3/F99AhmkI4R+pQlz/mkIW437Gb1NAuro7iSpT7C
 /u/EkIGfZZgebkxJXZxfaUtLC/9rX/wwyBpR8jlRXi5oqkgBWj8BfGMTPoFBYPcOdae3
 Z6szxOMPNMLCx0nJ6pF+vplVpUpuMz2x5/nYAqFd1Ugg+lE4HpgeUbkSP81AWqzYLIkS
 j2Y1XI9JKQSrZybfcyhqfL40WLfwWMA6vSRzjp5Z7VaLvGyBgFyl7+me0VYfp78M1HV8
 0AIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796966208; x=1797571008;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
 b=S8W7PSl+Ww3BX31Hps1v5lRFz2ctBFdG3+bGwKvQcSW3kfa9+Jw4X5OFC/VAED3lLU
 rr48BILv5r/x6nvfHSf/SCj/4Zv3D+4bWqV0E6m672H7Pcuir92vukthmdmIx2jPoyRK
 7YVFM7PF8WFI9zwhhnTDNOF3Sg9DCmvdqWzZx3YOVWE2fymiHKE3hDM0rHlxhb6671zv
 VRRQ5tnPcBV7UKcCWcW0TFdd6nw4hEr3uWiJUz8yUxqIQ9HmUhWuZOydIDiUso1p46i/
 7IC/xYxPFFWiq+SxtUOjDqlj87dfsTko8p3B8lIMN/JYzZUXRyBJNbSgy3Sow5SJtD58
 vNsA==
X-Forwarded-Encrypted: i=1;
 AL+hErHHzQ3EIIy3Hw/JWaZzg59Bsxyhr3F1bIGEZ5X1PB8I0G3BCJaPrzTXesTY0NATecAYNrJhQwC3fy8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+K/kgAB45UcRMO4NG+ENoNfrJvFaoX3L6uqWuuz8yH+GI5vWuO
 m5cPPf1e+WRVcnZV7voIiLs6ZURkL1UOOuWo2ez/3qxOBRikZHz25H/IIOWE4T5mDn+0sWFJsd1
 +Pu9iupIFjCoKkwISQjE5yXc8ZS12+Xk=
X-Gm-Gg: AZFdTZcMxGxVxDKU2BtE9ZRhA2eIU9Fy89xkR3KpWU0hWmca/WMJYNGmzz5wWL8zd6i
 VVyw0KummBJeJcoaO1HX0fc/u2bJOStxWmS58VGNJeL9ELCyp4lZAnsCkw/8Vyzv5Ff2VhDWjOO
 73ieJs4k/QwRmgd0FjqUTsDeuG01nf/csa8OdfvaZdSHTC8IWSxJkH1HRGU64tRzDCGhQbIyYc2
 EesSO7XmUgJZWdrmOT3lzgAOVAHxM/knV6ehzNt9RkxMIF5AXOeIJu7xbOEsT1T36prRmFCKCVX
 H7CC0fgxfzY6EFX3YLOwYwyJ4+AQddb4zN0c5cDQ9Bkk54cDBcmJI5hMFrvQCEf7M8QMd2rDwvK
 +TkpVXfnPaD5sWjTcnJThS8mfgGKqLLtj9D33cc57bO2l45kCpSVJH7164ktkjoz/5uN1Nag4av
 crfDyIaOBQfs47hyGcTwb4jw==
X-Received: by 2002:a05:620a:6cc2:b0:93c:7040:bf7b with SMTP id
 af79cd13be357-94ae6aa8021mr205680185a.9.1796966208329; Thu, 10 Dec 2026
 21:16:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
 <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com>
 <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
In-Reply-To: <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 15:16:35 +1000
X-Gm-Features: Aa3M54pTjYqXPLqXo-1n_84Bmh3Padf4l7iw5u6w96TRVZK-XWPhRGtU2xodZtA
Message-ID: <CAPM=9twf95G-OdLutU78nfJNd7y=z4MM1toGXHzNWaK_UEPjXA@mail.gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-tegra@vger.kernel.org, Lyude Paul <lyude@redhat.com>, 
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, Thierry Reding <treding@nvidia.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 18:31, Mikko Perttunen <mperttunen@nvidia.com> wrote:
>
> On Monday, December 7, 2026 2:25=E2=80=AFPM Dave Airlie wrote:
> > On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> wr=
ote:
> > > This series adds support for the GV11B GPU on the Tegra194 SoC.
> > >
> > > - Patches 1-2 fix GV100 fault decoding.
> > > - Patches 3-5 address programming of non-VRAM aperture IDs.
> > > - Patches 6-10 update CPU coherency setup and allow use of coherent
> > >   memory for USERD.
> > > - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> > > - Patch 14 adds the GV11B chipset and MMU configuration and lets the
> > >   Tegra suspend and resume callbacks skip devfreq on GV11B.
> > > - Patches 15-17 boot the ACR loader and PMU firmware, and have the
> > >   FECS/GPCCS/GR setup.
> > > - Patches 18-19 complete the Tegra platform configuration for GV11B.
> >
> > I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next.
> > I already had 9 in a local tree for spark,
> >
> > I think 1 just needs some fixes from Sashiko for turing if needed?
>
> I don't expect it to break anything for Turing -- looking at official
> headers the engine IDs don't have the high bit set unlike what Sashiko
> suggests.
>
> OTOH, it's also not really for this series. I'm planning to send other
> fixes later so I can add the missing Turing path changes to the patch
> and respin later.
>
> The same applies to the other Sashiko findings; they shouldn't break any
> existing platform and I think they are better addressed with separate
> fix patches rather than changing the patches in this series.

Okay I've pushed every patch in this series to the 7.6 -next queue
except the last one and the precursor from Sascha,

If we can work out the plan to land that, then we can push the enable
one, if you feel we can push the enable one with the clock fix, I'm
also okay to do it.

Dave.
