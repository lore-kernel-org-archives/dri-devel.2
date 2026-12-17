Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D319D606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZN7FzhOn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43D6A113274;
	Thu, 17 Dec 2026 17:17:29 +0000 (UTC)
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com
 [209.85.210.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98E85113259
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:17:22 +0000 (UTC)
Received: by mail-ot1-f41.google.com with SMTP id
 46e09a7af769-86156081432so116636a34.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527842; cv=none;
 d=google.com; s=arc-20260327;
 b=pAHxq5N0jhGdwaL6n4wf9jYxwxX6xJ4Uk7liGKKrmkvu0Mq15rEK0W6MpUPS6HKXvP
 CSVumA4ZPqKoNlLjUR7xbQRE1w4aaI+J9iDV7t6dMBg/9Mx6WdgsaCbpyZ3dYkXAFyPc
 gJsHRkZRnZQqLWLhCH6pefeLilct3jaz7gcK51nlx/GrTDTLGRKB5PD0s2OGxOz1wpQk
 zV72nEhkrzK7ZObO55HA3yhKjBLFTtAjbECrU8CdYlsoyaApz4mcGpe5w7tpIzF8iYj0
 0/17R6GgcrOt1eaUUHkM76HDd4nkYg7G08efnku2jT4hiOKkLUZ4s4il4C2RAH2794G3
 nmCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=nq7EaSAYt7tCHv6e66y3CWFwSyPVvfauthMWJgtqXVw=;
 fh=kjXKFlXY7PzwO9bdh5fAM+hcgYRAa1CTGmBjfuGwl0Y=;
 b=ldDrkSfE0CIiDvB9v8gN/0G61xRPpYAV7JyqosX5TdzUn7W7eMb3+WfTiiu1SVV4yw
 +fOIk1Nw8ZqVmMikSumEd70RM3v4zBEzF675CnBIki6e3HsB7/rIz4Xx7CkKW2ldYMkT
 QTsYSeL8WUE067Nn2EqdDJPp80aDYVPvfw/ygOT2ClCWz4NLgxvw5vd88r+6lEA9+Wxz
 mymjwoWNTpqNPovAhVxEbyCR4BirSE7y2yhRqUZDPgs2ilh91sSXl4Ek5ciy4b4zrcUF
 5xQ6o0BmLpZJEnQxwZlS/+7JapShynD7faBqeBqkHixOkR5FkmrWegiyEdC8WgTtyXyb
 w7VA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797527842; x=1798132642; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nq7EaSAYt7tCHv6e66y3CWFwSyPVvfauthMWJgtqXVw=;
 b=ZN7FzhOnoSM8bDW4FeYXTg0wlxv+QPlyGaR2Gb/bykxansyo3IjSQP2oXUcRNIIgs5
 djxjMX+iEDNc/JXm84JX6a1AVQ1M4aj823B8u5269fp7kFviypu8DoJ0Gsb5WwuWZnOU
 cgXA2sQIWTUVFjx9rYnVMB8aitwcslbAls4tlYkVP9M34sWqYAB1TH5tux2hgU5DjV+S
 I3Ppd04OoURHCpCinTBsTMHUnRo050iTDc6vlEMeK7ADO9ifjSVZsqlZ61wAdoJoN+0g
 kRcCw7cwRq+xc3rdosl76BseWoW8Rbpit5PWTCuQwRFQoqXhqAny0QkDX3e8BnfheIXv
 FPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797527842; x=1798132642;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nq7EaSAYt7tCHv6e66y3CWFwSyPVvfauthMWJgtqXVw=;
 b=HXArX4R/PZOOVdYs/KBUu2qOf4YTXzkjBowYUYUuJ5YpUlDI71RLmo0YNEVyVfcTXT
 lj3xxEdwjYhrbMCtpHnY+uI1zA9Lj8iRkmX9sVTCVnoY6PIrAtPcVcG/IdFNjRkVP8DY
 MoguDE7j9yr9FYRWUITZozAKPwmUHyaq78HWrWqc8MBgyfoHHmiQOos7ACeEH9DRR5QS
 +9EN5CQv1kXonNsbvGdgInLc9WfLWXuJmfqQTia0CodjWiw7VbntT7aVRzTXdqLfBYVB
 DfcZXOY//1HT9AMXkhlaD/R1E1yzjtY/l2A/zv18ogJX2G8U1uf2DA9UZ1hlTXJOVX1t
 IdRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFeUsBEoEkA2Bfn5hzd6tb0H+ZWD4Y67NtEcdgMTDQs79pknwUDZNT5ejG6vj968aaBhim0VTfJrJQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH6ajHbifKlVo5Tobrzk4uOXHlwaNkIXs+6w8aiF/Hi8zdrqWRj
 gbGYLDAqH5wVqXnFEnolvyW6FV9TBz3EOxREPtX/FRIkg4bIMXcJpmUd+B9Va+zZFLYJpt9O5l6
 96SPK0WEb+exAvkZcHDs6/cxdaLwkc7w=
X-Gm-Gg: AZFdTZftHvGIt1BEgyQO5nbMdFC9A63qcpl8tyil7HUgLr8S2t2dkTHtAthljEUBkok
 BGGlJrotca7zhu212bRCGHdUCAdqdB45BUB9zQsz6II+2wdkh/lCvsHk38gBn5ASY01FGv5CjVx
 MCOosXFx5BwVe6nhcjXqoVcVK4BFnyCt0wZ2XJ+zdaEgbtZTUvp42eaB/RaPZfUkMV1gEWltgqL
 nOR4ASbUKH/2U/00QdbOfNu3vH7RFfE8uUHyEI7ydnGFIp6eklrwNpJDNACO54y3kqOpAJLmoAs
 N3pW3AJmeD4dJ8CJeQmNURwF+04UDGs/Z0STE1VzmLYwUlodCjmZdyotyvGqt6R/W5EebjofirF
 ygpmnJbW/sHfI6qNE3ndrgW3OKdL1OKWiF0yp1KprB3fnI/F7MkVANpPwGz0qSMBJL25AprhHP7
 pBFaV+JfkQt5YKHIIAGpSwunLNkGdxJlKhaHlZfaHUiGVm2ulJLOwJ6GrL53bpXeM59IOEqOD2Z
 CU1i8eE
X-Received: by 2002:a9d:6656:0:b0:805:98ae:2160 with SMTP id
 46e09a7af769-86630526a15mr2385546a34.2.1797527841592; Thu, 17 Dec 2026
 09:17:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141613.806602-1-wirsbf@gmail.com>
 <455c3afa-9cb3-45d4-8760-9af5c33aa2d1@amd.com>
In-Reply-To: <455c3afa-9cb3-45d4-8760-9af5c33aa2d1@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 12:17:10 -0500
X-Gm-Features: Aa3M54oX7jyR75WntO7fGOAXaiY2rSatUVSw5BUwiBRxXyyH_4-ImuVyJZPZA1A
Message-ID: <CADnq5_Mh5dwOk62KP46Uj3rOxkXGK2LvbK+5fhh6NMqrYMf5dA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: fix RCU update in amdgpu_evf_mgr_rearm()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied.  Thanks!

On Thu, Dec 17, 2026 at 10:11=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/17/26 15:15, Li Sheng wrote:
> > evf_mgr->ev_fence is an __rcu pointer read concurrently via
> > dma_fence_get_rcu_safe() in amdgpu_evf_mgr_get_fence().
> >
> > In amdgpu_evf_mgr_rearm(), dma_fence_put() is called on the old fence
> > before evf_mgr->ev_fence is updated, and the pointer is assigned direct=
ly
> > without rcu_assign_pointer(). Concurrent readers can therefore observe =
a
> > zero-refcount fence still published in evf_mgr->ev_fence or observe the
> > new fence pointer before its initialization is visible.
> >
> > Use rcu_replace_pointer() to publish the new eviction fence before
> > dropping the reference to the old one.
> >
> > Fixes: 2cd7284ba54b ("drm/amdgpu: completely rework eviction fence hand=
ling v2")
> > Signed-off-by: Li Sheng <wirsbf@gmail.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> > ---
> > Notes:
> > - Split out from the earlier userq v2 series as requested by Christian =
K=C3=B6nig.
> > - Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.o (x8=
6_64, W=3D1) with 0 warnings.
> >
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drive=
rs/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> > index f8652fd05..fd298fc22 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> > @@ -123,6 +123,7 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fen=
ce_mgr *evf_mgr,
> >                        struct drm_exec *exec)
> >  {
> >       struct amdgpu_eviction_fence *ev_fence;
> > +     struct dma_fence *old;
> >       struct drm_gem_object *obj;
> >
> >       /* Create and initialize a new eviction fence */
> > @@ -138,8 +139,8 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fen=
ce_mgr *evf_mgr,
> >                        atomic_inc_return(&evf_mgr->ev_fence_seq));
> >
> >       /* Remember it for newly added BOs */
> > -     dma_fence_put(evf_mgr->ev_fence);
> > -     evf_mgr->ev_fence =3D &ev_fence->base;
> > +     old =3D rcu_replace_pointer(evf_mgr->ev_fence, &ev_fence->base, t=
rue);
> > +     dma_fence_put(old);
> >
> >       /* And add it to all existing BOs */
> >       drm_exec_for_each_locked_object(exec, obj) {
>
