Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289A0606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=R3KtPWUG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 698661123CC;
	Wed, 16 Dec 2026 00:01:43 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 429601123CE
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:01:37 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso962051b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:01:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797379297; cv=none;
 d=google.com; s=arc-20260327;
 b=DGxecWo6utkyH8JIQpSfGCi/wM3LZxuitxl8CG6vEwoS476fCnEfmH6zPGnl42SteP
 2b5h3pyHbP0WSrZJz1VUDbnAD3Y56nVN6XT1r5ETv7cIwS7L0GnRT46UV+/djm+u2ALO
 wSUvuzgxD1ujIB/MG9I23bZC6/+LzkgFNY55c91C/BLBbTllyJVSmo2lOvtnmsEa27xw
 SPJUcXmxxY3LsmJ/ZG3vi9uGWb8lKFgiDzUZDIxf5K/9psExr2dt/+CSrGEXLWPA1Zck
 qy4LYccHBRBYw8OqOuikYokmaIcSAIqQMFmgny5Kh+m0xidsByPUd1ClbUpK1ejzPwyf
 c1Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=98v5+oDInxkR5S6id0VwLg9oz96j9UbtsKCBepGTv5c=;
 fh=otET4i0pSPJg7TVd1TeNARtHJMJlx4hnPFgk/0aaElM=;
 b=ikvvmq4JbUjU83uKbbbmA0LqUJcnWZVhGCpz7TXVcnbmAwH7EKrfNqViHGzqOJe9UN
 a9Muz2Qs/S3P4GhZu+HcGCMLh1Rc3bsVxpR1AAgGx61RX51I7Yi+NFHwtlVjypGQy0dr
 6RoSq48BqL+Ja/SJoCOsbWzCeI9luaIwKX6AbRJZPEzITEzTOX14+Jk3fKhj4y3OKrGp
 hrBYX0dhCkXQ3ysTAHTJGfBjJlb7ab25hKnPdu1yZtm9tcu3NgjXKSpOYrSRTqJSuBCB
 5uderyBs5TpRPaDjg/KAy8nKwY/dPTYpvOJGrJLDzNKIWjetPIrueeRZKm6xmlrCekMS
 hZNQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797379297; x=1797984097; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=98v5+oDInxkR5S6id0VwLg9oz96j9UbtsKCBepGTv5c=;
 b=R3KtPWUGB4cO+dppAxCHFHZhEirj7vJHL07ynf9H5ph31ObPxWP5Xrnc5t1oh0LfJU
 8dZUOl7jAy6YeffwR6Lk5fZbFq1cB1MsHPWu322GnUpzT+BlrOIbmZ9Ncm/G+aSetm8i
 RLmyIb45F2x3BDYaTR0YqccB+PLKVpxtOczynm9dGpP+ZfoAutPDU7h6tSGyECNPTv7q
 tELRrngoeNdR4d3MVufdOrJ8mtp3VyNDM5Y/r5GuFowCR7+7QlhezpzByuafVTMFMKKN
 mT56Lo+4CfWoLZh0/bMJt6BvEQW7X1tboJgBGIQpIwcq8G/AcKgipDoX0lyXCtPJRHwa
 5EtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797379297; x=1797984097;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=98v5+oDInxkR5S6id0VwLg9oz96j9UbtsKCBepGTv5c=;
 b=v6KIYa8UXMRM7nxpjpnO0DPfDt2lmrrXcMF4iFuuXxSO01wTmtgyw3RwejAhnalRln
 6aH3EaN+7vYLQNc11NF6SKjAVKXe1SSf9ss3gWPln9AO5fTB+nTMjiVEMBXZue5SM6eD
 j7IQYEoMVq7R3Kj0Dsf+SE+NiCii0VBeO/H6c4W1K0IWsxSfxkEC1A1/2SyPWeFYJb3h
 s2gAWOvcrlsQeQhh6I7cn8+nf0tk9gZUT0wiX3ZZjpq0xMijiWl2l3Usu3Docg3ACWCg
 0+maZsbliFSoi5s+a3EQ4HKCEM6E090ZSQUJQq9/KN30IWnu1anNGvbYMSfrDQG4bdt6
 jsjA==
X-Forwarded-Encrypted: i=1;
 AL+hErFDl8L08w2ZvC9PC/CpfZw+4mgiTb0CgIoFXPtI9AI7jDF9gbyv7FL7BdITO+18fs2EM7DffWW/v5s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7LA7QRilgOX2oyUBfmK6i/YYYKZHOc5bAMjFEsXCLSckRrG4Y
 Twxr1d/BLSMG1LB9uWqjIR6rPxu5Z/FMYK4HaEHOVVc4rfF3sG8AUdpB/xVrHq0X/LbOSdXCu/h
 6lb4hn8LmGRXj25ITO77gLCLygMm+NryxbUuhpAew479b602eR4F7gbJfLFy6
