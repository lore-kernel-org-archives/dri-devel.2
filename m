Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4E2606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JAGRe4qV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1693110F417;
	Mon, 30 Nov 2026 20:03:25 +0000 (UTC)
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com
 [209.85.161.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08A1910F417
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:03:18 +0000 (UTC)
Received: by mail-oo1-f52.google.com with SMTP id
 006d021491bc7-71adbc33515so460249eaf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:03:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796068998; cv=none;
 d=google.com; s=arc-20260327;
 b=KSc/veYm9j+KlWIroqpkyj5WpYXknFnvNPdfZS634dGSAL/SDh2Uqp5lovZC+O2MqN
 n4DesMB4HjWSRDCBg0yz+3eSMIKx6jCrAimGs77LEb1ZRS0dHSpcjjMj+0fbJnL9eydl
 U0FSTQJr0aNs7B3jqz2kKmpk891T16MEdYDGXce016mSMJNxMMIvqgfwhOYMBLQ/aCI2
 fGhjxSlTAQDXFdtemp4eT9TJm/WQyOhvZn0GUiMBIb8bFtkHeyGIKdFaiDN+IyGrtu8r
 yOSqj63oc4K7+oOKc+JzsRbPXmNP+VcSreI/asEzXNfnCSGRbSbxzFvZ5tdgIKhnrgdJ
 kKCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
 fh=BfhlrZjizhFk+bzIBjXT22nCCgmXiSSn+aHAWo0OL3U=;
 b=Ed8683cBx6EjiuKZRzda4EH5ehIrmEfAGAiXgJuUDFSj/rhVZPH+Jad7nLIgwTfBpb
 pOB0mpYMKbhjeIFWXLrFyNp4TWKc3tFATqch8xQ/Q/+9nCO2BtISR4f9n7Y1LBxGK49C
 bicKlrhICdt0RxUje95R3mx3nmcXwPXfjSLutAZZWEymCOU139Zx+sRQtwas/UfmeCdv
 UAOSV7bFj2ae5V+7PQpXLvXmujtAamJs2HPCKYLTBDMjGj1gYSIqpqir8OOv4qoN0CAE
 0gcsKg79hvb7yMBQ7AmpKGPcvcdQFAZOVuQ0abfnEV0MMJxC0E3Me8Nz2iaeSZaP02hW
 fJOg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068998; x=1796673798; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
 b=JAGRe4qVMSyvEUN5HGph+u2dD4CzT9BGfmRWSbG55A5eTdrisL1beO/46TQhxWHH89
 RV7+MbC1uJRPJs2WO5gVIscqX9GCYh5edlUYtoEqdx5OEnx4dn5Ji9xpplVIv61XUKyy
 OIBj50nc4TJFHjWpLbdI0Jkrj6I7pcbXtNSQcDWBd64scTOB3GRKRORm6/ADHGydBMEC
 xr/JkIUo+rdlZydiKUwx29dSbdGwWx/DrqRwgfUO9+0ZULkXC6ovQPZf5yGcfL/4d87I
 9rvmMT+TXrmE6FvFLEdEiKVClaMOLbOqBvHjvpXuPq8t7liswfq/hT9G62MyGftA7BKI
 HCPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068998; x=1796673798;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
 b=lgjVXbYzf9GkofcAxKGc7+E1qdmkbT1NE1VYC0dXDRBqt/9o/qXzmiw+p9MVfZQE29
 pHIj7yy+DfvIjx0HCGVJZ+osYEhEb/s39wl3iS1JrsShq70mNNrzFI+DI8H8JiF0RWRN
 O/YqZTMr+pqUTS56U2EOUeVb5qktcAfdtS9P5RDBN34+F5vVhUKnLLyi3gPFDNqdZB5Q
 ncxbp/Ws/X1fHpiqkgzcZauCPwsDrbAb6pVnS0RB3/kFnDWxi5YvPGL489TT8vZ0KDau
 /DdiX0PmJhfYjuBvJliVOHUwfmEG6o/I6eztoDukOHgqXx2vMgJOcxfcIjifgsq1SbyA
 Cgmw==
X-Forwarded-Encrypted: i=1;
 AL+hErG0kpSfr5dGHf6+DkAmL7uv2j1ztVy7z2nT3cOZ7iwt1uckXlYlIqvldbc6vj9zi1+PfkvOokfENyw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+LZo4Z75QCEJtwVQlhx3gkwdofnR9qOFvJg9VlFvIyYX7EB/5B
 cMgX25cKkcBUp14W/rF9hIaeXM//HSu1+XEoNpWygwQ0yh7CcDKlXhCt1S7jcdIm6CbwUCg0zPt
 KADxbfPVIzHGesXRImPNPCP29uFDR6nk=
X-Gm-Gg: AZFdTZeOcJW2AtaWtpXxp6mkqMb6j/pbaSxXCJAOdmGQJOhf35fQNFGMpeJ3iPFHKN6
 7en6rtPKvEFbK/Liw8yqUQkS41OaYeUQR1ABXxiNmpSJSK/Bs+AP/vKj2ef73K3Y2kz2NX4XOse
 eMRpasCvH5vYJef/UVdEsTMwpXr/3phdyejS0PLaOw3ggSFyJzlRSA9pz9RDJy881rjiYHw5xpo
 /twhXikkaLdNkenuCeJoLIkqGusvpfWHzw45IKLKjuom8mHKaNB0CwxZp8j1vDwpmCr8ZKrOKum
 fh7hoCbcjzjCz7GOxdddXAPk0JJAj4vlIoRFN3ei9wALMjsJr0YK2FPvLaQ2iAf2O3iLwy0Oxm0
 9BnkJH/nARKSLhNrbqt1XYMe/pv9TAdt/yj/MV0VRPzb93AvKYwnpXufsZ3TgZAqcXUAPzwQWGL
 J+h71Td3yqmoyMiKUF8u0Bc5HgF9gloSN7wT0QYbhRgBRHvhy8D0e1GwDMhls=
X-Received: by 2002:a05:6820:7092:20b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71bc1a9043bmr2154158eaf.2.1796068997815; Mon, 30 Nov 2026
 12:03:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-amdgpu-uninitialized-data-imu_v13_0-v1-1-e2c0ddb75ee7@kernel.org>
 <CADnq5_OZ=hEgN19jW92i8mQtNHPE0vGHPwDkKONNioOgqyaVLQ@mail.gmail.com>
 <20261130195618.GA1098533@ax162>
In-Reply-To: <20261130195618.GA1098533@ax162>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 15:03:05 -0500
X-Gm-Features: Aa3M54qDOh7Pg_pAZ6bBsn9GBXOtC9W1P6zMVPcMPc0FNHfwGOZsKQ7TjhDM_UA
Message-ID: <CADnq5_PhcPdA9bn7ECOxrD3ffQLW401YV6Df5yE68tw-KT94mw@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Initialize data to NULL in
 imu_v13_0_program_rlc_ram()
To: Nathan Chancellor <nathan@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Frank Min <Frank.Min@amd.com>,
 Likun Gao <Likun.Gao@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 llvm@lists.linux.dev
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 2:56=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:58:38AM -0500, Alex Deucher wrote:
> > On Sat, Nov 28, 2026 at 11:26=E2=80=AFAM Nathan Chancellor <nathan@kern=
el.org> wrote:
> > >
> > > Clang warns (or errors with CONFIG_WERROR=3Dy / W=3De):
> > >
> > >   drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'dat=
a' is uninitialized when used here [-Werror,-Wuninitialized]
> > >     264 |                         program_imu_rlc_ram(adev, data, (co=
nst u32)size);
> > >         |                                                   ^~~~
> > >
> > > It is not wrong that data is passed to program_imu_rlc_ram()
> > > uninitialized but since this warning happens early in clang's fronten=
d,
> > > it cannot see program_imu_rlc_ram() is meber called due to r being
> > > -EINVAL and even if it were, data would not be dereferenced because s=
ize
> > > is 0, so it is never actually used uninitialized.
> > >
> > > It is bad form to pass uninitialized values to functions even if they
> > > are not used, so just initialize data to NULL to silence the warning,=
 as
> > > it will need to be properly set up when support for calling
> > > program_imu_rlc_ram() is added.
> > >
> > > Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> > > Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> >
> > I already squashed the identical change into the original patch last we=
ek.
>
> Ah, my apologies. I used the tree that -next pulls in as a base (the
> drm-next branch of your agd5f/linux.git) but I see now that the
> drm-amdgpu-next branch of drm/amdgpu/kernel has the correction. Sorry
> for the noise. I assume a sync will happen at some point to make this go
> away for -next?

Yes.  Sorry.  I forgot to update the agd5f/linux.git mirror when I
updated the drm/amdgpu branch.  Will do it now.

Alex
