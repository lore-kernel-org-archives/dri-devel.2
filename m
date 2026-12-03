Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB294606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMOGyTtp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2020610EA21;
	Thu,  3 Dec 2026 03:51:27 +0000 (UTC)
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com
 [209.85.219.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59B3110EA21
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 03:51:20 +0000 (UTC)
Received: by mail-qv1-f42.google.com with SMTP id
 6a1803df08f44-921d2f3d65dso4291126d6.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 19:51:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269879; cv=none;
 d=google.com; s=arc-20260327;
 b=gCuSwNEHuiddsE75h37nDQ6rWStA4fiIZcrZIQjiTHeyOveGF1G1T/qWFwEEvJNEXF
 NIZgDsAFBukrw5S+XhEpMnvJLnQ+hgS8h6fruOY7qR9ND8tKu4LOK6/l01rcFgvylUo5
 dQZBJ4TNIUav/zBVc11g3DeCVdasaze7YgBwdpbGqnS4Dkwtg/Zx3AFiX8ltfnrWo4aI
 fvWLwj+fGJVmnpEftWFvFZgNMY9a4Fk/YJhZSbnxzh5J/ybtwxD0qIsUD2DDufou0Ran
 w8x9vR6JTtWmoSsF/YgyJpu7UVfXdkW+/5qwL2Y3qDBpUL/+1mn8gzLd9je9zY4ZfYJ+
 AhoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
 fh=11TXn76n53cG3QSCiu426RJBt1b9AsqYCOsKCCS8YEY=;
 b=hLXTkj8IHEsYVWk3CZ2/xujUYs1vVpP8Dq+WSX7AMWggo90XRZx7W7ST8oYpbLaj6g
 rE0Mne+BjhH4HgGwfy9RIUzzYCwjqB2KTS5GRuUQi7op5VePzKXMqfaMKnnO0U6XG9zU
 oJg3565B8iFvkUNC+Oyf7tNg3wv61VbU+7iFqvlqHnDADTG9E6KqzB6zd/yFJslSn5Ku
 gU0CZ9Q6iWbQThgZlFHh79ydKLPMQrkYbEKA4RFHY6275+c09GtmW1Sxi+9N/+aVSjUy
 1h+5ReTd3oe+bB7PTS2FHLabp38rv4bUUCKK2vJZie0Z1r/PynoMVi0EI6aKYLW2fgro
 IbJw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796269879; x=1796874679; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
 b=FMOGyTtpwkLwl7hzWVGWLw7X8UrQa2ZXHqQ8yRYDGqGgAJsCyVG9TfmGH0+2ABa+KJ
 5JYtJXaodwU0kaF7G/pRLtA6rPmZSMeJxI1zbWWJAgdLzJm0v16HztdHziLqLY5enlUD
 18cyjM4Iyft4pzX0FimkU4CjGXU+A+E2e1oiwRANAXZkobzvbRPRFjKRpYUF0LPg5mar
 96KrBtUwOwvUp5qq2Tq+H2XO1Bd3AzSPTCGkEdogL7E25MfvYcP2UcnydxXArKufch8T
 90IAIuNR26fD/ZjkEJyPfa3F53e4LmtGpIvcWAsSJ+I4h4zL8Se90SAkkR/7iBsLAOnn
 e9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796269879; x=1796874679;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
 b=peMwkY5qXxsu0sLkLqKYj0vh7BoTXicxYi3c/wp1mH5lllTMH3n4uMpLuLX38Nk74z
 BDiABzlFEHySacyzYzXv844isgTXybEVomooQPzqPSV0Moj2OtW4Kc4k0in+3uNmSYeQ
 yAQIUJl/jXT4A5DvYThULTadUIQnIupY4fOEv1vtGm5lNKTU6X8zVg38ci/cz9MRrU41
 OSeROpFktdssIkGOOY72Ix653xwru9H0Id8pWifu5tCuSKNpNQ0iB/EO5HNcdWlr5tMZ
 3f5nV3wEO83nRRqCko/1ugWOJQdeJ5umppF6xTGp3zNe2+tIePTaecfjkEW4p6AnIKXw
 VI4A==
X-Forwarded-Encrypted: i=1;
 AL+hErHRqzAB/UmZHmEJzUNW46/i5UDBx2V8o3IPX6RHAtLjffISOK4sF8dQibJwr5tQDg7BWUsWv5Dng8Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ImIKgvtRfduz65yObOptEjpTiR/2MUkpNcPXJKFXNbxCCoIzW
 GEU0bYDVRUUUc6Vgu/9vkeEDNplVCFOdFEEkH7lZZxR+BXqcE7VVBijWG5xRD9NQmNFW+ltBsfG
 sws5n6KLMFS7xHNu91r3I1pfwU9Pd1PI=
X-Gm-Gg: AZFdTZdYfBzF8/EHy5pmdUWnibi/HUjIfpfuF9bkHMGKK8F8XubwlIIwNAH+Sm0Or3H
 fvDu1qNo1CZnSJ/U76N3YVMjZDrMGhfxOP7oxYXGFv2XRh20ugVm0vr+KQ7E9zJAqF+dvfwnpHz
 lmGiN18IGrszTQ4pKZfLuWfTS7YRdh4PaLUCf7BQr448I8WEE89eechcogpgSLPlQdVfP0OXLKc
 iJJeD4T9VxvcPTUcd/VobzQCZAf7/iThOoBbBJFwoIEV5/lWqFkLpqhIBDivbxchNAG1wrxf0k2
 Io4jASqlJkYehZCLLyioqeZgyirZoGS4kTk4DDFDninu4CACl+cpYCdnEmh5m8/GjUt/7nkMbMo
 5fJn9Ot+yUP7mYsJ6SpF8Lv8uzDEbqCCDRB7xZMGdrG1Tonn3r2xZZ2faISmR5maXY8jSvNtJmU
 7gqo72nXespHRbBwV+iFjDJw==
X-Received: by 2002:a05:6214:f09:b0:921:167f:740 with SMTP id
 6a1803df08f44-92134988d40mr818989006d6.2.1796269879273; Wed, 02 Dec 2026
 19:51:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-nova-nouveau-gsp-v3-0-e1440479ded6@redhat.com>
 <20261124-nova-nouveau-gsp-v3-2-e1440479ded6@redhat.com>
 <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
In-Reply-To: <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:51:07 +1000
X-Gm-Features: Aa3M54r3ocOznxEaGi59s1nEsP2qp8V3bcSuDoPzJ7li1ecScFdceZUZgXMiLa4
Message-ID: <CAPM=9ty4D=Puo4C5-B9fDtGNSu52h-ZUQgaiNBcw0LeXxfh6Dg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] nova-core: only bind to GPUs when explicitly
 requested
