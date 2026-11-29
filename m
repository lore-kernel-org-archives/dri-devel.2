Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453F060A2601
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 03:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIlBeUpp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93F2F10E04C;
	Sun, 29 Nov 2026 03:46:58 +0000 (UTC)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com
 [74.125.224.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66F1010E04C
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:46:52 +0000 (UTC)
Received: by mail-yx1-f53.google.com with SMTP id
 956f58d0204a3-67c24619b19so8004794d50.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 19:46:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924011; cv=none;
 d=google.com; s=arc-20260327;
 b=XvSN+s7eVgBqADWToDmWC9biy1AKEr78DdwOP4mB3YPGEt/49R4AbC2745IdS1o1/4
 KxDz2bv/r0FMxKm9M8O1omPE2wPQDsuCM18e8IeCDZzWucd+FQDy2Sy5XFp6gIFVe4K3
 jkIw33L2hFlg54Q2SLh88pxLs2M1NQJkrmd7pio9DDvA0v78F88oC6epTse3GFZ6/lIw
 GReLHsfjAzsy7L74TKf7W8uxLl3sj4/mkQbkVNF+04M3GS1g0YBBe39dKn6JOqwhxuJW
 WI+Uhtno4M1+gsWnXtXRJEPkC1kZlhiyLfs5C+y6/WQfRa+c/Q/C+sOTFnQwF7qGhqC9
 Qehg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=2QFVQkjuCxHWxyGNBfuPA/79QaRjcodXeZXmECUG0cE=;
 fh=uZ9ObRjuj4n1kAVXwmmoIRR0uDxNTllP77t2o+0bLrg=;
 b=cfZhCyN0Wyry/VEO+HAKbeIW3kfBTiyvAdFt9I4ENDyyN6ccuOvGPGzWy3equmZ4w4
 2GlLDlDFBFZtAU1XOtP4/ziVGlw36A/2A1qW6p103e+irES8YfRNps7Qgp0pW6wDWUPC
 HohB77BRwtYEwiPlBWwUkhfgqnGBSXrsTTbg8RhyBWQgy1HlbEeWKhv+H83Ix8lTpBTK
 JPJTBLtXPx8zRt/aQxq/8exsvq1OS3STyjSqiDNn+ZsMwZrHGL001GxoogUI9SCI2PzJ
 h/CFiXFt6HVMJWU9hlktGlsNMeYAS8WO2olkv9d5AqosmItEYiZn4Bph6UTXAaPByyf1
 o4aw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795924011; x=1796528811; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2QFVQkjuCxHWxyGNBfuPA/79QaRjcodXeZXmECUG0cE=;
 b=aIlBeUppKeX5Zc5IqiWf4ftyXymD/diIL+j9aYejMeISI1rZsoQYHrzF61C1li2prh
 kz6fsAWK9pI5cDrK7l7wL4fxk2Nnm0tO+E7Y+qeC2PXJKcQvXikdPUct+4+Per6Chod7
 0TwBJ3oA76TZvHDN99l7r2W48faQ040e4N4mFdQdifvD3REzFq3W2I8QsaerPXCHtCPz
 lFCp1t0jQYodc+9EGhbigAmUOTSnPUt4o7Lb8BIVeyvaXnEVvOqdLZMf/XU5SwXR9Dff
 yQvznm5QecKJ0NTOel2cErF5NPnr7ogqMvTybD/CLwg/mRsPACKtc8Wd3DWRK1enPDYq
 s0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795924011; x=1796528811;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2QFVQkjuCxHWxyGNBfuPA/79QaRjcodXeZXmECUG0cE=;
 b=qaXGKR7WGt27JMUtNpRWrVxIvKe1pFIvHd8u/Ua/x2xNTe7qNunoGLU71XMwWGA1LW
 4ezSJ45Z1xkQU3dxSlkkDSCvNzya2piNLGB4H3h3TTo4P0oDFm+LQIM4WqkYOmFKMkSm
 fqTTOqtW8mHDO5heih2eOJYFlmfxaEY7DfvSAFrpdBzijuzmFfqJyRiqH+Ih1vjcKThS
 7Tc45/ButulPT1Ie4R5rJ0VjUZLFMJop1ZLc5XVSdBktI1CyEclhtXNrKx+7AF9sOKpz
 dY7aO9RA0tsIeVsMWy9DS/ydWzyAWV5dw0W7JMI0K3UYN4YpFEsOqFQHx1eoLzim/a8U
 0qVg==
X-Forwarded-Encrypted: i=1;
 AL+hErG6C5iCNptZhywnNimJjDVepY2x92c8y+IUJCf6XxSozvT1i5lwLCfeog55/XkucxrnozSGjz0Lkm8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/USCf5HoGydwOT0XwBGgcRYUh4kbkEEfRoIIDuFXJlXLTkUxlw
 rAHemElpjGYch718zXafDFYF/2JYVnzDJRPXJHeW/xfil9u3TJ7xKOzzO5nl86oRJjG7JPYR/YY
 8TNhtzZ2vQzeKWAd7ga+dC1e8nMZ82+g=
X-Gm-Gg: AZFdTZemJm+fmD+Xmu8iiz5d77mKcV883rL4XbwNTtSEyVCqUO3dwFPkIVCXTwl5h9R
 6i3fdO4fN2S5svnL1kMhob85pJ/vcElJxqlIwAhV+InyqzSoMavmhQlc46+td0MuXMLxAsXlcwf
 bLUiS4iFTA+DXpL+zpRhEqQnc2mBgAhtd0EQ8JBnYtx/syuqf4O1hdTnUOefs7rdJ6ptKvKBRjc
 rccMm+5VwHmRiNdN7dKY9jOGt0BSX2pZBCw4fLbs/X1jbXhTJXU3PHkjO935MkYKoQ7weDDL8Xt
 5xq+3WFSYPPGjZC4CsQuw+vbgKTSCiw1FZj3dkIlYvsk0nVW7GVgEpHHKgXWW4N7rTzYtV+zKE8
 jT+1Nfd/mO21WKce/HiB5N1FPSrY1qMeC6gogyLdfwVr/O7h2NdLFsh9fNYK32P3NEucv
X-Received: by 2002:a53:bd4f:0:b0:67d:821f:5c50 with SMTP id
 956f58d0204a3-67df44952bfmr10276695d50.71.1795924011081; Sat, 28 Nov 2026
 19:46:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124222812.511867-1-eduardoprocopiogomez@gmail.com>
 <114377fd4c275215e40c3991bb935b8c41aa3d36.camel@linux.intel.com>
 <CAKL2PNo7Vp7O4FRWGPV-ZuSqk60B4xh4pXUzcgYEEdqm_sUemg@mail.gmail.com>
 <ff8167523ddaa4b6e2d59be81cb06ff663251c0e.camel@linux.intel.com>
 <CAKL2PNqdc=mLi5r87uywkQDQz2eO7hnn3=g71cgKjrv0tq4OQg@mail.gmail.com>
 <f74f2d71cc1881e5bc6f6a6e7d51cab4ce26d3f6.camel@linux.intel.com>
In-Reply-To: <f74f2d71cc1881e5bc6f6a6e7d51cab4ce26d3f6.camel@linux.intel.com>
From: "Eduardo P. Gomez" <eduardoprocopiogomez@gmail.com>
Date: Sun, 29 Nov 2026 00:46:38 -0300
X-Gm-Features: Aa3M54p1TQ3H3djO2t6fQjfeyjbOecct732K3zV4719Asemo9Muwxyck_xFZNTs
Message-ID: <CAKL2PNoLZoxFSm-kkhNYrPHY_OboiM8UcKWvpNLtZDBqW99P-w@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] drm/ttm: fix excessive idle memory retention
To: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>, 
 dri-devel@lists.freedesktop.org, Matthew Auld <matthew.auld@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
