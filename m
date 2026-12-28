Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A23A606A330
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UK6lmD60
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7944910E4D0;
	Mon, 28 Dec 2026 23:27:34 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CC0E10E7D1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:27:28 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso5278777f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 15:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798500446; x=1799105246; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nQqDbtqDYX7yEZNkH2/P/6y5Mf2JZF4Qg+3Sr+irhHk=;
 b=UK6lmD60SYrN302VvASgxsQJYxGNbxcyFEY9X6qLCW43pDrnUy7MwmNqSM5aohcHKw
 7KgCKJMPpzBc0v9BELZRuyEEzqkZ1ftM7HawcFoRNhPjKlcZ97JMW3nTdeiYsTRuBw2M
 dxjcfGIaNRP3fltlMeFRcmKxDowIyELOVonxE+ogpvh+FiGY5vBHTUyX4W+vo2SF/tRE
 HlJKZC1Flbltk6VW8qzyNaaPJ4m9p6q64kwEftSMrRD0W/suLOEHQJszCuEJkpJbpbcD
 JYbGNi3Oq0lhSfEfnI9Sqe/I64Vt4FZKpAiTPia+nUo5dfxU13F4JURTuQX15xLKWkmC
 kWjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798500446; x=1799105246;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nQqDbtqDYX7yEZNkH2/P/6y5Mf2JZF4Qg+3Sr+irhHk=;
 b=DZPmufM3ityCCcMqJRHJh1pgt0wvXk4hKwjy84yDpNy0x/8rVucnsJyJeT01hlJfNi
 84oGUadx++cErxT9fmjl1iSSf9KgH+bDJZUkkredesJpAL+Bn/Q4CYECPTUgx8CIGeIR
 V/0SfkDf6RQGSp6NcFgwz+k5ZRxE8K8sqHrAZjfD0n8Z4YpZfoGZjwhaoOtrzZXPWY6I
 qxUgdc/U7HOLTihMUVJ52QCUZUKJ/yNlq0KNjnjAC4oEW1mFJcstW/1wBJjnKUdg++Zv
 ipB71qrc1YJjgiCw4YVf3lIzRbOTX4i+Gfh57Fcn3nns1+OfpiSrL2luO3P9dgcagyFd
 2g3w==
X-Forwarded-Encrypted: i=1;
 AL+hErGrkjQ7qeh5j6K4rgq36rG5Iq1ENCG4oiUVcVIVXbypSDpcxlpVzx2GjyH83CbVZ9mguWOvIMjq7sU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEJ/CVW9k5E9tix36UrtHeTWI4yKMtljE37P2SiaFQ4CkcC1Gko
 OlZ5O/+MbOb1MlFYHMmgwXVQ7zCLZXpfvoWXv63yCpstmetciU6dTclQ
X-Gm-Gg: AZFdTZeXWLSJTfy53olcbVSoWZAMDkE0xb1AeKuu3t4aqogWS9D0tHiskYlW/RQMzQ1
 BcJbIK9bTDd87NZTpenurwuN9h3Q6PszPHbCo7X4ZzD2ouDFH9w8pwqLskzbU+yffFPcMWwZxVU
 hfZ39SvR0V551Dql8Smp7iYAGYSkYchNKUs91o0SRQfmmi9/12euswpR48hM4diPwaCBMdyqBdz
 Ih4N33D9GhylHNNaccbfKrLs7RJnhscVOMQ1zk85QozlhNw40Y1EJvQXXvcJoOmxKzPo2CDM/yM
 KSYspM2esEGAauW2MHcL135wbf4p5BEzkWzlAbp3V6oo8jX7Ru+z/gQmKxjP5BPNrTLXsEsNWGp
 CuApMz71Za3vO60Z/u8FhgBSIuGLt972AbZslxl5WpEGZYb4st+a5rO6q8kduP63x1qq8+f6GjB
 nbk54tKHtjGPo14nVxrJyB07E/dMz/rCLQJf8d090qxQUFtj+fCjQs0MMjv/GH6jfhVN+0y+fMu
 PN3u9LFu1L4dZWQiik5xccw+joYqlDf2QUk/NjvPOLKX/irrybw2yFIc6AT1ioQ32Ld2qZtjUXM
 cCZ7D6Ssvf1SIr8ckMyw9ABV4H8jeIMS3dpjY1+vfEwq9oc4EpMYjkRCiPbtGQ==
X-Received: by 2002:a05:6000:144f:b0:4f1:4fab:1c62 with SMTP id
 ffacd0b85a97d-4f14fab1eedmr19394451f8f.21.1798500446205; 
 Mon, 28 Dec 2026 15:27:26 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm45625154f8f.48.2026.12.28.15.27.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:27:24 -0800 (PST)
Message-ID: <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula =?UTF-8?Q?Seb=C5=91k?= <gyula.sbk@gmail.com>, 
 sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, Alex
 Deucher <alexander.deucher@amd.com>, Christian =?ISO-8859-1?Q?K=F6nig?=
 <christian.koenig@amd.com>
Date: Tue, 29 Dec 2026 00:27:22 +0100
In-Reply-To: <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-12-27 at 21:52 +0100, Gyula Seb=C5=91k wrote:
> > Should AMDGPU_PL_DOORBELL also be removed from the
> > AMDGPU_PTE_SYSTEM check
> > immediately below?
> >=20
> > With AMDGPU_PTE_VALID cleared and AMDGPU_PTE_SYSTEM still set, a 2
> > MiB
> > doorbell mapping passes AMDGPU_PTE_SYSTEM into
> > amdgpu_gmc_get_vm_pde().
> > gmc_v12_1_get_vm_pde() expects invalid PDEs to leave
> > AMDGPU_PTE_SYSTEM
> > clear and adds AMDGPU_PTE_SNOOPED, producing
> > AMDGPU_VM_NORETRY_FLAGS_GFX12.
>=20
> The system bit does stay set, but without the valid bit an access
> through the entry still faults. On GFX12.1 the PDE then matches the
> no-retry encoding, which only picks the kind of fault, and GFX12.1
> always runs with noretry=3D1 anyway.

Can you give more details why? As far as I remember, retry faults used
to be enabled by default on GFX12.1 a while ago. They seem to be
working fine on GFX12.0 at least, so I'm very surprised to hear they
are broken on 12.1.

>=20
> > On pre-Vega10 GPUs, clearing AMDGPU_PTE_VALID also skips the huge-
> > page
> > descent in amdgpu_vm_ptes_update(), writing AMDGPU_PTE_SYSTEM into
> > a PDE
> > bit that must remain 0.
>=20
> With the default module parameters those chips use a 10-bit block
> size
> and a 9-bit fragment size, so the doorbell PTE is still written at
> the
> PTB level and never into a PDE.
>=20
> If you'd rather have the entry look like a cleared one, I can drop
> AMDGPU_PL_DOORBELL from the system check as well in a v2.

Unfortunately the bot can't reply to your response.