X-Gm-Gg: AZFdTZfvmiNUQacFiNMs19xmUGpNQ7PKheW7qiXqsQmXzfRVN5AeQzgETmPytmKBEGn
 fKNU/HBHY3pzbZfZEEeiunFxHnB4NnMfcFp9Y5UxMFrahqg7vJFBm+7tU7DzPUOLKUsEDBd+qB6
 LKarwphDQINkqTAaIahM8xwMKCBtTM8uCPZppDuz9NNI/J2QoFCS2xq1Q1tZvoBQl67ZelXGCtA
 /qcKriUEXVxutYR1ZTDBbr5iPJuqmoBkmT+awE2m07PUwrAszgGnUI3ofJWGNw6GPlseU5ulyBI
 OjIFnqoQM3wWfGtUkVm7oP3CKKCd9J0z3bcifgVF28J5qPGFynZ/R9uzsaruENkPl0Q5Aoq69SA
 zj4IDsrsNDjZ4ncxN9nPIN01uryfEo65eDiRjo/0v5Vy0CuSjVTlhWLw/iKsuiI+hbMaNJ++eqI
 mvAgXCW3Upai7aR4ZjYHlzg9RkLMCgjv/qWiG/27KxGoubbuNx
X-Received: by 2002:a17:90b:3d8f:b0:3b1:bee2:223d with SMTP id
 98e67ed59e1d1-3b9461b920fmr821425a91.53.1797379296478; Tue, 15 Dec 2026
 16:01:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215233933.51378-1-8@tle.id.au>
 <sashiko-outbox-271636@kernel.org>
In-Reply-To: <sashiko-outbox-271636@kernel.org>
From: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>
Date: Wed, 16 Dec 2026 11:01:25 +1100
X-Gm-Features: Aa3M54r_0VhRlIxK-Dd7sj1-8pmk6fSszTiqtLJFCvsGDL3UDFceFyFGmAP-Xx0
Message-ID: <CAKS5YXSNdKeP-Wvw88fmioR9gRZshZGKYROJFWak6JXXc4EDxg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000007e56e00662b4fa6c"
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000007e56e00662b4fa6c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Agreed. Aldebaran resets over the normal mailbox and does not return
early in smu_disable_dpms(), so it belongs with SMU 11 here. I will
exclude only the five MP1 versions in the next version and update the
comment and commit message.

On Wed, Dec 16, 2026 at 10:48=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/amdgpu: MP1 < 13.0.0 cutoff excludes Aldebaran (13.0.2)
>   on OPAL shutdown
> --
>
> commit 1e40aa0a451c27f69b20c7885fe8ca7a35f9b03f
> Author: Trung L=C3=AA <8@tle.id.au>
>
> drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
>
> This commit skips setting PP_MP1_STATE_UNLOAD in amdgpu_pci_shutdown() on
> PowerNV/OPAL systems for GPUs with MP1 IP version below 13.0.0 so the SMU
> does not refuse a MODE1 reset after a warm reboot without a PCIe reset.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> > index 9c14008720063..197fa65f8b0c2 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>
> [ ... ]
>
> > @@ -2595,6 +2599,25 @@ amdgpu_pci_remove(struct pci_dev *pdev)
> >       pci_wait_for_pending_transaction(pdev);
> >  }
> >
> > +/*
> > + * PrepareMp1ForUnload leaves the SMU waiting for the platform to rese=
t
> the
> > + * GPU. Where the firmware does not reset PCI devices when the machine
> is
> > + * restarted, the SMU is still in that state when the next kernel
> probes the
> > + * GPU, and before SMU 13 it then refuses the reset that the driver
> needs.
> > + *
> > + * SMU 13 and later are left alone: they rely on the unload to disable
> their
> > + * DPM features, and they request the reset through the debug mailbox.
> > + */
> > +static bool amdgpu_skip_mp1_unload_on_shutdown(struct amdgpu_device
> *adev)
> > +{
> > +#ifdef CONFIG_PPC_POWERNV
> > +     return firmware_has_feature(FW_FEATURE_OPAL) &&
> > +            amdgpu_ip_version(adev, MP1_HWIP, 0) < IP_VERSION(13, 0, 0=
);
> > +#else
> > +     return false;
> > +#endif
> > +}
>
> [Severity: Medium]
> Does the < IP_VERSION(13, 0, 0) cutoff miss Aldebaran (MP1 13.0.2)?
>
> smu_disable_dpms() returns early only for MP1 13.0.0, 13.0.7, 13.0.10,
> 14.0.2, and 14.0.3, and only those five use the debug mailbox for MODE1
> reset.
>
> Aldebaran (MP1 13.0.2) does not return early in smu_disable_dpms(), sends
> MODE1 reset over the normal SMC mailbox in aldebaran_mode1_reset(), and
> still sends PrepareMp1ForUnload in aldebaran_set_mp1_state().
>
> On a PowerNV/OPAL warm reboot without a PCIe reset, Aldebaran will still
> unload MP1 at shutdown without a debug-mailbox reset path on the next boo=
t.
> Should this check exclude only those five MP1 versions and update the
> comment and commit message accordingly?
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261215233933.51378-1-8@tle.id.au?part=3D=
1
>