Content-Type: multipart/alternative; boundary="000000000000b9664306616224b3"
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
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b9664306616224b3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello again, Thomas! I'm still checking the cause of inactive_file
increase. I tried reading a big file on a VM and doesn't look like it's
keeping ram busy.

In other hand, working for hours in my PC surely did increase my
"Inactive(file)" reading from  /proc/meminfo.

I'm still working on it. You might be right. This might be a generalized
issue with reclaim, not TTM.



On Thu, Nov 26, 2026, 7:35 AM Thomas Hellstr=C3=B6m <
thomas.hellstrom@linux.intel.com> wrote:

> On Wed, 2026-11-25 at 16:36 -0300, Eduardo P. Gomez wrote:
> > Hi Thomas,
> >
> > > Did you actually see any instance of remaining GPUReclaim memory
> > > when OOM
> > was hit?
> >
> > Yes. Twice actually. During a userspace memory-pressure test on my 32
> > GiB
> > desktop running kernel 7.3.5 without my TTM patch, the kernel
> > reported two
> > global OOMs and killed kde-ram (the test I mentioned before) both
> > times:
> >
> >     2026-11-23 21:43:51 -0300. gpu_reclaim:10045728kB  global_oom
> >     2026-11-23 21:44:08 -0300  gpu_reclaim:10045736kB  global_oom
> >
> > About 9.58 GiB was still reported as reclaimable GPU memory at the
> > time of
> > each OOM.
> >
> > The full kernel log for the first event is here:
> > https://paste.rs/ajafn
>
> Judging from the log there is also a high number of inactive_file pages
> available that are not reclaimed.
>
> This IMO points to something odd happening with reclaim itself rather
> than something specific to the ttm pool shrinker?
>
> Thanks,
> Thomas
>