To: Gary Guo <gary@garyguo.net>
Cc: airlied@redhat.com, Lyude Paul <lyude@redhat.com>, 
 Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, nova-gpu@lists.linux.dev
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 00:26, Gary Guo <gary@garyguo.net> wrote:
>
> On Tue Nov 24, 2026 at 5:50 AM GMT, Dave Airlie via B4 Relay wrote:
> > From: Dave Airlie <airlied@redhat.com>
> >
> > nova-core currently binds to every NVIDIA GPU it supports
> > (GSP-capable, Turing and later GPUs), competing with nouveau for the
> > same devices.
> >
> > Add the NOVA_CORE_BIND_GSP Kconfig option (default n) and a bind_gsp
> > module parameter, defaulting to the Kconfig value and able to override
> > it in both directions. Unless one of them requests binding, probe()
> > rejects the GPU with -ENODEV and leaves the device to other drivers,
> > such as nouveau. The PCI driver still registers, so module autoloading
> > via modalias keeps working when binding is disabled.
> >
> > Signed-off-by: Dave Airlie <airlied@redhat.com>
> > ---
> >  drivers/gpu/nova-core/Kconfig      | 21 +++++++++++++++++++++
> >  drivers/gpu/nova-core/driver.rs    |  4 ++++
> >  drivers/gpu/nova-core/nova_core.rs | 23 +++++++++++++++++++++++
> >  3 files changed, 48 insertions(+)
> >
> > diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
> > index 2e11e46c99c7..058742d50692 100644
> > --- a/drivers/gpu/nova-core/Kconfig
> > +++ b/drivers/gpu/nova-core/Kconfig
> > @@ -30,3 +30,24 @@ config NOVA_CORE_SELFTESTS
> >         logs its failure and lets the probe continue.
> >
> >         If unsure, say N.
> > +
> > +config NOVA_CORE_BIND_GSP
> > +     bool "Make nova-core the default driver for GSP-capable GPUs"
> > +     depends on NOVA_CORE
> > +     default n
>
> Quite a few distros have script that automatically select Y regardless defaults.
> What about just using !NOUVEAU_CORE_BIND_GSP?
>
> > +     help
> > +       Make nova-core bind to all NVIDIA GPUs it supports by default.
> > +
> > +       By default nova-core does not bind to any GPU and leaves NVIDIA
> > +       GPUs to other drivers, such as nouveau. Say Y here, or boot with
> > +       nova-core.bind_gsp=1, to make nova-core claim NVIDIA GPUs
> > +       instead.
> > +
> > +       nova-core is work in progress and may not be functional, so this
> > +       is intended for nova developers and testers only. When enabled,
> > +       nouveau must not bind to the same (GSP-capable) GPUs, i.e.
> > +       CONFIG_DRM_NOUVEAU_BIND_GSP=N or nouveau.bind_gsp=0 is required.
> > +       Otherwise both drivers compete for the same devices and
> > +       whichever is loaded first wins.
> > +
> > +       If unsure, say N.
> > diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
> > index d6bc972d47c7..e89967ef0cd5 100644
> > --- a/drivers/gpu/nova-core/driver.rs
> > +++ b/drivers/gpu/nova-core/driver.rs
> > @@ -105,6 +105,10 @@ fn probe<'bound>(
> >          dev_dbg!(pdev, "Probe Nova Core GPU driver.\n");
> >
> >          try_pin_init!(NovaCore {
> > +            _: {
> > +                crate::NovaCoreModule::check_bind_allowed(pdev)?;
> > +            },
> > +
> >              _: {
> >                  pdev.enable_device_mem()?;
> >                  pdev.set_master();
> > diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
> > index 84f777844592..483e5c1d427b 100644
> > --- a/drivers/gpu/nova-core/nova_core.rs
> > +++ b/drivers/gpu/nova-core/nova_core.rs
> > @@ -68,6 +68,25 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::Device<device::Bound>) -> &'a D
> >      }
> >  }
> >
> > +impl NovaCoreModule {
> > +    /// Check whether nova-core is allowed to bind to GPUs.
> > +    ///
> > +    /// Binding needs to be requested explicitly, either through the
> > +    /// NOVA_CORE_BIND_GSP Kconfig option or the `bind_gsp` module parameter.
> > +    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nouveau.
> > +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<device::Core<'_>>) -> Result {
> > +        if crate::module_parameters::bind_gsp.value() {
> > +            return Ok(());
> > +        }
>
> This will reject binding via sysfs, which I think should still be allowed
> despite CONFIG_NOVA_CORE_BIND_GSP. I wonder if we can support such cases just by
> setting ID table to override_only if the config option is set?
>
> If module parameter is set, then we can pci_add_dynid to add a match without
> override_only being set.
>

While I think it "should" be allowed, it's not a simple case to just make work,

the current override stuff is vfio only so we'd need to extend the PCI
override, which I think if this is something we want people can do it
later, it's over complicating this series, whose main goal is stop
distros doing stupid things, not enable users to do more stupid
things.

Dave.
