Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EC4606A33F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqr3szuV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2966610E66C;
	Fri,  4 Dec 2026 16:32:18 +0000 (UTC)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com
 [209.85.161.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E62410E7D0
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:32:12 +0000 (UTC)
Received: by mail-oo1-f51.google.com with SMTP id
 006d021491bc7-71ae8568d90so41302eaf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 08:32:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401931; cv=none;
 d=google.com; s=arc-20260327;
 b=WzmqzWihjBfiCp0FFguuon2myO1yfoO1h/v+xBUGb61QozvtKL+8ktY0YMyQgNfcIv
 414r95HCbSzPawpFqcjagaglg8IhvD9ZtSmO/v+Of/8tURg3I+Rr0SzDVqg+T+N9oT+t
 gxZIDu0lbKIFItXgqsfuT5OTAmAw6+4YlsRD8lKJI/gi+T+36xrp/j1hDGCs0ZZMhiuQ
 PXeCjPs2X+2uNL7tmTMq9OU3P+5SD0PEig6TNYhdeDt8CnDa6W1Gvf9C5aMoA0lugvQ4
 RATVkKas9hGZlGt08Z5DtOG/jH80Io7d25TLNQHI+NFG2TcRe8ZZa0Ck7L3PVWXVq2Fl
 oF6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xIAKUDxe82HPV6+ZC7n17E9bPdSdwEzXh+FWVkBQo5I=;
 fh=B+wX+bAOZ/zG2gQ4CNHBvdUpizn83hMhpqEn+ZULNYE=;
 b=bFkOYCnMCPNss8SNNzUaXmR0VOLQovE8muL1HgdY2P1RM3GyMPjL2MdZWA9VL493mn
 hOj9IaorJAJUJzShs0SdelXN75vY3a8Rb9iHkvF/1+FgugdyJVj4VhKUstSrovzBoF7K
 8G7XVUrpawf6GS70EKEaDSwNhjxFszM/RjN4//IxUypkbYEEFvFH6f14biC8oRwwuvAx
 E8hkkgExzEx49V/uq+3zOuTzbSLtHGEOwxIoO/NdekUS1bor2Zzmnsie+PtqYR+K5mzO
 7uFN4blHUQ5X/Gy3uHVdMJGid6qaoNBjBQsqN+aAvkWEWiwpgFvuPnpilp2imnMGzqTE
 ZoiA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796401931; x=1797006731; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xIAKUDxe82HPV6+ZC7n17E9bPdSdwEzXh+FWVkBQo5I=;
 b=zqr3szuVqcoMBe/o+B8ysQM/wjtWaYGJYAhRki/6MU5DOgJNHWM7dyaseIseXGXoAg
 SxkCnl9oQJnovUJCl8k5GdnZV4ufPo4735l5bX0DdIN36Y1dWry9nGVV4MPp2DoGVz80
 LC2Et65jUtpmOmgoGBz7BRcrZOjQM+64nO9P3fm8AQotzrLrOkFVQWJqj7wgwIcrlZBp
 mauetbUTxci4tfmI4hQh+EoJL10Yihj4UquE5wkmXmaKYcfqloc4XT77nGDI90tQjTi3
 Jt5WnTdeaCx3eAe6wwp4PiTmuziHpE7DL6jvpCr8Klgr/dmqFR5UyIiITyCB4cfkwDC0
 yLJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401931; x=1797006731;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xIAKUDxe82HPV6+ZC7n17E9bPdSdwEzXh+FWVkBQo5I=;
 b=hA3+D8tFpPoJGKSXNVuyO5GOVCFFqSTKFzhGngwvd7JUqCvIK666R661/tOfd6NPCK
 CF/Vn680CkShmmcbViSwlkPydvMM9dx1F3TMFl9UsWv7l6UnDIiivIjjBvy9N+YzvdRM
 pPleCHNPMQoy0u1ZOA8r9TDpwayHjNeal0evTvP1OLOT7CI/J3gU3i506IT9wjGwYhyo
 G4bNAAKd/XytoaCn1LjRk1PD6taSi6p9noNHQehYLANGfW9SFWeCCRYs0TruBBbbXLHG
 a54V9xyDB7yVBCS7uWCTU8wEYVibJWPwGpZWOH/w9wAl9ruXJe23KAYydNs+d1tJ3p/w
 LqZg==
X-Forwarded-Encrypted: i=1;
 AL+hErESUu6FRa8bROx5Xczu7pZR2s48gxtsMQ9SZrG0M2Q+5cpUSzN2TPBhjspKopynbORU3WGmLVN+Ins=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9FRsgB72x+V4iaWrrUeq8eUq0aTHCaWLs63af6DTMxUMTJ3OFW
 kStG2V3bw6vPVIftb5W/3T4DCu72Un4SNWQn2RXrD9MVPgNRrx8v8RjqJsozChDAtNL+dkjtAgS
 Woe84HNzMyBsBJ7xkyX2BW4myT1wlNaN98w==
X-Gm-Gg: AZFdTZcoHhw6hyFW/g17jzFdBncVAKFDjB1jyXnPPGkl8lbwL+AN8LA5ONeat+bzeic
 3LQIssTdmcrP8kl9TtLJErDJgF3ZwvDRPqh2rV2Yre1qWVvfPxqbvW3jKY+gM/wBg0DCmnnRkkk
 b9jDFKggCazQdZJoR/Nq0UrJyV68+iPMfVgEEqUK8lNMGHqW3iXLfLIE2K7prThMQDWlnVjWwJ2
 AUOHXqd3cSQCJqV7k3kUwLbGcT2JBXLMwGFETjIELmeJY6gbb6cLn/esLIIr11ti4rMkqxuW88s
 Lrvmpwu50bOvmOnxIv18y2Z7ORFk5LFAEF1jS2JdphZUlRjFnpYoVc98ZS5Pr7AKOSRR5BnrXpc
 9AOIaUBYC5/1Q+KhjZCmD2eNuRLlPdYl1qM/qYxzA+E9vr7j0o8k6brIZ8KnmChb8OuaHWYVzrK
 Cfz/azwYhWUAVs89LglbS2i48s1rqG0T2lOA0AVS6csvOZUkmC7euY6Vv4gqM=
X-Received: by 2002:a4a:e5d1:0:b0:71a:e311:e842 with SMTP id
 006d021491bc7-71bf1f045e1mr2732908eaf.1.1796401931164; Fri, 04 Dec 2026
 08:32:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113150226.1123441-1-David.Francis@amd.com>
 <bd8a53b4-c35a-43ae-b279-2d998df42256@igalia.com>
 <CHAPR12MB99924740C50D3C5F02809A4ED6EF7C2@CHAPR12MB999247.namprd12.prod.outlook.com>
 <CHAPR12MB99924780EBEFFD3EE8F93CA2C4EF4D2@CHAPR12MB999247.namprd12.prod.outlook.com>
 <CADnq5_PCwFGgvya0JWfTjuNRFP-f+g27RYM6FXsXKDuZO-nvhQ@mail.gmail.com>
 <CHAPR12MB9992470DE20E58E24D90360629EF4A2@CHAPR12MB999247.namprd12.prod.outlook.com>
In-Reply-To: <CHAPR12MB9992470DE20E58E24D90360629EF4A2@CHAPR12MB999247.namprd12.prod.outlook.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 11:31:59 -0500
X-Gm-Features: Aa3M54rRKidJy8dSTOUuN67hjrWraYPOawcp36oHMSOsfvrv3dBNw1ypskGIa-c
Message-ID: <CADnq5_NMx7D0mnoYLi+owuSYvPkfYFHJ-=8580kO4HV5MtwXEg@mail.gmail.com>
Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
To: "Francis, David" <David.Francis@amd.com>, Dave Airlie <airlied@linux.ie>, 
 Dave Airlie <airlied@gmail.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 10:24=E2=80=AFAM Francis, David <David.Francis@amd.c=
om> wrote:
>
> >Were you wanting to merge this through the AMD tree or drm-misc?
>
> I was planning to use the AMD tree

@Dave Airlie, @Simona Vetter any objections or would you prefer this
went in via drm-misc?

Thanks,

Alex

>
> David
>
> ________________________________________
> From: Alex Deucher <alexdeucher@gmail.com>
> Sent: Thursday, December 3, 2026 4:57 PM
> To: Francis, David
> Cc: Tvrtko Ursulin; dri-devel@lists.freedesktop.org; Koenig, Christian; S=
imona Vetter
> Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
>
> On Tue, Dec 1, 2026 at 10:11=E2=80=AFAM Francis, David <David.Francis@amd=
.com> wrote:
> >
> > IGT tests for this are now merged; these changes pass those tests. If n=
o objections are raised to these changes, I will merge them.
> >
>
> Were you wanting to merge this through the AMD tree or drm-misc?
>
> Alex
>
>
> > David Francis
> >
> > ________________________________________
> > From: Francis, David <David.Francis@amd.com>
> > Sent: Monday, November 16, 2026 9:30 AM
> > To: Tvrtko Ursulin; dri-devel@lists.freedesktop.org
> > Cc: Koenig, Christian; Simona Vetter
> > Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
> >
> > >>        if (ret < 0) {
> > >>                spin_unlock(&file_priv->table_lock);
> > >> +             idr_preload_end();
> > >> +             ret =3D -EBUSY;
> > >
> > >I think this should be:
> > >
> > >if (ret =3D=3D -ENOSPC)
> > >        ret =3D -EBUSY;
> > >
> > >So -ENOMEM is passed on. With that:
> > >
> > >Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > >
> > >Regards,
> > >
> > >Tvrtko
> >
> > Thank you. Will still hold off on merge until IGT tests are merged.
> >
> > David
> >
> > ________________________________________
> > From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > Sent: Monday, November 16, 2026 5:15 AM
> > To: Francis, David; dri-devel@lists.freedesktop.org
> > Cc: Koenig, Christian; Simona Vetter
> > Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
> >
> >
> > On 13/11/2026 15:02, David Francis wrote:
> > > Make the following changes to CHANGE_HANDLE
> > > - reject new_handle =3D old_handle with -EINVAL
> > > - idr_preload before idr_alloc
> > > - reject new_handle =3D 0 with -EINVAL
> > > and re-enable it.
> > >
> > > These changes are prerequisities for the enabling of this ioctl, whic=
h was
> > > disabled over security concerns and the lack of IGT tests.
> > >
> > > For a summary of the saga so far, see
> > > https://lists.freedesktop.org/archives/dri-devel/2026-June/571890.htm=
l
> > >
> > > I hope these changes leave the ioctl in a spot where it is safe to
> > > re-enable. There are now igt tests covering all corner case behaviour
> > > and race conditions between change_handle and itself, create, free,
> > > import, and export.
> > >
> > > The new_handle =3D 0 and new_handle =3D old_handle corner cases
> > > are now -EINVAL as recommended; these are covered in the igt tests.
> > >
> > > idr_preload is now correctly called before idr_alloc.
> > >
> > > And the new handle being taken is now EBUSY instead of ENOENT.
> > >
> > > With these changes the TODO can be removed and the ioctl can be
> > > re-enabled.
> > >
> > > Accompanying IGT patch on igt-dev (currently at v4) is
> > > tests/intel: Add edge case and race condition tests for GEM_CHANGE_HA=
NDLE
> > >
> > > v2: new_handle =3D old_handle is EINVAL
> > > v3: More detailed commit message and some cleanup
> > > v4: New handle taken is now EBUSY instead of ENOSPC
> > >
> > > cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > > cc: Christian Koenig <christian.koenig@amd.com>
> > > cc: Simona Vetter <simona.vetter@ffwll.ch>
> > > Signed-off-by: David Francis <David.Francis@amd.com>
> > > ---
> > >   drivers/gpu/drm/drm_gem.c   | 33 ++++++++++++---------------------
> > >   drivers/gpu/drm/drm_ioctl.c |  3 +--
> > >   2 files changed, 13 insertions(+), 23 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
> > > index 6a86bd2a0343..0c64170f7d61 100644
> > > --- a/drivers/gpu/drm/drm_gem.c
> > > +++ b/drivers/gpu/drm/drm_gem.c
> > > @@ -1018,44 +1018,33 @@ drm_gem_open_ioctl(struct drm_device *dev, vo=
id *data,
> > >       return ret;
> > >   }
> > >
> > > -/*
> > > - * This ioctl is disabled for security reasons but also it failed
> > > - * to follow process in terms of adding testing in igt and verifying
> > > - * all the corner cases which made fixing security bugs in it even
> > > - * harder than necessary.
> > > - *
> > > - * To re-enable this ioctl
> > > - * 1. land working IGT tests in igt-gpu-tools that cover
> > > - *    all corner cases and race conditions.
> > > - * 2. handle idr_preload
> > > - * 3. handle =3D=3D 0
> > > - * 4. handle =3D=3D new_handle semantics definition.
> > > - */
> > >   int drm_gem_change_handle_ioctl(struct drm_device *dev, void *data,
> > >                               struct drm_file *file_priv)
> > >   {
> > >       struct drm_gem_change_handle *args =3D data;
> > >       struct drm_gem_object *obj;
> > > -     int new_handle, ret;
> > > +     int ret;
> > > +     u32 new_handle;
> > >
> > >       if (!drm_core_check_feature(dev, DRIVER_GEM))
> > >               return -EOPNOTSUPP;
> > >
> > > -     /* idr_alloc() limitation. */
> > > -     if (args->new_handle > INT_MAX)
> > > -             return -EINVAL;
> > >       new_handle =3D args->new_handle;
> > >
> > > -     if (args->handle =3D=3D new_handle)
> > > -             return 0;
> > > +     if (new_handle =3D=3D 0 || new_handle > INT_MAX ||
> > > +         args->handle =3D=3D new_handle)
> > > +             return -EINVAL;
> > >
> > >       mutex_lock(&file_priv->prime.lock);
> > > +     idr_preload(GFP_KERNEL);
> > >       spin_lock(&file_priv->table_lock);
> > > -     ret =3D idr_alloc(&file_priv->object_idr, NULL, new_handle, new=
_handle + 1,
> > > -                     GFP_NOWAIT);
> > > +     ret =3D idr_alloc(&file_priv->object_idr, NULL, new_handle,
> > > +                     new_handle + 1, GFP_NOWAIT);
> > >
> > >       if (ret < 0) {
> > >               spin_unlock(&file_priv->table_lock);
> > > +             idr_preload_end();
> > > +             ret =3D -EBUSY;
> >
> > I think this should be:
> >
> > if (ret =3D=3D -ENOSPC)
> >         ret =3D -EBUSY;
> >
> > So -ENOMEM is passed on. With that:
> >
> > Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> >
> > Regards,
> >
> > Tvrtko
> >
> > >               goto out_unlock;
> > >       }
> > >
> > > @@ -1063,10 +1052,12 @@ int drm_gem_change_handle_ioctl(struct drm_de=
vice *dev, void *data,
> > >       if (IS_ERR_OR_NULL(obj)) {
> > >               idr_remove(&file_priv->object_idr, new_handle);
> > >               spin_unlock(&file_priv->table_lock);
> > > +             idr_preload_end();
> > >               ret =3D -ENOENT;
> > >               goto out_unlock;
> > >       }
> > >       spin_unlock(&file_priv->table_lock);
> > > +     idr_preload_end();
> > >
> > >       if (obj->dma_buf) {
> > >               ret =3D drm_prime_add_buf_handle(&file_priv->prime, obj=
->dma_buf,
> > > diff --git a/drivers/gpu/drm/drm_ioctl.c b/drivers/gpu/drm/drm_ioctl.=
c
> > > index e2df4becce62..ff193155129e 100644
> > > --- a/drivers/gpu/drm/drm_ioctl.c
> > > +++ b/drivers/gpu/drm/drm_ioctl.c
> > > @@ -660,8 +660,7 @@ static const struct drm_ioctl_desc drm_ioctls[] =
=3D {
> > >       DRM_IOCTL_DEF(DRM_IOCTL_GEM_CLOSE, drm_gem_close_ioctl, DRM_REN=
DER_ALLOW),
> > >       DRM_IOCTL_DEF(DRM_IOCTL_GEM_FLINK, drm_gem_flink_ioctl, DRM_AUT=
H),
> > >       DRM_IOCTL_DEF(DRM_IOCTL_GEM_OPEN, drm_gem_open_ioctl, DRM_AUTH)=
,
> > > -     /* see drm_gem.c:drm_gem_change_handle_ioctl for why this is in=
valid */
> > > -     DRM_IOCTL_DEF(DRM_IOCTL_GEM_CHANGE_HANDLE, drm_invalid_op, DRM_=
RENDER_ALLOW),
> > > +     DRM_IOCTL_DEF(DRM_IOCTL_GEM_CHANGE_HANDLE, drm_gem_change_handl=
e_ioctl, DRM_RENDER_ALLOW),
> > >
> > >       DRM_IOCTL_DEF(DRM_IOCTL_MODE_GETRESOURCES, drm_mode_getresource=
s, 0),
> > >
> >