--000000000000b9664306616224b3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hello again, Thomas! I&#39;m still checking the caus=
e of inactive_file increase. I tried reading a big file on a VM and doesn&#=
39;t look like it&#39;s keeping ram busy.<div dir=3D"auto"><br></div><div d=
ir=3D"auto">In other hand, working for hours in my PC surely did increase m=
y &quot;Inactive(file)&quot; reading from=C2=A0 /proc/meminfo.</div><div di=
r=3D"auto"><br></div><div dir=3D"auto">I&#39;m still working on it. You mig=
ht be right. This might be a generalized issue with reclaim, not TTM.</div>=
<div dir=3D"auto"><br></div><br><br><div class=3D"gmail_quote gmail_quote_c=
ontainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Nov 26, 2026, 7:35 =
AM Thomas Hellstr=C3=B6m &lt;<a href=3D"mailto:thomas.hellstrom@linux.intel=
.com">thomas.hellstrom@linux.intel.com</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">On Wed, 2026-11-25 at 16:36 -0300, Eduardo P. Gomez wrot=
e:<br>
&gt; Hi Thomas,<br>
&gt; <br>
&gt; &gt; Did you actually see any instance of remaining GPUReclaim memory<=
br>
&gt; &gt; when OOM<br>
&gt; was hit?<br>
&gt; <br>
&gt; Yes. Twice actually. During a userspace memory-pressure test on my 32<=
br>
&gt; GiB<br>
&gt; desktop running kernel 7.3.5 without my TTM patch, the kernel<br>
&gt; reported two<br>
&gt; global OOMs and killed kde-ram (the test I mentioned before) both<br>
&gt; times:<br>
&gt; <br>
&gt; =C2=A0=C2=A0=C2=A0 2026-11-23 21:43:51 -0300. gpu_reclaim:10045728kB=
=C2=A0 global_oom<br>
&gt; =C2=A0=C2=A0=C2=A0 2026-11-23 21:44:08 -0300=C2=A0 gpu_reclaim:1004573=
6kB=C2=A0 global_oom<br>
&gt; <br>
&gt; About 9.58 GiB was still reported as reclaimable GPU memory at the<br>
&gt; time of<br>
&gt; each OOM.<br>
&gt; <br>
&gt; The full kernel log for the first event is here:<br>
&gt; <a href=3D"https://paste.rs/ajafn" rel=3D"noreferrer noreferrer" targe=
t=3D"_blank">https://paste.rs/ajafn</a><br>
<br>
Judging from the log there is also a high number of inactive_file pages<br>
available that are not reclaimed.<br>
<br>
This IMO points to something odd happening with reclaim itself rather<br>
than something specific to the ttm pool shrinker?<br>
<br>
Thanks,<br>
Thomas<br>
</blockquote></div></div></div>

--000000000000b9664306616224b3--