--0000000000007e56e00662b4fa6c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Agreed. Aldebaran resets over the normal mailbox and does =
not return<br>early in smu_disable_dpms(), so it belongs with SMU 11 here. =
I will<br>exclude only the five MP1 versions in the next version and update=
 the<br>comment and commit message.<br></div><br><div class=3D"gmail_quote =
gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 16=
, 2026 at 10:48=E2=80=AFAM &lt;<a href=3D"mailto:sashiko-bot@kernel.org">sa=
shiko-bot@kernel.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-sty=
le:solid;border-left-color:rgb(204,204,204);padding-left:1ex">Thank you for=
 your contribution! Sashiko AI review found 1 potential<br>
issue to consider:<br>
- [Medium] drm/amdgpu: MP1 &lt; 13.0.0 cutoff excludes Aldebaran (13.0.2)<b=
r>
=C2=A0 on OPAL shutdown<br>
--<br>
<br>
commit 1e40aa0a451c27f69b20c7885fe8ca7a35f9b03f<br>
Author: Trung L=C3=AA &lt;<a href=3D"mailto:8@tle.id.au" target=3D"_blank">=
8@tle.id.au</a>&gt;<br>
<br>
drm/amdgpu: don&#39;t unload MP1 at shutdown on PowerNV before SMU 13<br>
<br>
This commit skips setting PP_MP1_STATE_UNLOAD in amdgpu_pci_shutdown() on<b=
r>
PowerNV/OPAL systems for GPUs with MP1 IP version below 13.0.0 so the SMU<b=
r>
does not refuse a MODE1 reset after a warm reboot without a PCIe reset.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_drv.c<br>
&gt; index 9c14008720063..197fa65f8b0c2 100644<br>
&gt; --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -2595,6 +2599,25 @@ amdgpu_pci_remove(struct pci_dev *pdev)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0pci_wait_for_pending_transaction(pdev);<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +/*<br>
&gt; + * PrepareMp1ForUnload leaves the SMU waiting for the platform to res=
et the<br>
&gt; + * GPU. Where the firmware does not reset PCI devices when the machin=
e is<br>
&gt; + * restarted, the SMU is still in that state when the next kernel pro=
bes the<br>
&gt; + * GPU, and before SMU 13 it then refuses the reset that the driver n=
eeds.<br>
&gt; + *<br>
&gt; + * SMU 13 and later are left alone: they rely on the unload to disabl=
e their<br>
&gt; + * DPM features, and they request the reset through the debug mailbox=
.<br>
&gt; + */<br>
&gt; +static bool amdgpu_skip_mp1_unload_on_shutdown(struct amdgpu_device *=
adev)<br>
&gt; +{<br>
&gt; +#ifdef CONFIG_PPC_POWERNV<br>
&gt; +=C2=A0 =C2=A0 =C2=A0return firmware_has_feature(FW_FEATURE_OPAL) &amp=
;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 amdgpu_ip_version(adev, MP1=
_HWIP, 0) &lt; IP_VERSION(13, 0, 0);<br>
&gt; +#else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0return false;<br>
&gt; +#endif<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Does the &lt; IP_VERSION(13, 0, 0) cutoff miss Aldebaran (MP1 13.0.2)?<br>
<br>
smu_disable_dpms() returns early only for MP1 13.0.0, 13.0.7, 13.0.10,<br>
14.0.2, and 14.0.3, and only those five use the debug mailbox for MODE1<br>
reset.<br>
<br>
Aldebaran (MP1 13.0.2) does not return early in smu_disable_dpms(), sends<b=
r>
MODE1 reset over the normal SMC mailbox in aldebaran_mode1_reset(), and<br>
still sends PrepareMp1ForUnload in aldebaran_set_mp1_state().<br>
<br>
On a PowerNV/OPAL warm reboot without a PCIe reset, Aldebaran will still<br=
>
unload MP1 at shutdown without a debug-mailbox reset path on the next boot.=
<br>
Should this check exclude only those five MP1 versions and update the<br>
comment and commit message accordingly?<br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261215=
233933.51378-1-8@tle.id.au?part=3D1" rel=3D"noreferrer" target=3D"_blank">h=
ttps://sashiko.dev/#/patchset/20261215233933.51378-1-8@tle.id.au?part=3D1</=
a><br>
</blockquote></div>

--0000000000007e56e00662b4fa6c--
